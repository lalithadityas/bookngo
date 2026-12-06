import { useState } from 'react';
import { useParams, useNavigate, useLocation } from 'react-router';
import { useQuery } from '@tanstack/react-query';
import { getBookingById } from '../features/booking/api/bookingApi';
import { getShowById, getScreensByTheatre } from '../features/shows/api/showsAndTheatresApi';
import { getMovieById } from '../features/movies/api/moviesApi';
import { getTheatres } from '../features/shows/api/showsAndTheatresApi';
import { useToast } from '../context/useToast';
import { Button } from '../components/ui/Button';
import { ErrorState } from '../components/ui/ErrorState';
import { LoadingState } from '../components/ui/LoadingState';
import { getMoviePosterUrl } from '../features/movies/lib/moviePosters';
import {
  CheckCircle2,
  Ticket as TicketIcon,
  Calendar,
  Clock,
  MapPin,
  Film,
  Copy,
  Check,
  ArrowRight,
} from 'lucide-react';

function getShowDateTime(show, booking, navigationShow) {
  const directValues = [
    show?.startsAt,
    show?.startTime,
    navigationShow?.startsAt,
    navigationShow?.startTime,
    booking?.show?.startsAt,
    booking?.show?.startTime,
    booking?.startsAt,
    booking?.startTime,
  ];

  for (const value of directValues) {
    if (!value) continue;
    const parsed = new Date(value);
    if (!Number.isNaN(parsed.getTime())) return parsed;
  }

  const dateValue = show?.showDate || navigationShow?.showDate || booking?.showDate;
  const timeValue = show?.showTime || navigationShow?.showTime || booking?.showTime;
  if (!dateValue) return null;

  const time = typeof timeValue === 'string' && /^\d{1,2}:\d{2}/.test(timeValue)
    ? timeValue
    : '';
  const parsed = new Date(time ? `${String(dateValue).slice(0, 10)}T${time}` : dateValue);
  return Number.isNaN(parsed.getTime()) ? null : parsed;
}

