import { useState, useMemo, useCallback } from 'react';
import { useParams, Link, useNavigate } from 'react-router';
import { useQuery, useMutation, useQueryClient } from '@tanstack/react-query';
import {
  CalendarDays,
  ChevronLeft,
  X,
  AlertCircle,
  MapPin,
  MonitorPlay,
  ZoomIn,
  ZoomOut,
  RotateCcw,
} from 'lucide-react';
import { useAuth } from '../context/useAuth';
import { useToast } from '../context/useToast';
import {
  fetchShowById,
  fetchShowPricing,
  fetchShows,
  fetchTheatresByCity,
  fetchPhysicalSeatsByScreen,
  getScreensByTheatre,
} from '../features/shows/api/showsAndTheatresApi';
import { useMovieDetail } from '../features/movies/hooks/useMovieDetail';
import {
  fetchShowSeatInventory,
  createSeatHold,
} from '../features/seats/api/seatsApi';
import { ProgressIndicator } from '../components/ui/ProgressIndicator';
import { SeatLegend } from '../components/ui/SeatLegend';
import { Button } from '../components/ui/Button';
import { Modal } from '../components/ui/Modal';
import { LoadingState } from '../components/ui/LoadingState';
import { ErrorState } from '../components/ui/ErrorState';

const MAX_SEATS_PER_BOOKING = 6;

function formatShowTime(isoString) {
  if (!isoString) return '';
  try {
    const d = new Date(isoString);
    return d.toLocaleTimeString('en-US', {
      hour: 'numeric',
      minute: '2-digit',
      hour12: true,
    });
  } catch {
    return isoString;
  }
}

function formatShowDateIso(isoString) {
  if (!isoString) return '';
  const date = new Date(isoString);
  if (Number.isNaN(date.getTime())) return '';
  date.setMinutes(date.getMinutes() - date.getTimezoneOffset());
  return date.toISOString().slice(0, 10);
}

function shiftDateIso(dateIso, days) {
  if (!dateIso) return '';
  const date = new Date(`${dateIso}T12:00:00`);
  if (Number.isNaN(date.getTime())) return '';
  date.setDate(date.getDate() + days);
  return [
    date.getFullYear(),
    String(date.getMonth() + 1).padStart(2, '0'),
    String(date.getDate()).padStart(2, '0'),
  ].join('-');
}

function formatDateChip(dateIso) {
  if (!dateIso) return 'Date unavailable';
  const date = new Date(`${dateIso}T12:00:00`);
  if (Number.isNaN(date.getTime())) return 'Date unavailable';
  return date.toLocaleDateString('en-IN', { weekday: 'short', day: 'numeric' });
}

