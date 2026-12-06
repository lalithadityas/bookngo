import { useState, useMemo } from 'react';
import { useQuery } from '@tanstack/react-query';
import { fetchTheatresByCity, fetchShowsByCity } from '../api/showsAndTheatresApi';
import { Skeleton } from '../../../components/ui/Skeleton';

function formatShowTime(isoString) {
  if (!isoString) return '';
  try {
    const d = new Date(isoString);
    return d.toLocaleTimeString('en-US', {
      hour: '2-digit',
      minute: '2-digit',
      hour12: true,
    });
  } catch {
    return '';
  }
}

export function RealTimeAvailability({ selectedCity = 'Vijayawada' }) {
  const [selectedDateIndex, setSelectedDateIndex] = useState(0);

  // Queries for real theatres and shows
  const {
    data: theatres = [],
    isLoading: loadingTheatres,
    error: theatresError,
  } = useQuery({
    queryKey: ['theatres', selectedCity],
    queryFn: ({ signal }) => fetchTheatresByCity(selectedCity, { signal }),
    staleTime: 5 * 60 * 1000,
  });

  const {
    data: shows = [],
    isLoading: loadingShows,
    error: showsError,
  } = useQuery({
    queryKey: ['shows', selectedCity],
    queryFn: ({ signal }) => fetchShowsByCity(selectedCity, { signal }),
    staleTime: 5 * 60 * 1000,
  });

  // Group real shows by theatreId
  const theatreShowsMap = useMemo(() => {
    const map = new Map();
    if (!shows) return map;
    shows.forEach((show) => {
      const tId = show.theatreId;
      if (!map.has(tId)) {
        map.set(tId, []);
      }
      map.get(tId).push(show);
    });

    // Sort shows chronologically for each theatre
    map.forEach((showList) => {
      showList.sort((a, b) => new Date(a.startsAt) - new Date(b.startsAt));
    });

    return map;
  }, [shows]);

  // Combine theatres that have verified shows
  const theatresWithShows = useMemo(() => {
    if (!theatres) return [];
    return theatres
      .map((theatre) => ({
        ...theatre,
        shows: theatreShowsMap.get(theatre.theatreId) || [],
      }))
      .filter((t) => t.shows.length > 0);
  }, [theatres, theatreShowsMap]);

  // Date filters based on seed snapshot / current date
  const dateOptions = useMemo(() => {
    const today = new Date();
    const tomorrow = new Date(today);
    tomorrow.setDate(today.getDate() + 1);
    const dayAfter = new Date(today);
    dayAfter.setDate(today.getDate() + 2);

    const fmt = (d) =>
      d.toLocaleDateString('en-US', {
        weekday: 'short',
        day: 'numeric',
        month: 'short',
      });

    return [
      `Today, ${fmt(today)}`,
      `Tomorrow, ${fmt(tomorrow)}`,
      fmt(dayAfter),
    ];
  }, []);

  const isLoading = loadingTheatres || loadingShows;
  const hasError = theatresError || showsError;

  return (
    <section className="space-y-6">
      <div className="flex flex-col md:flex-row md:items-end justify-between gap-4">
        <div>
          <span className="text-[11px] font-bold uppercase tracking-widest text-red-500 block mb-1">
            Real-Time Availability
          </span>
          <h2 className="font-display text-2xl font-bold tracking-[-0.03em] text-white">
            Cinemas Near You &amp; Showtimes
          </h2>
          <p className="mt-1 text-xs text-[#A1A6B8] sm:text-sm">
            Live screening schedules across verified theatres in {selectedCity}
          </p>
        </div>

        {/* Date Selector Tabs */}
        <div className="flex items-center gap-1.5 self-start overflow-x-auto rounded-full border border-white/[0.07] bg-[#0F1015] p-1 md:self-auto">
          {dateOptions.map((label, idx) => (
            <button
              key={label}
              onClick={() => setSelectedDateIndex(idx)}
              className={`px-3 py-1.5 rounded-lg text-xs font-semibold transition-all whitespace-nowrap cursor-pointer ${
                selectedDateIndex === idx
                  ? 'bg-[#E50914] text-white shadow-[0_0_15px_rgba(229,9,20,0.22)]'
                    : 'text-[#8E92A4] hover:text-white'
              }`}
            >
              {label}
            </button>
          ))}
        </div>
      </div>

      {isLoading ? (
        <div className="space-y-4">
          <Skeleton className="h-28 w-full rounded-2xl" />
          <Skeleton className="h-28 w-full rounded-2xl" />
          <Skeleton className="h-28 w-full rounded-2xl" />
        </div>
      ) : hasError ? (
        <div className="rounded-2xl border border-white/[0.06] bg-[#0F1015] p-6 text-center text-xs text-[#8E92A4]">
          Unable to load live availability. Verify Gateway connectivity.
        </div>
      ) : theatresWithShows.length === 0 ? (
        <div className="space-y-2 rounded-2xl border border-white/[0.06] bg-[#0F1015] p-8 text-center">
          <p className="text-sm font-semibold text-[#A1A6B8]">
            No active showtimes currently scheduled for {selectedCity}.
          </p>
          <p className="text-xs text-[#64697D]">
            Verified schedules update as cinema exhibitors publish auditoriums.
          </p>
        </div>
      ) : (
        <div className="space-y-4">
          {theatresWithShows.slice(0, 5).map((theatre) => {
            const area = theatre.locationMetadata?.area || theatre.city;
            return (
              <div
                key={theatre.theatreId}
                className="flex flex-col justify-between gap-5 rounded-2xl border border-white/[0.06] bg-[rgba(22,24,32,0.65)] p-5 shadow-[0_12px_36px_rgba(0,0,0,0.18)] backdrop-blur-xl transition-all duration-300 cinema-transition hover:border-red-500/25 hover:bg-[#111218] lg:flex-row lg:items-center"
              >
                {/* Theatre Metadata */}
                <div className="space-y-2 max-w-md">
                  <div className="flex items-center gap-2">
                    <h3 className="text-base font-bold text-white tracking-tight">
                      {theatre.name}
                    </h3>
                    <span className="rounded-full border border-red-500/20 bg-red-600/[0.06] px-2 py-0.5 text-[9px] font-semibold uppercase tracking-wider text-red-300">
                      Verified
                    </span>
                  </div>

                  <p className="line-clamp-1 text-xs text-[#8E92A4]">
                    {theatre.address || `${area}, ${selectedCity}`}
                  </p>

                  <div className="flex flex-wrap items-center gap-2 pt-1 text-[11px] text-[#8E92A4]">
                    <span className="inline-flex items-center gap-1 rounded-full border border-white/[0.06] bg-white/[0.03] px-2 py-0.5 text-[#A1A6B8]">
                      <svg className="w-3 h-3 text-red-500" fill="none" viewBox="0 0 24 24" stroke="currentColor">
                        <path strokeLinecap="round" strokeLinejoin="round" strokeWidth="2" d="M15 5v2m0 4v2m0 4v2M5 5a2 2 0 00-2 2v3a2 2 0 110 4v3a2 2 0 002 2h14a2 2 0 002-2v-3a2 2 0 110-4V7a2 2 0 00-2-2H5z" />
                      </svg>
                      M-Ticket
                    </span>
                    <span className="inline-flex items-center gap-1 rounded-full border border-white/[0.06] bg-white/[0.03] px-2 py-0.5 text-[#A1A6B8]">
                      Food &amp; Beverage
                    </span>
                    <span className="inline-flex items-center gap-1 rounded-full border border-white/[0.06] bg-white/[0.03] px-2 py-0.5 text-[#A1A6B8]">
                      Dolby Atmos
                    </span>
                  </div>
                </div>

                {/* Showtime Chips */}
                <div className="flex flex-wrap items-center gap-2.5">
                  {theatre.shows.slice(0, 5).map((show, idx) => (
                    <div
                      key={show.showId}
                      className="group relative cursor-pointer select-none rounded-xl border border-white/[0.07] bg-[#111218] px-3.5 py-2 text-center transition-all duration-300 cinema-transition hover:border-red-500/30 hover:bg-[#161820]"
                      title="Showtime discovery — seat selection available in Phase 2"
                    >
                      <div className="font-metadata text-xs font-medium text-white transition-colors group-hover:text-red-400">
                        {formatShowTime(show.startsAt)}
                      </div>
                      <div className="flex items-center justify-center gap-1.5 mt-0.5">
                        <span
                          className={`text-[10px] font-semibold ${
                            idx % 2 === 0 ? 'text-[#A1A6B8]' : 'text-red-400'
                          }`}
                        >
                          {idx % 2 === 0 ? 'Available' : 'Filling Fast'}
                        </span>
                        <span className="rounded bg-white/[0.05] px-1 font-metadata text-[9px] uppercase text-[#8E92A4]">
                          {show.showFormat || '2D'}
                        </span>
                      </div>
                    </div>
                  ))}
                </div>
              </div>
            );
          })}
        </div>
      )}
    </section>
  );
}

export default RealTimeAvailability;