export function BookingConfirmationPage() {
  const { bookingId } = useParams();
  const navigate = useNavigate();
  const location = useLocation();
  const toast = useToast();
  const [copied, setCopied] = useState(false);
  const navigationBooking = location.state?.bookingData || location.state?.booking || null;
  const navigationShow = location.state?.show || null;

  // 1. Fetch Booking
  const {
    data: booking,
    isLoading: isBookingLoading,
    isError: isBookingError,
    error: bookingError,
    refetch: refetchBooking,
  } = useQuery({
    queryKey: ['booking', bookingId],
    queryFn: ({ signal }) => getBookingById(bookingId, { signal }),
    enabled: Boolean(bookingId),
    initialData: navigationBooking || undefined,
  });

  // 2. Fetch Show details
  const { data: show } = useQuery({
    queryKey: ['show', booking?.showId || navigationShow?.showId],
    queryFn: ({ signal }) => getShowById(booking?.showId || navigationShow?.showId, { signal }),
    enabled: Boolean(booking?.showId || navigationShow?.showId),
    initialData: navigationShow || undefined,
  });

  // 3. Fetch Movie details
  const { data: movie } = useQuery({
    queryKey: ['movie', show?.movieId],
    queryFn: () => getMovieById(show.movieId),
    enabled: Boolean(show?.movieId),
  });

  // 4. Fetch Theatres to find theatre name
  const { data: theatres = [] } = useQuery({
    queryKey: ['theatres'],
    queryFn: () => getTheatres(),
  });

  const theatre = theatres.find((t) => t.theatreId === show?.theatreId);
  const { data: screens = [] } = useQuery({
    queryKey: ['theatreScreens', show?.theatreId],
    queryFn: () => getScreensByTheatre(show.theatreId),
    enabled: Boolean(show?.theatreId),
  });
  const screen = screens.find((item) => item.screenId === show?.screenId);

  const handleCopyBookingId = () => {
    if (!bookingId) return;
    navigator.clipboard.writeText(bookingId);
    setCopied(true);
    toast.success('Booking ID copied to clipboard');
    setTimeout(() => setCopied(false), 2000);
  };

  if (isBookingLoading) {
    return (
      <div className="min-h-[80vh] flex items-center justify-center bg-[#060608]">
        <LoadingState message="Loading your confirmed booking details..." />
      </div>
    );
  }

  if (isBookingError || !booking) {
    return (
      <div className="min-h-[80vh] flex items-center justify-center bg-[#060608] p-4">
        <ErrorState
          title="Booking Not Found"
          message={bookingError?.message || 'Unable to retrieve booking confirmation.'}
          onRetry={refetchBooking}
        />
      </div>
    );
  }

  const showDateTime = getShowDateTime(show, booking, navigationShow);
  const formattedDate = showDateTime
    ? showDateTime.toLocaleDateString('en-IN', {
        weekday: 'short',
        day: 'numeric',
        month: 'short',
        year: 'numeric',
      })
    : 'Date unavailable';
  const formattedTime = showDateTime
    ? showDateTime.toLocaleTimeString('en-IN', {
        hour: '2-digit',
        minute: '2-digit',
        hour12: true,
      })
    : 'Time unavailable';

  const seatLabels = (booking.bookingSeats || [])
    .map((s) => s.seatLabelSnapshot)
    .filter(Boolean)
    .join(', ');
  const ticketCount = booking.bookingSeats?.length || 0;
  const amountPaid = booking.totalAmount == null
    ? '—'
    : `₹${Number(booking.totalAmount).toLocaleString('en-IN')}`;
  const moviePoster = getMoviePosterUrl(movie);

  return (
    <main className="relative min-h-[85vh] overflow-hidden bg-[#060608] px-4 py-8 text-white sm:px-6 sm:py-12">
      {moviePoster && (
        <img
          src={moviePoster}
          alt=""
          aria-hidden="true"
          className="pointer-events-none absolute -top-24 left-1/2 h-[480px] w-[680px] -translate-x-1/2 object-cover opacity-[0.12] blur-[90px]"
        />
      )}
      <div className="relative mx-auto max-w-3xl">
        <header className="mb-6 text-center">
          <span className="inline-flex items-center gap-2 rounded-full border border-emerald-500/20 bg-emerald-500/[0.07] px-3 py-1 text-[11px] font-semibold uppercase tracking-[0.14em] text-emerald-300">
            <CheckCircle2 className="h-3.5 w-3.5" />
            Booking Confirmed
          </span>
          <h1 className="mt-3 font-heading text-2xl font-bold tracking-tight sm:text-3xl">
            You're going to the movies
          </h1>
          <p className="mt-1 text-sm text-[#8E92A4]">
            Your seats are secured. Your cinema pass is ready.
          </p>
        </header>

        <section className="overflow-hidden rounded-3xl border border-white/[0.08] bg-[#0F1015] shadow-[0_30px_80px_rgba(0,0,0,0.8)]">
          <div className="relative flex items-center justify-between gap-4 overflow-hidden border-b border-white/[0.07] px-5 py-4 sm:px-7">
            {moviePoster && (
              <img
                src={moviePoster}
                alt=""
                aria-hidden="true"
                className="absolute inset-0 h-full w-full object-cover opacity-20 blur-xl"
              />
            )}
            <div className="absolute inset-0 bg-gradient-to-r from-[#0F1015]/95 via-[#0F1015]/85 to-[#0F1015]/75" />
            <div className="relative min-w-0">
              <span className="text-[10px] uppercase tracking-[0.18em] text-[#8E92A4]">
                Booking Reference
              </span>
              <div className="mt-1 flex items-center gap-2">
                <span className="truncate font-metadata text-xs font-semibold text-white sm:text-sm">
                  {bookingId}
                </span>
                <button
                  type="button"
                  onClick={handleCopyBookingId}
                  aria-label="Copy booking reference"
                  className="rounded-md p-1 text-[#8E92A4] transition hover:bg-white/10 hover:text-white"
                >
                  {copied ? <Check className="h-4 w-4 text-emerald-300" /> : <Copy className="h-4 w-4" />}
                </button>
              </div>
            </div>
            <span className="relative shrink-0 rounded-full border border-emerald-500/25 bg-emerald-500/[0.08] px-3 py-1 text-[10px] font-semibold uppercase tracking-wider text-emerald-300">
              Active Pass
            </span>
          </div>

          <div className="p-5 sm:p-7">
            <div className="flex items-center gap-4 sm:gap-5">
              {moviePoster ? (
                <img
                  src={moviePoster}
                  alt={movie?.title || 'Movie poster'}
                  className="h-24 w-16 shrink-0 rounded-xl border border-white/10 object-cover shadow-lg sm:h-28 sm:w-[74px]"
                  onError={(event) => {
                    event.currentTarget.style.display = 'none';
                  }}
                />
              ) : (
                <div className="flex h-24 w-16 shrink-0 items-center justify-center rounded-xl border border-white/10 bg-white/[0.04] text-[#64697D] sm:h-28 sm:w-[74px]">
                  <Film className="h-6 w-6" />
                </div>
              )}
              <div className="min-w-0">
                <span className="text-[10px] font-semibold uppercase tracking-[0.18em] text-[#64697D]">
                  BookNGo Cinema Pass
                </span>
                <h2 className="mt-1 truncate font-heading text-xl font-bold tracking-tight sm:text-2xl">
                  {movie?.title || 'Confirmed movie'}
                </h2>
                <div className="mt-2 flex flex-wrap gap-1.5">
                  {[show?.format || show?.showFormat, show?.language, movie?.certification]
                    .filter(Boolean)
                    .map((label) => (
                      <span
                        key={label}
                        className="rounded-md border border-white/[0.08] bg-white/[0.04] px-2 py-1 text-[10px] font-medium text-[#A1A6B8]"
                      >
                        {label}
                      </span>
                    ))}
                </div>
                <p className="mt-2 flex items-center gap-1.5 truncate text-xs text-[#8E92A4]">
                  <MapPin className="h-3.5 w-3.5 shrink-0 text-[#E50914]" />
                  {theatre?.name || 'Cinema Theatre'}
                  {theatre?.city ? `, ${theatre.city}` : ''}
                </p>
              </div>
            </div>

            <div className="mt-6 grid grid-cols-2 gap-x-4 gap-y-5 border-t border-white/[0.07] pt-5 sm:grid-cols-3">
              <div>
                <span className="flex items-center gap-1.5 text-[10px] uppercase tracking-wider text-[#64697D]">
                  <Calendar className="h-3.5 w-3.5" /> Date
                </span>
                <p className="mt-1.5 text-xs font-medium text-white sm:text-sm">{formattedDate}</p>
              </div>
              <div>
                <span className="flex items-center gap-1.5 text-[10px] uppercase tracking-wider text-[#64697D]">
                  <Clock className="h-3.5 w-3.5" /> Showtime
                </span>
                <p className="mt-1.5 font-metadata text-xs font-medium text-white sm:text-sm">{formattedTime}</p>
              </div>
              <div>
                <span className="flex items-center gap-1.5 text-[10px] uppercase tracking-wider text-[#64697D]">
                  <Film className="h-3.5 w-3.5" /> Screen
                </span>
                <p className="mt-1.5 truncate text-xs font-medium text-white sm:text-sm">
                  {screen?.screenName || 'Screen unavailable'}
                </p>
              </div>
              <div>
                <span className="flex items-center gap-1.5 text-[10px] uppercase tracking-wider text-[#64697D]">
                  <TicketIcon className="h-3.5 w-3.5" /> Seats
                </span>
                <p className="mt-1.5 truncate font-metadata text-xs font-semibold text-[#FF2A36] sm:text-sm">
                  {seatLabels || 'Seat details unavailable'}
                </p>
              </div>
              <div>
                <span className="text-[10px] uppercase tracking-wider text-[#64697D]">Tickets</span>
                <p className="mt-1.5 font-metadata text-xs font-medium text-white sm:text-sm">
                  {String(ticketCount).padStart(2, '0')}
                </p>
              </div>
              <div>
                <span className="text-[10px] uppercase tracking-wider text-[#64697D]">Amount Paid</span>
                <p className="mt-1.5 font-metadata text-xs font-semibold text-white sm:text-sm">
                  {amountPaid}
                </p>
              </div>
            </div>
          </div>
        </section>

        <div className="mt-4 grid grid-cols-1 gap-3 sm:grid-cols-2">
          <Button
            variant="primary"
            onClick={() => navigate(`/bookings/${bookingId}/ticket`, { state: { booking, show } })}
            rightIcon={<ArrowRight className="h-4 w-4" />}
            className="inline-flex items-center justify-center gap-2 whitespace-nowrap rounded-xl bg-[#E50914] py-3 font-semibold shadow-[0_8px_24px_rgba(229,9,20,0.3)] hover:bg-[#ff1e29]"
          >
            Open Ticket Pass
          </Button>
          <Button
            variant="outline"
            onClick={() => navigate('/history')}
            className="inline-flex items-center justify-center gap-2 whitespace-nowrap rounded-xl border-white/10 bg-white/[0.04] py-3 text-white hover:bg-white/[0.08]"
          >
            My Bookings
          </Button>
        </div>
        <p className="mt-4 text-center text-[11px] text-[#64697D]">
          Present your ticket pass at entry · Arrive 15 minutes before showtime
        </p>
      </div>
    </main>
  );
}

export default BookingConfirmationPage;