export function SeatSelectionPage() {
  const { showId } = useParams();
  const navigate = useNavigate();
  const queryClient = useQueryClient();
  const toast = useToast();
  const { isAuthenticated } = useAuth();

  const [selectedSeatIds, setSelectedSeatIds] = useState(() => {
    try {
      const saved = sessionStorage.getItem('bookngo_pending_booking');
      if (saved) {
        const parsed = JSON.parse(saved);
        if (parsed.showId === showId && Array.isArray(parsed.selectedSeatIds)) {
          return parsed.selectedSeatIds;
        }
      }
    } catch {
      // ignore
    }
    return [];
  });
  const [zoomLevel, setZoomLevel] = useState(1);
  const [conflictModalOpen, setConflictModalOpen] = useState(false);
  const [dateSelection, setDateSelection] = useState({ showId: null, dateIso: '' });

  // 1. Fetch Show Details
  const {
    data: show,
    isLoading: loadingShow,
    error: showError,
  } = useQuery({
    queryKey: ['show', showId],
    queryFn: ({ signal }) => fetchShowById(showId, { signal }),
    enabled: Boolean(showId),
  });

  const screenId = show?.screenId;
  const movieId = show?.movieId;
  const theatreId = show?.theatreId;

  // 2. Fetch Movie Details
  const { data: movie } = useMovieDetail(movieId);

  // 3. Fetch Theatres (to find current theatre metadata)
  const { data: theatres = [] } = useQuery({
    queryKey: ['theatres'],
    queryFn: ({ signal }) => fetchTheatresByCity('', { signal }),
    staleTime: 5 * 60 * 1000,
  });

  const currentTheatre = useMemo(() => {
    return theatres.find((t) => t.theatreId === theatreId) || null;
  }, [theatres, theatreId]);

  const { data: screens = [] } = useQuery({
    queryKey: ['theatreScreens', theatreId],
    queryFn: () => getScreensByTheatre(theatreId),
    enabled: Boolean(theatreId),
    staleTime: 10 * 60 * 1000,
  });
  const currentScreen = useMemo(
    () => screens.find((screen) => screen.screenId === screenId) || null,
    [screens, screenId]
  );

  const showDateIso = formatShowDateIso(show?.startsAt);
  const activeDateIso =
    dateSelection.showId === showId ? dateSelection.dateIso : showDateIso;

  const theatreCity = currentTheatre?.city || '';
  const {
    data: relatedShows = [],
    isError: showtimesError,
  } = useQuery({
    queryKey: ['seatShowtimes', movieId, theatreId, theatreCity, activeDateIso],
    queryFn: ({ signal }) =>
      fetchShows({
        movieId,
        theatreId,
        city: theatreCity,
        date: activeDateIso,
        signal,
      }),
    enabled: Boolean(movieId && theatreId && activeDateIso),
    staleTime: 30 * 1000,
  });

  const showtimeOptions = useMemo(() => {
    const sameTheatre = relatedShows.filter((option) => option.theatreId === theatreId);
    if (sameTheatre.some((option) => option.showId === showId)) return sameTheatre;
    return show && activeDateIso === showDateIso ? [...sameTheatre, show] : sameTheatre;
  }, [activeDateIso, relatedShows, show, showDateIso, showId, theatreId]);

  // 4. Fetch Physical Seats for Screen
  const {
    data: physicalSeats = [],
    isLoading: loadingPhysicalSeats,
    error: physicalSeatsError,
  } = useQuery({
    queryKey: ['screenSeats', screenId],
    queryFn: ({ signal }) => fetchPhysicalSeatsByScreen(screenId, { signal }),
    enabled: Boolean(screenId),
    staleTime: 10 * 60 * 1000,
  });

  // 5. Fetch Show Pricing
  const {
    data: pricingList = [],
    isLoading: loadingPricing,
  } = useQuery({
    queryKey: ['showPricing', showId],
    queryFn: ({ signal }) => fetchShowPricing(showId, { signal }),
    enabled: Boolean(showId),
  });

  // Map category -> price
  const pricingMap = useMemo(() => {
    const map = new Map();
    pricingList.forEach((p) => {
      map.set(p.seatCategory.toUpperCase(), p.amount);
    });
    return map;
  }, [pricingList]);

  // 6. Fetch Real-Time Seat Inventory with 5s Polling
  const {
    data: seatInventory = [],
    error: inventoryError,
  } = useQuery({
    queryKey: ['seatInventory', showId],
    queryFn: ({ signal }) => fetchShowSeatInventory(showId, { signal }),
    enabled: Boolean(showId),
    refetchInterval: 5000, // Background poll every 5s per UX specification
  });

  // Map physicalSeatId -> inventory item
  const inventoryMap = useMemo(() => {
    const map = new Map();
    seatInventory.forEach((item) => {
      map.set(item.physicalSeatId, item);
    });
    return map;
  }, [seatInventory]);

  // Derived active selection: automatically drops seats that became unavailable in live inventory
  const activeSelectedSeatIds = useMemo(() => {
    return selectedSeatIds.filter((seatId) => {
      const inv = inventoryMap.get(seatId);
      return !inv || inv.status === 'AVAILABLE';
    });
  }, [selectedSeatIds, inventoryMap]);

  // Organize physical seats into rows and tiers
  const seatGridData = useMemo(() => {
    if (!physicalSeats || physicalSeats.length === 0) return [];

    const rowsMap = new Map();
    physicalSeats.forEach((seat) => {
      const row = seat.rowLabel.toUpperCase();
      if (!rowsMap.has(row)) {
        rowsMap.set(row, {
          rowLabel: row,
          category: seat.seatCategory,
          seats: [],
        });
      }
      rowsMap.get(row).seats.push(seat);
    });

    // Sort rows alphabetically (A, B, C...)
    const sortedRows = Array.from(rowsMap.values()).sort((a, b) =>
      a.rowLabel.localeCompare(b.rowLabel)
    );

    // Sort seats in each row by seatNumber numerically
    sortedRows.forEach((row) => {
      row.seats.sort((a, b) => {
        const numA = parseInt(a.seatNumber, 10);
        const numB = parseInt(b.seatNumber, 10);
        return (isNaN(numA) ? 0 : numA) - (isNaN(numB) ? 0 : numB);
      });
    });

    return sortedRows;
  }, [physicalSeats]);

  // Group tiers for header dividers and legend
  const categoryTiers = useMemo(() => {
    const list = [];
    pricingList.forEach((p) => {
      list.push({
        tier: p.seatCategory,
        price: p.amount,
      });
    });
    return list;
  }, [pricingList]);

  // Selected seats objects for price summary
  const selectedSeatObjects = useMemo(() => {
    return activeSelectedSeatIds
      .map((id) => physicalSeats.find((s) => s.physicalSeatId === id))
      .filter(Boolean);
  }, [activeSelectedSeatIds, physicalSeats]);

  const selectedTierBreakdown = useMemo(() => {
    const tiers = new Map();
    selectedSeatObjects.forEach((seat) => {
      const tier = seat.seatCategory || 'Seat';
      tiers.set(tier, (tiers.get(tier) || 0) + 1);
    });
    return Array.from(tiers.entries());
  }, [selectedSeatObjects]);

  // Calculate Running Subtotal
  const runningTotal = useMemo(() => {
    let sum = 0;
    selectedSeatObjects.forEach((seat) => {
      const price = pricingMap.get(seat.seatCategory.toUpperCase()) || 200;
      sum += price;
    });
    return sum;
  }, [selectedSeatObjects, pricingMap]);

  // Toggle Seat Selection (Local Draft Only)
  const handleToggleSeat = useCallback(
    (seat) => {
      const { physicalSeatId } = seat;
      const inv = inventoryMap.get(physicalSeatId);
      const isAvailable = !inv || inv.status === 'AVAILABLE';

      if (!isAvailable) return;

      const isSelected = selectedSeatIds.includes(physicalSeatId);

      if (isSelected) {
        setSelectedSeatIds((prev) => prev.filter((id) => id !== physicalSeatId));
      } else {
        if (selectedSeatIds.length >= MAX_SEATS_PER_BOOKING) {
          toast.warning(`Maximum ${MAX_SEATS_PER_BOOKING} seats allowed per booking.`);
          return;
        }
        setSelectedSeatIds((prev) => [...prev, physicalSeatId]);
      }
    },
    [inventoryMap, selectedSeatIds, toast]
  );

  // Mutation to acquire 5-minute atomic server hold
  const holdMutation = useMutation({
    mutationFn: async () => {
      const idempotencyKey = crypto.randomUUID();
      return createSeatHold(showId, activeSelectedSeatIds, idempotencyKey);
    },
    onSuccess: (data) => {
      // Clear pending draft
      sessionStorage.removeItem('bookngo_pending_booking');
      // Invalidate inventory
      queryClient.invalidateQueries({ queryKey: ['seatInventory', showId] });
      // Navigate to checkout with bookingId
      navigate(`/checkout/${data.bookingId}`, {
        state: { holdResponse: data },
      });
    },
    onError: (err) => {
      if (err.status === 409) {
        setConflictModalOpen(true);
        queryClient.invalidateQueries({ queryKey: ['seatInventory', showId] });
      } else {
        toast.error(err.message || 'Unable to reserve seats. Please try again.');
      }
    },
  });

  // Handle "Proceed to Book" CTA
  const handleProceedToBook = () => {
    if (activeSelectedSeatIds.length === 0) return;

    if (!isAuthenticated) {
      // Save pending draft in sessionStorage
      sessionStorage.setItem(
        'bookngo_pending_booking',
        JSON.stringify({ showId, selectedSeatIds: activeSelectedSeatIds })
      );
      toast.info('Please verify your phone number with OTP to reserve your seats.');
      navigate(`/login?returnUrl=/shows/${showId}/seats`);
      return;
    }

    holdMutation.mutate();
  };

  const isLoadingInitial = loadingShow || loadingPhysicalSeats || loadingPricing;

  if (isLoadingInitial) {
    return (
      <div className="w-full min-h-screen bg-[#0B0F17] flex items-center justify-center">
        <LoadingState
          title="Loading Cinema Auditorium..."
          message="Synchronizing physical screen layout and real-time inventory"
          variant="full"
        />
      </div>
    );
  }

  if (showError || physicalSeatsError || inventoryError) {
    return (
      <div className="max-w-4xl mx-auto px-4 py-16">
        <ErrorState
          title="Unable to Load Seat Inventory"
          message={
            showError?.message ||
            physicalSeatsError?.message ||
            inventoryError?.message ||
            'Failed to establish connection with BookNGo Booking Service.'
          }
          onRetry={() => {
            queryClient.invalidateQueries({ queryKey: ['show', showId] });
            queryClient.invalidateQueries({ queryKey: ['screenSeats', screenId] });
            queryClient.invalidateQueries({ queryKey: ['seatInventory', showId] });
          }}
        />
      </div>
    );
  }

  return (
    <div className="w-full min-h-screen bg-[#060608] text-white flex flex-col pb-40">
      {/* 1. BOOKING PROGRESS WIZARD */}
      <ProgressIndicator currentStep={2} className="bg-[#060608]/70 border-white/[0.06]" />

      {/* 2. SHOW & CINEMA HEADER */}
      <header className="sticky top-16 z-40 bg-[#060608]/90 backdrop-blur-xl border-b border-white/[0.06] px-4 sm:px-6 lg:px-8 py-3">
        <div className="max-w-7xl mx-auto space-y-3">
          <div className="flex items-center justify-between gap-3">
            <div className="flex min-w-0 items-center gap-3">
              <Link
                to={`/movies/${movieId}/shows`}
                className="p-2 rounded-xl bg-white/[0.04] border border-white/[0.08] text-[#A1A6B8] hover:text-white hover:border-red-500/40 transition shrink-0"
                aria-label="Back to showtimes"
              >
                <ChevronLeft className="w-4 h-4" />
              </Link>

              <div className="min-w-0">
                <div className="flex flex-wrap items-center gap-2">
                  <h1 className="truncate text-base sm:text-lg font-bold text-white tracking-tight font-heading">
                    {movie?.title || 'Movie'}
                  </h1>
                  <span className="rounded-full border border-white/[0.10] bg-white/[0.04] px-2 py-1 text-[10px] uppercase tracking-wide text-[#A1A6B8] font-metadata">
                    {show?.showFormat || '2D'}{show?.language ? ` · ${show.language}` : ''}
                  </span>
                </div>
                <div className="mt-1 flex flex-wrap items-center gap-x-2 gap-y-1 text-[11px] text-[#8E92A4]">
                  <span className="inline-flex items-center gap-1.5 text-[#A1A6B8]">
                    <MapPin className="h-3 w-3 text-red-500" />
                    {currentTheatre?.name || 'Cinema Theatre'}
                  </span>
                  <span className="text-white/20">•</span>
                  <span className="inline-flex items-center gap-1.5">
                    <MonitorPlay className="h-3 w-3" />
                    {currentScreen?.screenName || show?.screenName || 'Screen'}
                  </span>
                </div>
              </div>
            </div>

            <div className="flex shrink-0 items-center gap-1.5 bg-[#111218] border border-white/[0.08] px-2 py-1 rounded-xl">
              <button
                onClick={() => setZoomLevel((z) => Math.max(0.7, z - 0.15))}
                className="p-1 text-[#8E92A4] hover:text-white transition rounded"
                title="Zoom Out"
              >
                <ZoomOut className="w-4 h-4" />
              </button>
              <span className="text-[11px] font-metadata font-semibold px-1 text-[#A1A6B8]">
                {Math.round(zoomLevel * 100)}%
              </span>
              <button
                onClick={() => setZoomLevel((z) => Math.min(1.4, z + 0.15))}
                className="p-1 text-[#8E92A4] hover:text-white transition rounded"
                title="Zoom In"
              >
                <ZoomIn className="w-4 h-4" />
              </button>
              <button
                onClick={() => setZoomLevel(1)}
                className="p-1 text-[#8E92A4] hover:text-white transition rounded ml-1 border-l border-white/[0.08]"
                title="Reset View"
              >
                <RotateCcw className="w-3.5 h-3.5" />
              </button>
            </div>
          </div>

          <div className="flex flex-col lg:flex-row lg:items-center gap-2 lg:gap-4 pl-11">
            <div className="flex shrink-0 items-center gap-2 overflow-x-auto no-scrollbar">
              <span className="hidden sm:inline-flex items-center gap-1.5 text-[10px] uppercase tracking-wider text-[#64697D]">
                <CalendarDays className="h-3 w-3 text-red-400" /> Date
              </span>
              {[-1, 0, 1].map((offset) => {
                const date = shiftDateIso(showDateIso, offset);
                return (
                  <button
                    key={date}
                    type="button"
                    onClick={() => setDateSelection({ showId, dateIso: date })}
                    aria-pressed={activeDateIso === date}
                    className={`shrink-0 rounded-full border px-3 py-1.5 text-[11px] font-metadata transition-colors ${
                      activeDateIso === date
                        ? 'border-red-500/60 bg-red-500/[0.10] text-red-300'
                        : 'border-white/[0.08] bg-white/[0.03] text-[#8E92A4] hover:border-white/15 hover:text-white'
                    }`}
                  >
                    {formatDateChip(date)}
                  </button>
                );
              })}
            </div>
            <div className="flex min-w-0 gap-2 overflow-x-auto no-scrollbar">
              {showtimeOptions.map((option) => (
                <Link
                  key={option.showId || option.id}
                  to={`/shows/${option.showId || option.id}/seats`}
                  aria-current={(option.showId || option.id) === showId ? 'page' : undefined}
                  className={`shrink-0 rounded-full border px-3 py-1.5 text-[11px] font-metadata transition-colors ${
                    (option.showId || option.id) === showId
                      ? 'border-red-500/70 bg-[#E50914] text-white shadow-[0_0_14px_rgba(229,9,20,0.22)]'
                      : 'border-white/[0.08] bg-white/[0.03] text-[#A1A6B8] hover:border-red-500/40 hover:text-white'
                  }`}
                >
                  {formatShowTime(option.startsAt || option.startTime)}
                </Link>
              ))}
              {showtimesError && (
                <span className="shrink-0 self-center text-[10px] text-[#64697D]">
                  Other showtimes unavailable
                </span>
              )}
              {!showtimesError && showtimeOptions.length === 0 && (
                <span className="shrink-0 self-center text-[10px] text-[#64697D]">
                  No showtimes listed for this date
                </span>
              )}
            </div>
            <span className="ml-auto hidden shrink-0 items-center gap-2 rounded-full border border-red-500/25 bg-red-500/[0.08] px-3 py-1.5 text-[10px] font-medium text-red-300 lg:inline-flex">
              <span className="h-1.5 w-1.5 animate-pulse rounded-full bg-red-500" />
              {inventoryError ? 'Live availability reconnecting' : 'Live seat availability'}
            </span>
          </div>
        </div>
      </header>

      {/* 4. MAIN AUDITORIUM CANVAS */}
      <main className="flex-1 w-full max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-8 flex flex-col items-center overflow-x-auto no-scrollbar">
        {/* Cinema Screen Curved Arc */}
        <div className="relative w-full max-w-2xl mb-12 flex flex-col items-center select-none">
          <div
            className="absolute -top-8 inset-x-0 h-48 pointer-events-none"
            style={{
              background:
                'radial-gradient(ellipse at top, rgba(229,9,20,0.18) 0%, rgba(255,255,255,0.04) 45%, transparent 75%)',
            }}
          />
          <div className="relative w-full h-8 flex items-center justify-center">
            <svg
              className="w-full h-12 text-red-500 drop-shadow-[0_0_16px_rgba(229,9,20,0.45)]"
              viewBox="0 0 600 40"
              fill="none"
              xmlns="http://www.w3.org/2000/svg"
            >
              <path
                d="M10 35 C 200 5, 400 5, 590 35"
                stroke="currentColor"
                strokeWidth="4"
                strokeLinecap="round"
              />
            </svg>
          </div>
          <span className="relative text-[10px] font-semibold uppercase tracking-[0.25em] text-[#8E92A4] mt-2">
            All Eyes This Way <span className="text-red-500/80">•</span> {currentScreen?.screenName || 'Screen 1'}
          </span>
        </div>

        {/* Seat Map Scalable Container */}
        <div
          style={{ transform: `scale(${zoomLevel})`, transformOrigin: 'top center' }}
          className="transition-transform duration-200 ease-out space-y-4 pb-8"
        >
          {seatGridData.map((rowGroup, rowIndex) => {
            const rowPrice = pricingMap.get(rowGroup.category.toUpperCase()) || 200;

            // Optional category divider label between tiers
            const prevRow = rowIndex > 0 ? seatGridData[rowIndex - 1] : null;
            const isNewCategory = !prevRow || prevRow.category !== rowGroup.category;

            return (
              <div key={rowGroup.rowLabel} className="space-y-2">
                {isNewCategory && (
                  <div className="text-center pt-4 pb-1">
                    <span className="inline-flex items-center gap-2 text-[10px] font-semibold uppercase tracking-[0.16em] text-[#8E92A4] bg-[#111218] border border-white/[0.07] px-3 py-1.5 rounded-full">
                      {rowGroup.category} <span className="text-white/20">•</span>
                      <span className="text-red-300 font-metadata">₹{rowPrice}</span>
                    </span>
                  </div>
                )}

                <div className="flex items-center justify-center gap-3">
                  {/* Left Row Identifier */}
                  <span className="w-6 text-center text-xs font-bold text-[#64697D] font-metadata select-none">
                    {rowGroup.rowLabel}
                  </span>

                  {/* Seat Row Grid */}
                  <div className="flex items-center gap-2">
                    {rowGroup.seats.map((seat, seatIdx) => {
                      const { physicalSeatId, seatNumber } = seat;
                      const inv = inventoryMap.get(physicalSeatId);
                      const status = inv ? inv.status : 'AVAILABLE';
                      const isSelected = activeSelectedSeatIds.includes(physicalSeatId);
                      const isHeld = status === 'HELD' || status === 'LOCKED';
                      const isSold = status === 'BOOKED' || status === 'SOLD';

                      // Aisle gap simulation: add visual gap after every 4th or 6th seat
                      const isAisleGap = seatIdx === 4 || seatIdx === 10;

                      return (
                        <div key={physicalSeatId} className="flex items-center">
                          {isAisleGap && <div className="w-5 sm:w-6" />}
                          <button
                            type="button"
                            onClick={() => handleToggleSeat(seat)}
                            disabled={status !== 'AVAILABLE'}
                            aria-pressed={isSelected}
                            aria-label={`Row ${rowGroup.rowLabel} Seat ${seatNumber}, ${rowGroup.category}, ₹${rowPrice}`}
                            className={`relative w-7 h-7 sm:w-8 sm:h-8 rounded-t-lg rounded-b-sm text-[9px] sm:text-[10px] font-semibold font-metadata transition-all duration-200 flex items-center justify-center cursor-pointer select-none border ${
                              isSelected
                                ? 'bg-[#E50914] text-white border-red-400 shadow-[0_0_14px_rgba(229,9,20,0.55)] scale-105 z-10'
                                : isHeld
                                  ? 'border-amber-500/35 bg-amber-500/[0.04] text-[#64697D] opacity-50 cursor-not-allowed animate-pulse'
                                  : isSold
                                    ? 'bg-white/[0.03] text-white/20 border-white/[0.04] cursor-not-allowed opacity-60'
                                    : status !== 'AVAILABLE'
                                      ? 'bg-white/[0.03] text-white/20 border-white/[0.04] cursor-not-allowed opacity-60'
                                      : 'bg-[#161822] border-white/15 text-[#A1A6B8] hover:border-red-500/70 hover:bg-red-500/10 hover:text-white hover:scale-110'
                            }`}
                          >
                            <span
                              className={`absolute left-1 right-1 top-1 h-0.5 rounded-full ${
                                isSelected ? 'bg-white/35' : 'bg-white/10'
                              }`}
                              aria-hidden="true"
                            />
                            <span className="relative mt-1">{seatNumber}</span>
                            {isSold && (
                              <span className="absolute left-0 top-1/2 w-full -rotate-45 border-t border-white/20" aria-hidden="true" />
                            )}
                          </button>
                        </div>
                      );
                    })}
                  </div>

                  {/* Right Row Identifier */}
                  <span className="w-6 text-center text-xs font-bold text-[#64697D] font-metadata select-none">
                    {rowGroup.rowLabel}
                  </span>
                </div>
              </div>
            );
          })}
        </div>
        <div className="w-full max-w-5xl mt-2">
          <SeatLegend categories={categoryTiers} currencySymbol="₹" />
        </div>
      </main>

      {/* 5. STICKY BOTTOM SELECTION SUMMARY DRAWER */}
      {activeSelectedSeatIds.length > 0 && (
        <aside
          aria-label="Selected Seats Summary"
          className="fixed bottom-3 inset-x-3 sm:inset-x-5 z-40 mx-auto max-w-4xl rounded-2xl bg-[#111218]/95 border border-white/[0.09] backdrop-blur-xl shadow-[0_20px_50px_rgba(0,0,0,0.85)] py-3 px-4 sm:px-6 animate-in slide-in-from-bottom duration-200"
        >
          <div className="flex flex-col sm:flex-row items-center justify-between gap-3 sm:gap-5">
            {/* Left: Selected seat pills */}
            <div className="flex items-center gap-3 overflow-x-auto w-full sm:w-auto min-w-0">
              <div className="shrink-0">
                <span className="text-xs font-bold text-white block">
                  {activeSelectedSeatIds.length} of {MAX_SEATS_PER_BOOKING} Seats
                </span>
                <span className="text-[10px] text-[#8E92A4]">
                  {selectedTierBreakdown.map(([tier, count]) => `${count} × ${tier}`).join(' · ')}
                </span>
              </div>

              <div className="flex items-center gap-1.5 overflow-x-auto no-scrollbar">
                {selectedSeatObjects.map((seat) => (
                  <span
                    key={seat.physicalSeatId}
                    className="inline-flex items-center gap-1 bg-red-500/[0.08] border border-red-500/40 text-red-300 text-xs font-semibold font-metadata px-2.5 py-1 rounded-lg"
                  >
                    <span>
                      {seat.rowLabel}
                      {seat.seatNumber}
                    </span>
                    <button
                      onClick={() => handleToggleSeat(seat)}
                      className="hover:text-white p-0.5 cursor-pointer"
                      aria-label="Remove seat"
                    >
                      <X className="w-3 h-3" />
                    </button>
                  </span>
                ))}
              </div>
            </div>

            {/* Right: Subtotal & Continue Button */}
            <div className="flex items-center justify-between sm:justify-end gap-4 w-full sm:w-auto shrink-0">
              <div className="text-left sm:text-right">
                <span className="text-[10px] font-semibold text-[#8E92A4] uppercase tracking-wide block">
                  Total
                </span>
                <div className="text-lg sm:text-xl font-bold text-white tracking-tight font-metadata">
                  <span className="text-red-500 mr-0.5">₹</span>
                  {runningTotal}
                </div>
              </div>

              <Button
                variant="primary"
                size="md"
                disabled={holdMutation.isPending}
                isLoading={holdMutation.isPending}
                onClick={handleProceedToBook}
                className="font-semibold px-6 rounded-xl shadow-[0_8px_24px_rgba(229,9,20,0.28)] text-sm whitespace-nowrap"
              >
                {holdMutation.isPending ? 'Reserving Seats...' : 'Proceed to Pay →'}
              </Button>
            </div>
          </div>
        </aside>
      )}

      {/* 6. CONCURRENCY CONFLICT MODAL */}
      <Modal
        isOpen={conflictModalOpen}
        onClose={() => setConflictModalOpen(false)}
        title="Seat Availability Conflict"
        description="One or more selected seats were just acquired by another customer."
      >
        <div className="space-y-4">
          <div className="flex items-start gap-3 p-4 rounded-xl bg-red-500/[0.06] border border-red-500/25 text-[#A1A6B8] text-xs leading-relaxed">
            <AlertCircle className="w-5 h-5 text-red-400 shrink-0 mt-0.5" />
            <div>
              Because BookNGo uses real-time transactional locking with zero double booking,
              seats are atomically acquired. Please choose alternative seats on the seat map.
            </div>
          </div>

          <div className="flex justify-end pt-2">
            <Button
              variant="primary"
              size="sm"
              onClick={() => {
                setConflictModalOpen(false);
                setSelectedSeatIds([]);
              }}
            >
              Choose Alternative Seats
            </Button>
          </div>
        </div>
      </Modal>
    </div>
  );
}

export default SeatSelectionPage;
