import { useState } from 'react';
import { useParams, useNavigate, useLocation } from 'react-router';
import { useQuery } from '@tanstack/react-query';
import { getTicketByBooking, getBookingById } from '../features/booking/api/bookingApi';
import {
  getShowById,
  getTheatres,
  getScreensByTheatre,
} from '../features/shows/api/showsAndTheatresApi';
import { getMovieById } from '../features/movies/api/moviesApi';
import { useToast } from '../context/useToast';
import { Button } from '../components/ui/Button';
import { LoadingState } from '../components/ui/LoadingState';
import { ErrorState } from '../components/ui/ErrorState';
import {
  Printer,
  Share2,
  ArrowLeft,
  AlertCircle,
} from 'lucide-react';

function getShowDateTime(show, booking, navigationShow, snapshot) {
  const directValues = [
    show?.startsAt,
    show?.startTime,
    navigationShow?.startsAt,
    navigationShow?.startTime,
    booking?.show?.startsAt,
    booking?.show?.startTime,
    booking?.startsAt,
    booking?.startTime,
    snapshot?.startsAt,
    snapshot?.startTime,
  ];

  for (const value of directValues) {
    if (!value) continue;
    const parsed = new Date(value);
    if (!Number.isNaN(parsed.getTime())) return parsed;
  }

  const dateValue = show?.showDate || navigationShow?.showDate || booking?.showDate || snapshot?.showDate;
  const timeValue = show?.showTime || navigationShow?.showTime || booking?.showTime || snapshot?.showTime;
  if (!dateValue) return null;

  const time = typeof timeValue === 'string' && /^\d{1,2}:\d{2}/.test(timeValue)
    ? timeValue
    : '';
  const parsed = new Date(time ? `${String(dateValue).slice(0, 10)}T${time}` : dateValue);
  return Number.isNaN(parsed.getTime()) ? null : parsed;
}

function getScreenNumber(screen, show, booking, snapshot) {
  const values = [
    screen?.screenNumber,
    screen?.screenName,
    screen?.auditoriumNumber,
    screen?.auditoriumName,
    screen?.name,
    show?.screenNumber,
    show?.screenName,
    show?.auditoriumNumber,
    show?.auditoriumName,
    show?.screen?.screenNumber,
    show?.screen?.screenName,
    show?.screen?.name,
    typeof show?.screen === 'string' ? show.screen : null,
    booking?.screenNumber,
    booking?.screenName,
    booking?.auditoriumNumber,
    booking?.auditoriumName,
    booking?.screen?.screenNumber,
    booking?.screen?.screenName,
    booking?.screen?.name,
    typeof booking?.screen === 'string' ? booking.screen : null,
    snapshot?.screenNumber,
    snapshot?.screenName,
    snapshot?.auditoriumNumber,
    snapshot?.auditoriumName,
    snapshot?.screen?.screenNumber,
    snapshot?.screen?.screenName,
    snapshot?.screen?.name,
  ];

  const value = values.find((candidate) => candidate !== null && candidate !== undefined && String(candidate).trim());
  if (value === undefined) return '01';

  const label = String(value).trim();
  const number = label.match(/\d+/)?.[0];
  if (number) return number.padStart(2, '0');
  return label.replace(/^(screen|auditorium)\s*/i, '').trim() || '01';
}

