import { useState, useEffect, useMemo } from 'react';
import { useParams, useNavigate, useLocation } from 'react-router';
import { useQuery, useMutation } from '@tanstack/react-query';
import {
  MapPin,
  Calendar,
  ShieldCheck,
  AlertTriangle,
  Film,
  Lock,
} from 'lucide-react';
import { useToast } from '../context/useToast';
import { getBookingById } from '../features/booking/api/bookingApi';
import { fetchShowById } from '../features/shows/api/showsAndTheatresApi';
import { fetchTheatresByCity } from '../features/shows/api/showsAndTheatresApi';
import { useMovieDetail } from '../features/movies/hooks/useMovieDetail';
import { initiatePayment } from '../features/payment/api/paymentApi';
import { releaseHold } from '../features/seats/api/seatsApi';
import { getMoviePosterUrl } from '../features/movies/lib/moviePosters';
import { ProgressIndicator } from '../components/ui/ProgressIndicator';
import { Button } from '../components/ui/Button';
import { Modal } from '../components/ui/Modal';
import { LoadingState } from '../components/ui/LoadingState';
import { ErrorState } from '../components/ui/ErrorState';

export function CheckoutPage() {
  const { bookingId } = useParams();
  const navigate = useNavigate();
  const location = useLocation();
  const toast = useToast();

  const [providerName, setProviderName] = useState('SIM_SUCCESS');
  const [expiredModalOpen, setExpiredModalOpen] = useState(false);
  const [secondsRemaining, setSecondsRemaining] = useState(null);

  // Retrieve hold response passed via navigation state if available
  const initialHoldResponse = location.state?.holdResponse || null;

  // 1. Fetch Booking Details
  const {
    data: booking,
    isLoading: loadingBooking,
    error: bookingError,
    refetch: refetchBooking,
  } = useQuery({
    queryKey: ['booking', bookingId],
    queryFn: ({ signal }) => getBookingById(bookingId, { signal }),
    enabled: Boolean(bookingId),
    refetchInterval: (query) => {
      // Don't refetch if booking is already terminal
      const status = query.state.data?.status;
      return status === 'CONFIRMED' || status === 'CANCELLED' || status === 'EXPIRED'
        ? false
        : 8000;
    },
  });

  const showId = booking?.showId;

  // 2. Fetch Show Details
  const { data: show } = useQuery({
    queryKey: ['show', showId],
    queryFn: ({ signal }) => fetchShowById(showId, { signal }),
    enabled: Boolean(showId),
  });

  // 3. Fetch Movie Details
  const { data: movie } = useMovieDetail(show?.movieId);

  // 4. Fetch Theatres
  const { data: theatres = [] } = useQuery({
    queryKey: ['theatres'],
    queryFn: ({ signal }) => fetchTheatresByCity('', { signal }),
    staleTime: 5 * 60 * 1000,
  });

  const currentTheatre = useMemo(() => {
    if (!show?.theatreId) return null;
    return theatres.find((t) => t.theatreId === show.theatreId) || null;
  }, [theatres, show]);

  // Server-authoritative hold expiration
  const normalExpiresAt = useMemo(() => {
    if (initialHoldResponse?.normalExpiresAt) {
      return initialHoldResponse.normalExpiresAt;
    }
    // If not in state, estimate 5 mins from booking createdAt
    if (booking?.createdAt) {
      const created = new Date(booking.createdAt).getTime();
      return new Date(created + 5 * 60 * 1000).toISOString();
    }
    return null;
  }, [initialHoldResponse, booking]);

  // Hold Countdown Timer
  useEffect(() => {
    if (!normalExpiresAt) return;

    const calculateRemaining = () => {
      const diffMs = new Date(normalExpiresAt).getTime() - Date.now();
      const secs = Math.max(0, Math.floor(diffMs / 1000));
      setSecondsRemaining(secs);

      if (secs <= 0) {
        setExpiredModalOpen(true);
      }
    };

    calculateRemaining();
    const interval = setInterval(calculateRemaining, 1000);
    return () => clearInterval(interval);
  }, [normalExpiresAt]);

  const formattedTimer = useMemo(() => {
    if (secondsRemaining === null) return '05:00';
    const m = Math.floor(secondsRemaining / 60);
    const s = secondsRemaining % 60;
    return `${String(m).padStart(2, '0')}:${String(s).padStart(2, '0')}`;
  }, [secondsRemaining]);

  const isTimerUrgent = secondsRemaining !== null && secondsRemaining < 60;

  // Payment Initiation Mutation
  const paymentMutation = useMutation({
    mutationFn: async () => {
      const idempotencyKey = crypto.randomUUID();
      return initiatePayment({
        bookingId,
        providerName,
        idempotencyKey,
      });
    },
    onSuccess: (paymentResponse) => {
      navigate(`/checkout/${bookingId}/processing?paymentId=${paymentResponse.paymentId}`, {
        state: { paymentResponse },
      });
    },
    onError: (err) => {
      if (err.status === 409) {
        toast.error('Seat hold has expired. Please select your seats again.');
        setExpiredModalOpen(true);
      } else {
        toast.error(err.message || 'Payment initiation failed. Please try again.');
      }
    },
  });

  // Release Hold Mutation
  const releaseMutation = useMutation({
    mutationFn: async () => {
      const holdId = initialHoldResponse?.holdId;
      if (holdId) {
        await releaseHold(holdId);
      }
    },
    onSettled: () => {
      toast.info('Seats released. No charges were made.');
      navigate(showId ? `/shows/${showId}/seats` : '/movies');
    },
  });

  const handlePayClick = (e) => {
    e.preventDefault();
    if (secondsRemaining !== null && secondsRemaining <= 0) {
      setExpiredModalOpen(true);
      return;
    }
    paymentMutation.mutate();
  };

  const resolvedPosterUrl = movie ? getMoviePosterUrl(movie) : null;

  if (loadingBooking) {
    return (
      <div className="w-full min-h-screen bg-[#0B0F17] flex items-center justify-center">
        <LoadingState
          title="Preparing Checkout..."
          message="Loading booking details and verifying authoritative pricing"
          variant="full"
        />
      </div>
    );
  }

  if (bookingError || !booking) {
    return (
      <div className="max-w-4xl mx-auto px-4 py-16">
        <ErrorState
          title="Booking Not Found"
          message={bookingError?.message || 'Unable to load booking details.'}
          onRetry={refetchBooking}
        />
      </div>
    );
  }

  const bookingSeats = Array.isArray(booking.bookingSeats) ? booking.bookingSeats : [];
  const seatPrices = bookingSeats.map((seat) => Number(seat.unitPriceSnapshot));
  const hasSeatPriceBreakdown =
    seatPrices.length > 0 && seatPrices.every((price) => Number.isFinite(price));
  const ticketSubtotal = hasSeatPriceBreakdown
    ? seatPrices.reduce((sum, price) => sum + price, 0)
    : null;
  const hasUniformSeatPrice =
    hasSeatPriceBreakdown && seatPrices.every((price) => price === seatPrices[0]);
  const subtotalLabel = hasUniformSeatPrice
    ? `Tickets Subtotal (${bookingSeats.length} × ₹${seatPrices[0].toLocaleString('en-IN')})`
    : `Tickets Subtotal (${bookingSeats.length} tickets)`;
  const formatRupees = (amount) =>
    amount != null && Number.isFinite(Number(amount))
      ? `₹${Number(amount).toLocaleString('en-IN')}`
      : '—';
  const amountDue = formatRupees(booking.totalAmount);
  const holdProgressPercent =
    secondsRemaining === null
      ? 100
      : Math.max(0, Math.min(100, (secondsRemaining / 300) * 100));

  return (
    <div className="w-full min-h-screen bg-[#060608] text-white flex flex-col pb-24">
      {/* 1. HOLD COUNTDOWN BANNER */}
      <section
        role="region"
        aria-label="Hold Expiration Timer"
        className={`sticky top-16 z-40 w-full overflow-hidden border-b py-2.5 px-4 backdrop-blur-md transition-colors select-none ${
          isTimerUrgent
            ? 'bg-[#111218]/95 border-red-500/50 text-red-100 shadow-[0_6px_24px_rgba(229,9,20,0.16)]'
            : 'bg-[#111218]/90 border-red-500/20 text-[#A1A6B8]'
        }`}
      >
        <div className="max-w-7xl mx-auto flex items-center justify-between gap-3 text-xs sm:text-sm font-medium">
          <div className="flex items-center gap-2">
            <Lock className={`w-4 h-4 shrink-0 ${isTimerUrgent ? 'text-red-300 animate-pulse' : 'text-red-500'}`} />
            <span>Seats reserved for checkout. Complete payment before the timer expires.</span>
          </div>

          <div
            role="timer"
            className={`font-metadata font-bold text-sm sm:text-base px-3 py-1 rounded-lg border transition-all ${
              isTimerUrgent
                ? 'bg-red-500/[0.12] border-red-400/70 text-white shadow-[0_0_16px_rgba(229,9,20,0.28)]'
                : 'bg-white/[0.04] border-red-500/30 text-red-300'
            }`}
          >
            {formattedTimer}
          </div>
        </div>
        <div className="absolute inset-x-0 bottom-0 h-[2px] bg-white/[0.04]" aria-hidden="true">
          <div
            className={`h-full transition-[width] duration-1000 ${
              isTimerUrgent
                ? 'bg-red-400 shadow-[0_0_10px_rgba(229,9,20,0.8)]'
                : 'bg-red-600/80'
            }`}
            style={{ width: `${holdProgressPercent}%` }}
          />
        </div>
      </section>

      {/* 2. PROGRESS WIZARD */}
      <ProgressIndicator currentStep={3} />

      {/* 3. MAIN CHECKOUT CONTENT */}
      <main className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-8 w-full">
        <div className="grid grid-cols-1 lg:grid-cols-12 gap-8 items-start">
          {/* Left Column: Order Summary & Selected Seats (8 cols) */}
          <div className="lg:col-span-7 space-y-6">
            {/* Movie & Showtime Header Card */}
            <div className="relative overflow-hidden p-5 sm:p-6 bg-[#0F1015] border border-white/[0.07] rounded-2xl shadow-xl">
              {resolvedPosterUrl && (
                <img
                  src={resolvedPosterUrl}
                  alt=""
                  aria-hidden="true"
                  className="absolute -right-8 -top-8 h-[120%] w-2/3 object-cover opacity-[0.15] blur-2xl pointer-events-none"
                />
              )}
              <div className="absolute inset-0 bg-gradient-to-r from-[#0F1015] via-[#0F1015]/90 to-[#0F1015]/70 pointer-events-none" />
              <div className="relative flex gap-5">
              {resolvedPosterUrl ? (
                <img
                  src={resolvedPosterUrl}
                  alt={movie?.title || ''}
                  className="w-20 sm:w-24 aspect-[2/3] rounded-xl object-cover border border-white/[0.08] shrink-0 shadow-md"
                />
              ) : (
                <div className="w-20 sm:w-24 aspect-[2/3] rounded-xl bg-[#08080A] border border-white/[0.08] flex items-center justify-center shrink-0 text-[#64697D]">
                  <Film className="w-8 h-8" />
                </div>
              )}

              <div className="flex-1 min-w-0 space-y-2">
                <div className="flex flex-wrap items-center gap-2">
                  <span className="rounded border border-red-500/30 bg-red-500/[0.08] px-1.5 py-0.5 text-[10px] text-red-300">
                    {movie?.language || 'Feature'}
                  </span>
                  {show?.showFormat && (
                    <span className="rounded border border-white/[0.08] bg-white/[0.03] px-1.5 py-0.5 text-[10px] text-[#A1A6B8]">
                      {show.showFormat}
                    </span>
                  )}
                </div>

                <h2 className="text-xl sm:text-2xl font-black text-white tracking-tight leading-snug font-heading">
                  {movie?.title || 'Movie'}
                </h2>

                <div className="flex items-center gap-1.5 text-xs text-[#8E92A4]">
                  <MapPin className="w-3.5 h-3.5 text-red-500 shrink-0" />
                  <span className="text-[#F8FAFC] font-semibold">
                    {currentTheatre?.name || 'Cinema Theatre'}
                  </span>
                  <span>({currentTheatre?.city || 'Vijayawada'})</span>
                </div>

                {show?.startsAt && (
                  <div className="flex items-center gap-2 text-xs text-[#A1A6B8] font-medium font-metadata">
                    <Calendar className="w-3.5 h-3.5 text-[#8E92A4]" />
                    <span>
                      {new Date(show.startsAt).toLocaleDateString('en-IN', {
                        weekday: 'short',
                        day: 'numeric',
                        month: 'short',
                      })}
                    </span>
                    <span className="text-white/20">•</span>
                    <span className="text-red-300 font-semibold">
                      {new Date(show.startsAt).toLocaleTimeString('en-US', {
                        hour: 'numeric',
                        minute: '2-digit',
                        hour12: true,
                      })}
                    </span>
                  </div>
                )}
              </div>
              </div>
            </div>

            {/* Allocated Seats Breakdown */}
            <div className="p-5 sm:p-6 bg-[#0F1015] border border-white/[0.07] rounded-2xl shadow-xl space-y-4">
              <div className="flex items-center justify-between gap-3">
                <h3 className="text-xs font-bold uppercase tracking-[0.14em] text-[#A1A6B8]">
                  Selected Seats ({bookingSeats.length})
                </h3>
                <span className="text-[10px] uppercase tracking-wide text-red-300 font-semibold flex items-center gap-1.5 rounded-full border border-red-500/25 bg-red-500/[0.06] px-2.5 py-1">
                  <ShieldCheck className="w-4 h-4 text-emerald-300" />
                  Verified Lock
                </span>
              </div>

              {bookingSeats.length > 0 ? (
                <div className="flex flex-wrap gap-2.5">
                  {bookingSeats.map((seat) => (
                  <div
                    key={seat.bookingSeatId}
                    className="flex min-w-[205px] items-center gap-3 rounded-xl border border-red-500/30 bg-[#161822] px-3.5 py-2.5 text-xs"
                  >
                    <span className="inline-flex h-8 min-w-10 items-center justify-center rounded-lg border border-red-500/40 bg-red-500/[0.10] px-2 text-red-300 font-bold font-metadata">
                      {seat.seatLabelSnapshot}
                    </span>
                    <div className="min-w-0 flex-1">
                      <span className="block truncate text-[10px] uppercase tracking-[0.12em] text-[#8E92A4]">
                        {seat.seatCategorySnapshot || 'REGULAR'}
                      </span>
                      <span className="font-metadata font-semibold text-white">
                        {formatRupees(seat.unitPriceSnapshot)}
                      </span>
                    </div>
                  </div>
                  ))}
                </div>
              ) : (
                <p className="text-xs text-[#8E92A4]">Seat details are not available for this booking.</p>
              )}

              <p className="text-xs text-[#64697D]">
                Free cancellation available up to 2 hours before showtime.
              </p>
            </div>
          </div>

          {/* Right Column: Payment & Price Breakdown */}
          <div className="lg:col-span-5 lg:sticky lg:top-24 space-y-6">
            {/* Price Card */}
            <div className="p-6 bg-[#0F1015] border border-white/[0.08] rounded-2xl shadow-[0_24px_60px_rgba(0,0,0,0.75)] space-y-5">
              <h3 className="text-xs font-bold uppercase tracking-[0.14em] text-[#8E92A4]">
                Price Breakdown
              </h3>

              <div className="space-y-3 text-xs text-[#A1A6B8]">
                <div className="flex justify-between">
                  <span>{subtotalLabel}</span>
                  <span className="font-semibold text-white font-metadata">
                    {ticketSubtotal == null ? '—' : formatRupees(ticketSubtotal)}
                  </span>
                </div>
                <div className="flex justify-between border-t border-dashed border-white/10 pt-3 text-[#8E92A4]">
                  <span>Convenience Fee &amp; GST</span>
                  <span className="text-red-300 font-medium">Included</span>
                </div>
              </div>

              {/* Total Payable */}
              <div className="pt-4 border-t border-white/[0.07] flex items-end justify-between gap-3">
                <div>
                  <span className="text-xs font-bold uppercase tracking-wider text-white block">
                    Total Payable
                  </span>
                  <span className="mt-1 block text-[10px] text-[#64697D]">
                    Inclusive of all taxes &amp; booking fees
                  </span>
                </div>

                <div className="text-2xl sm:text-3xl font-bold text-white tracking-tight font-metadata">
                  {amountDue}
                </div>
              </div>

              {/* Payment Simulator Selection */}
              <div className="pt-4 border-t border-white/[0.07] space-y-3">
                <div className="flex items-center justify-between gap-2">
                  <label className="block text-xs font-bold uppercase tracking-wider text-[#A1A6B8]">
                    Select Payment Method
                  </label>
                  <span className="rounded-full border border-white/[0.08] bg-white/[0.03] px-2 py-0.5 text-[9px] font-semibold uppercase tracking-wider text-[#64697D]">
                    Sandbox Mode
                  </span>
                </div>

                <div className="space-y-2 text-xs">
                  {[
                    {
                      id: 'SIM_SUCCESS',
                      name: 'UPI / Instant Net Banking',
                      desc: 'Instant verified payment confirmation',
                      badge: 'Recommended',
                    },
                    {
                      id: 'SIM_FAILURE',
                      name: 'Simulate Bank Decline',
                      desc: 'Test issuer refusal or insufficient funds',
                      badge: 'Test Failure',
                    },
                    {
                      id: 'SIM_CANCELLED',
                      name: 'Simulate User Cancellation',
                      desc: 'Test customer aborting at bank gateway',
                      badge: 'Test Cancel',
                    },
                    {
                      id: 'SIM_UNKNOWN',
                      name: 'Simulate Gateway Timeout',
                      desc: 'Test 2-minute grace reconciliation flow',
                      badge: 'Test Recovery',
                    },
                  ].map((option) => (
                    <label
                      key={option.id}
                      className={`flex items-start gap-3 p-3.5 rounded-xl border cursor-pointer transition-all ${
                        providerName === option.id
                          ? 'bg-red-500/[0.07] border-[#E50914] shadow-[0_0_16px_rgba(229,9,20,0.10)]'
                          : 'bg-[#111218] border-white/[0.07] hover:border-white/15'
                      }`}
                    >
                      <input
                        type="radio"
                        name="payment_provider"
                        value={option.id}
                        checked={providerName === option.id}
                        onChange={(e) => setProviderName(e.target.value)}
                        className="peer sr-only"
                      />
                      <span
                        aria-hidden="true"
                        className={`mt-0.5 flex h-4 w-4 shrink-0 items-center justify-center rounded-full border transition-all peer-focus-visible:ring-2 peer-focus-visible:ring-red-500/60 ${
                          providerName === option.id
                            ? 'border-red-500 bg-red-500/10'
                            : 'border-white/20 bg-transparent'
                        }`}
                      >
                        {providerName === option.id && (
                          <span className="h-2 w-2 rounded-full bg-[#E50914] shadow-[0_0_8px_rgba(229,9,20,0.8)]" />
                        )}
                      </span>
                      <div className="flex-1">
                        <div className="flex items-center justify-between">
                          <span className="font-bold text-white text-xs">
                            {option.name}
                          </span>
                          <span className={`rounded border px-1.5 py-0.5 text-[10px] ${
                            option.id === 'SIM_SUCCESS'
                              ? 'border-emerald-500/25 bg-emerald-500/[0.06] text-emerald-300'
                              : 'border-white/[0.08] bg-white/[0.03] text-[#8E92A4]'
                          }`}>
                            {option.badge}
                          </span>
                        </div>
                        <p className="text-[11px] text-[#8E92A4] mt-0.5">
                          {option.desc}
                        </p>
                      </div>
                    </label>
                  ))}
                </div>
              </div>

              {/* Pay Button */}
              <div className="pt-2 space-y-3">
                <Button
                  variant="primary"
                  size="lg"
                  disabled={paymentMutation.isPending || (secondsRemaining !== null && secondsRemaining <= 0)}
                  isLoading={paymentMutation.isPending}
                  onClick={handlePayClick}
                  leftIcon={<Lock className="w-4 h-4" />}
                  className="w-full text-base font-semibold py-3.5 rounded-xl bg-[#E50914] hover:bg-[#ff1e29] shadow-[0_8px_28px_rgba(229,9,20,0.4)] transition-all"
                >
                  {paymentMutation.isPending
                    ? 'Contacting Payment Gateway...'
                    : <>Pay <span className="font-metadata">{amountDue}</span> Securely →</>}
                </Button>

                <Button
                  variant="ghost"
                  size="sm"
                  disabled={paymentMutation.isPending || releaseMutation.isPending}
                  onClick={() => releaseMutation.mutate()}
                  className="w-full text-xs text-[#8E92A4] hover:text-red-400"
                >
                  Cancel &amp; Release Seats
                </Button>
              </div>

              <div className="text-[10px] text-center text-[#64697D] flex items-center justify-center gap-1.5">
                <Lock className="w-3 h-3 text-red-400" />
                <span>256-Bit Encrypted Checkout</span>
              </div>
            </div>
          </div>
        </div>
      </main>

      {/* 4. HOLD EXPIRED MODAL */}
      <Modal
        isOpen={expiredModalOpen}
        onClose={() => {}}
        title="Seat Hold Expired"
        showCloseButton={false}
        description="Your 5-minute reservation window has elapsed."
      >
        <div className="space-y-4">
          <div className="flex items-start gap-3 p-4 rounded-xl bg-red-500/[0.06] border border-red-500/25 text-[#A1A6B8] text-xs leading-relaxed">
            <AlertTriangle className="w-5 h-5 text-red-400 shrink-0 mt-0.5" />
            <div>
              To ensure fair availability for all cinema guests, unpurchased seat holds expire after 5 minutes.
              Your seats have been returned to available inventory.
            </div>
          </div>

          <div className="flex justify-end pt-2">
            <Button
              variant="primary"
              size="sm"
              onClick={() => {
                navigate(showId ? `/shows/${showId}/seats` : '/movies');
              }}
            >
              Choose Seats Again
            </Button>
          </div>
        </div>
      </Modal>
    </div>
  );
}

export default CheckoutPage;