function getSeatDetails(seats) {
  const labels = seats
    .map((seat) => seat.seatLabelSnapshot || seat.seatLabel)
    .filter(Boolean);
  labels.sort((first, second) => String(first).localeCompare(String(second), undefined, {
    numeric: true,
    sensitivity: 'base',
  }));
  const parsedLabels = labels.map((label) => {
    const match = String(label).trim().match(/^([A-Za-z]+)\s*[- ]?\s*(\d+)$/);
    return match ? { row: match[1].toUpperCase(), number: Number(match[2]) } : null;
  });
  const parsed = parsedLabels.filter(Boolean);
  const row = parsed[0]?.row
    || seats.find((seat) => seat.rowLabel || seat.rowName || seat.row)?.rowLabel
    || seats.find((seat) => seat.rowLabel || seat.rowName || seat.row)?.rowName
    || seats.find((seat) => seat.rowLabel || seat.rowName || seat.row)?.row
    || '—';
  const numbers = parsed.map((seat) => seat.number).sort((a, b) => a - b);
  const isOneRow = parsed.length === labels.length && parsed.every((seat) => seat.row === row);
  const isContiguous = isOneRow && numbers.length > 1
    && numbers[numbers.length - 1] - numbers[0] + 1 === numbers.length;
  const seatRange = isContiguous
    ? `${numbers[0]}–${numbers[numbers.length - 1]}`
    : numbers.join(', ') || '—';

  return {
    labels,
    row,
    seatRange,
    seatCallout: labels.join(', ') || '—',
  };
}

function formatTicketDate(date, withYear = true) {
  if (!date) return 'DATE N/A';
  const day = String(date.getDate()).padStart(2, '0');
  const month = String(date.getMonth() + 1).padStart(2, '0');
  const year = String(date.getFullYear());
  return `${day}/${month}/${withYear ? year : year.slice(-2)}`;
}

export function DigitalTicketPage() {
  const { bookingId } = useParams();
  const navigate = useNavigate();
  const location = useLocation();
  const toast = useToast();
  const [copied, setCopied] = useState(false);
  const navigationBooking = location.state?.booking || location.state?.bookingData || null;
  const navigationShow = location.state?.show || null;

  const {
    data: ticket,
    isLoading: isTicketLoading,
    isError: isTicketError,
    error: ticketError,
    refetch: refetchTicket,
  } = useQuery({
    queryKey: ['ticket', bookingId],
    queryFn: ({ signal }) => getTicketByBooking(bookingId, { signal }),
    enabled: Boolean(bookingId),
  });

  const { data: booking } = useQuery({
    queryKey: ['booking', bookingId],
    queryFn: ({ signal }) => getBookingById(bookingId, { signal }),
    enabled: Boolean(bookingId),
    initialData: navigationBooking || undefined,
  });

  const snapshot = ticket?.historicalSnapshot;
  const ticketCode = ticket?.ticketCode || bookingId;
  const showId = booking?.showId || snapshot?.showId || navigationShow?.showId;
  const { data: show } = useQuery({
    queryKey: ['show', showId],
    queryFn: ({ signal }) => getShowById(showId, { signal }),
    enabled: Boolean(showId),
    initialData: navigationShow || undefined,
  });

  const movieId = show?.movieId || snapshot?.movieId;
  const { data: movie } = useQuery({
    queryKey: ['movie', movieId],
    queryFn: ({ signal }) => getMovieById(movieId, { signal }),
    enabled: Boolean(movieId),
  });

  const { data: theatres = [] } = useQuery({
    queryKey: ['theatres'],
    queryFn: () => getTheatres(),
  });
  const theatreId = show?.theatreId || booking?.theatreId || snapshot?.theatreId;
  const theatre = theatres.find((item) => String(item.theatreId) === String(theatreId));

  const { data: screens = [] } = useQuery({
    queryKey: ['theatreScreens', theatreId],
    queryFn: ({ signal }) => getScreensByTheatre(theatreId, { signal }),
    enabled: Boolean(theatreId),
  });
  const screenId = show?.screenId || booking?.screenId || snapshot?.screenId;
  const screen = screens.find((item) => String(item.screenId) === String(screenId));

  const handlePrint = () => window.print();

  const handleCopyCode = async () => {
    if (!ticketCode) return;
    try {
      await navigator.clipboard.writeText(ticketCode);
      setCopied(true);
      toast.success('Ticket code copied to clipboard');
      setTimeout(() => setCopied(false), 2000);
    } catch (error) {
      toast.error(error.message || 'Unable to copy the ticket code.');
    }
  };

  if (isTicketLoading) {
    return (
      <div className="flex min-h-[85vh] items-center justify-center bg-[#060608]">
        <LoadingState message="Generating your cinema digital pass..." />
      </div>
    );
  }

  if (isTicketError || !ticket) {
    return (
      <div className="flex min-h-[85vh] items-center justify-center bg-[#060608] p-4">
        <ErrorState
          title="Digital Ticket Unavailable"
          message={
            ticketError?.message ||
            'Ticket is only generated for confirmed bookings. If your payment is still processing, please check back shortly.'
          }
          onRetry={refetchTicket}
        />
      </div>
    );
  }

  const showDateTime = getShowDateTime(show, booking, navigationShow, snapshot);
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
  const ticketDate = formatTicketDate(showDateTime, false);
  const stubDate = formatTicketDate(showDateTime, false);
  const receiptDate = formatTicketDate(showDateTime);
  const seats = booking?.bookingSeats || snapshot?.seats || [];
  const seatDetails = getSeatDetails(seats);
  const ticketCount = seatDetails.labels.length || seats.length || 1;
  const amountPaid = booking?.totalAmount == null
    ? '—'
    : `₹${Number(booking.totalAmount).toLocaleString('en-IN')}`;
  const screenNumber = getScreenNumber(screen, show, booking, snapshot);
  const theatreName = theatre?.name
    || show?.theatreName
    || show?.theatre?.name
    || booking?.theatreName
    || booking?.theatre?.name
    || snapshot?.theatreName
    || 'Cinema Theatre';
  const movieTitle = movie?.title || snapshot?.movieTitle || 'Selected Movie';
  const movieFormat = show?.showFormat || show?.format || snapshot?.format || '2D';
  const isCancelled = ticket.status === 'CANCELLED';

  const handleShare = async () => {
    const shareData = {
      title: `BookNGo Ticket: ${movieTitle}`,
      text: `My movie ticket for ${movieTitle} on ${formattedDate} at ${formattedTime}. Ticket Code: ${ticketCode}`,
      url: window.location.href,
    };

    try {
      if (navigator.share) {
        await navigator.share(shareData);
      } else {
        await navigator.clipboard.writeText(window.location.href);
        toast.success('Ticket link copied to clipboard');
      }
    } catch (error) {
      if (error.name !== 'AbortError') {
        toast.error(error.message || 'Unable to share the ticket.');
      }
    }
  };

  return (
    <main className="min-h-[85vh] bg-[#060608] px-4 py-6 text-white sm:px-6 sm:py-9 print:min-h-0 print:bg-white print:p-0 print:text-black">
      <div className="mx-auto max-w-3xl">
        <header className="mb-5 flex items-center justify-between gap-3 print:hidden">
          <button
            type="button"
            onClick={() => navigate('/history')}
            className="inline-flex items-center gap-2 text-sm text-[#A1A6B8] transition hover:text-white"
          >
            <ArrowLeft className="h-4 w-4" />
            Back to Bookings
          </button>
          <span className="inline-flex shrink-0 items-center gap-2 rounded-full border border-emerald-500/20 bg-emerald-500/[0.06] px-3 py-1.5 text-[10px] font-medium text-emerald-300 sm:text-xs">
            <span className={`h-1.5 w-1.5 rounded-full ${isCancelled ? 'bg-red-500' : 'bg-emerald-400 animate-pulse'}`} />
            {isCancelled ? 'Booking Cancelled' : 'Booking Confirmed · Active Pass'}
          </span>
        </header>

        {isCancelled && (
          <div className="mb-4 flex items-center gap-3 rounded-xl border border-red-500/25 bg-red-500/[0.07] p-3 text-sm text-red-200 print:hidden">
            <AlertCircle className="h-4 w-4 shrink-0 text-red-400" />
            This ticket has been cancelled. Admission is no longer permitted.
          </div>
        )}

        <section
          className="relative mx-auto overflow-hidden rounded-xl shadow-2xl print:shadow-none"
          style={{ border: 'none', borderRadius: '12px' }}
        >
          <span
            aria-hidden="true"
            className="absolute -top-2.5 z-30 h-5 w-5 -translate-x-1/2 rounded-full print:hidden"
            style={{ left: '34%', backgroundColor: '#060608' }}
          />
          <span
            aria-hidden="true"
            className="absolute -bottom-2.5 z-30 h-5 w-5 -translate-x-1/2 rounded-full print:hidden"
            style={{ left: '34%', backgroundColor: '#060608' }}
          />
          <span
            aria-hidden="true"
            className="pointer-events-none absolute inset-y-0 z-20 print:hidden"
            style={{ left: '34%', borderRight: '2px dashed #D0CEC7' }}
          />
          <div
            className="grid h-14"
            style={{ gridTemplateColumns: '34% 66%', backgroundColor: '#C9302C', color: '#FFFFFF' }}
          >
            <div
              className="flex items-center justify-center px-3 text-center"
              style={{ backgroundColor: '#C9302C', color: '#FFFFFF' }}
            >
              <span
                className="line-clamp-2 font-metadata text-[9px] font-bold uppercase tracking-[0.12em] sm:text-[11px]"
                style={{ color: '#FFFFFF' }}
              >
                {theatreName}
              </span>
            </div>
            <div
              className="flex min-w-0 items-center justify-center px-2 text-center sm:px-6"
              style={{ backgroundColor: '#C9302C', color: '#FFFFFF' }}
            >
              <span
                className="truncate font-heading text-base font-extrabold uppercase tracking-wider sm:text-2xl"
                style={{ color: '#FFFFFF' }}
              >
                {movieTitle}
              </span>
            </div>
          </div>

          <div
            className="grid"
            style={{
              gridTemplateColumns: '34% 66%',
              backgroundColor: '#F8F7F4',
              color: '#2B2E38',
            }}
          >
            <aside
              className="flex min-h-[286px] min-w-0 flex-col justify-between p-2.5 sm:p-5"
              style={{
                backgroundColor: '#F8F7F4',
                color: '#2B2E38',
              }}
            >
              <div>
                <h1
                  className="line-clamp-2 font-heading text-base font-semibold uppercase leading-tight tracking-wide"
                  style={{ color: '#2B2E38' }}
                >
                  {movieTitle}
                </h1>
                <div className="mt-3 grid grid-cols-3 gap-1">
                  <div className="min-w-0">
                    <span className="block text-[9px] font-medium uppercase tracking-wide" style={{ color: '#7A7F8C' }}>
                      Show Date
                    </span>
                    <span className="mt-1 block truncate font-metadata text-xs font-bold" style={{ color: '#2B2E38' }}>
                      {stubDate}
                    </span>
                  </div>
                  <div className="min-w-0">
                    <span className="block text-[9px] font-medium uppercase tracking-wide" style={{ color: '#7A7F8C' }}>
                      Show Time
                    </span>
                    <span className="mt-1 block truncate font-metadata text-xs font-bold" style={{ color: '#2B2E38' }}>
                      {showDateTime ? formattedTime : 'TIME N/A'}
                    </span>
                  </div>
                  <div className="min-w-0">
                    <span className="block text-[9px] font-medium uppercase tracking-wide" style={{ color: '#7A7F8C' }}>
                      Theatre
                    </span>
                    <span className="mt-1 block truncate font-metadata text-xs font-bold" style={{ color: '#2B2E38' }}>
                      {movieFormat}
                    </span>
                  </div>
                </div>
              </div>

              <div className="my-2 grid grid-cols-3 gap-1 py-3 text-center">
                <div className="min-w-0">
                  <span className="block text-[9px] font-medium uppercase tracking-wide" style={{ color: '#7A7F8C' }}>
                    Row
                  </span>
                  <span className="mt-1 block truncate font-heading text-2xl font-extrabold leading-none" style={{ color: '#2B2E38' }}>
                    {seatDetails.row}
                  </span>
                </div>
                <div className="min-w-0">
                  <span className="block text-[9px] font-medium uppercase tracking-wide" style={{ color: '#7A7F8C' }}>
                    Seats
                  </span>
                  <span className="mt-1 block truncate font-heading text-2xl font-extrabold leading-none" style={{ color: '#2B2E38' }}>
                    {seatDetails.seatRange}
                  </span>
                </div>
                <div className="min-w-0">
                  <span className="block text-[9px] font-medium uppercase tracking-wide" style={{ color: '#7A7F8C' }}>
                    Screen
                  </span>
                  <span className="mt-1 block truncate font-heading text-2xl font-extrabold leading-none" style={{ color: '#2B2E38' }}>
                    {screenNumber}
                  </span>
                </div>
              </div>

              <div className="mt-3 flex flex-col items-center pt-2">
                <svg
                  viewBox="0 0 141 44"
                  preserveAspectRatio="none"
                  className="h-11 w-full"
                  style={{ backgroundColor: '#F8F7F4', display: 'block' }}
                  role="img"
                  aria-label={`Barcode for ${ticketCode}`}
                >
                  {[2, 1, 3, 1, 1, 2, 4, 1, 2, 1, 3, 2, 1, 1, 4, 1, 2, 3, 1, 2, 1, 4, 2, 1, 3, 1, 2, 4, 1, 2, 1, 3, 2, 1, 1, 4, 2, 1, 3, 1, 2, 1, 4, 2, 1, 3, 2, 1].map((width, index, bars) => (
                    <rect
                      key={index}
                      x={bars.slice(0, index).reduce((total, barWidth) => total + barWidth + 1, 0)}
                      y="0"
                      width={width}
                      height="44"
                      fill="#18191F"
                    />
                  ))}
                </svg>
                <button
                  type="button"
                  onClick={handleCopyCode}
                  title={copied ? 'Ticket code copied' : 'Copy ticket code'}
                  aria-label="Copy ticket code"
                  className="mt-1 max-w-full truncate font-metadata text-[10px] tracking-wider"
                  style={{ color: '#4A4E5A' }}
                >
                  {ticketCode}
                </button>
                <span className="sr-only">
                  Admit {String(ticketCount).padStart(2, '0')}
                </span>
              </div>
            </aside>

            <div
              className="relative flex min-h-[286px] min-w-0 flex-col justify-between overflow-hidden px-3.5 py-5 sm:px-7 sm:py-6"
              style={{ backgroundColor: '#F8F7F4', color: '#2B2E38' }}
            >
              <div className="relative z-10 grid grid-cols-3 gap-1 pb-4 text-center sm:gap-3 sm:pb-5">
                <div className="min-w-0">
                  <span className="mb-1 block text-[8px] font-semibold uppercase tracking-widest sm:text-[11px]" style={{ color: '#7A7F8C' }}>
                    Show Date
                  </span>
                  <span className="block truncate font-heading text-sm font-bold sm:text-2xl" style={{ color: '#2B2E38' }}>
                    {ticketDate}
                  </span>
                </div>
                <div className="min-w-0">
                  <span className="mb-1 block text-[8px] font-semibold uppercase tracking-widest sm:text-[11px]" style={{ color: '#7A7F8C' }}>
                    Show Time
                  </span>
                  <span className="block truncate font-heading text-sm font-bold sm:text-2xl" style={{ color: '#2B2E38' }}>
                    {showDateTime ? formattedTime : 'TIME N/A'}
                  </span>
                </div>
                <div className="min-w-0">
                  <span className="mb-1 block text-[8px] font-semibold uppercase tracking-widest sm:text-[11px]" style={{ color: '#7A7F8C' }}>
                    Theatre
                  </span>
                  <span className="block truncate font-heading text-sm font-bold sm:text-2xl" style={{ color: '#2B2E38' }}>
                    {movieFormat}
                  </span>
                </div>
              </div>

              <div className="relative my-5 sm:my-6">
                <span
                  aria-hidden="true"
                  className="pointer-events-none absolute inset-0 z-0 flex select-none items-center justify-center font-heading tracking-tight"
                  style={{ color: 'rgba(0, 0, 0, 0.04)', fontSize: '4.5rem', fontWeight: 900 }}
                >
                  BookNGo
                </span>
                <div
                  className="relative z-10 grid items-center gap-1 text-center sm:gap-3"
                  style={{ gridTemplateColumns: '0.8fr 1.8fr 0.8fr' }}
                >
                  <div className="relative z-10 min-w-0">
                    <span className="mb-1 block text-[8px] font-semibold uppercase tracking-widest sm:text-[11px]" style={{ color: '#7A7F8C' }}>
                      Row
                    </span>
                    <span className="block truncate font-heading text-4xl font-extrabold leading-none sm:text-5xl" style={{ color: '#2B2E38' }}>
                      {seatDetails.row}
                    </span>
                  </div>
                  <div className="relative z-10 min-w-0">
                    <span className="mb-1 block text-[8px] font-semibold uppercase tracking-widest sm:text-[11px]" style={{ color: '#7A7F8C' }}>
                      Seats
                    </span>
                    <span className="block whitespace-nowrap font-heading text-[clamp(12px,2.7vw,30px)] font-extrabold leading-tight tracking-tight sm:text-[clamp(16px,2.7vw,30px)]" style={{ color: '#C9302C' }}>
                      {seatDetails.seatCallout}
                    </span>
                  </div>
                  <div className="relative z-10 min-w-0">
                    <span className="mb-1 block text-[8px] font-semibold uppercase tracking-widest sm:text-[11px]" style={{ color: '#7A7F8C' }}>
                      Auditorium
                    </span>
                    <span className="block truncate font-heading text-4xl font-extrabold leading-none sm:text-5xl" style={{ color: '#2B2E38' }}>
                      {screenNumber}
                    </span>
                  </div>
                </div>
              </div>

              <div className="relative z-10 flex items-end justify-between gap-2 pt-3">
                <div className="min-w-0 font-metadata text-[8px] font-medium leading-relaxed sm:text-[11px]" style={{ color: '#4A4E5A' }}>
                  <p className="truncate">REF: {bookingId}</p>
                  <p className="truncate">{receiptDate} - {amountPaid} PAID BOOKNGO</p>
                </div>
                <div className="flex shrink-0 items-center gap-1.5" style={{ color: '#C9302C' }}>
                  <span className="flex h-6 w-6 items-center justify-center rounded-sm font-heading text-sm font-extrabold sm:h-8 sm:w-8 sm:text-lg" style={{ backgroundColor: '#C9302C', color: '#FFFFFF' }}>
                    B
                  </span>
                  <span className="font-heading text-sm font-extrabold tracking-tight sm:text-xl" style={{ color: '#C9302C' }}>
                    BookNGo
                  </span>
                </div>
              </div>
            </div>
          </div>
        </section>

        <div className="mt-4 grid grid-cols-1 gap-3 sm:grid-cols-2 print:hidden">
          <Button
            variant="primary"
            onClick={handlePrint}
            leftIcon={<Printer className="h-4 w-4" />}
            className="inline-flex items-center justify-center gap-2 whitespace-nowrap rounded-xl bg-[#E50914] py-3 font-semibold shadow-[0_8px_24px_rgba(229,9,20,0.35)] hover:bg-[#ff1e29]"
          >
            Download PDF Pass
          </Button>
          <Button
            variant="outline"
            onClick={handleShare}
            leftIcon={<Share2 className="h-4 w-4" />}
            className="inline-flex items-center justify-center gap-2 whitespace-nowrap rounded-xl border border-white/10 bg-white/[0.04] py-3 font-medium text-white hover:bg-white/[0.08]"
          >
            Share Ticket
          </Button>
        </div>

        <p className="mt-4 text-center text-[10px] text-[#64697D] print:hidden">
          Present QR code at entry · Arrive 15 mins prior · Non-transferable pass
        </p>
      </div>
    </main>
  );
}

export default DigitalTicketPage;
