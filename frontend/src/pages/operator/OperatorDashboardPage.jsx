import { useMemo } from 'react';
import { useQueries, useQuery } from '@tanstack/react-query';
import {
  Calendar,
  Layers,
  Percent,
  Tv,
} from 'lucide-react';
import { useAuth } from '../../context/useAuth';
import { getMovies } from '../../features/movies/api/moviesApi';
import { getMoviePosterUrl } from '../../features/movies/lib/moviePosters';
import { getScreensByTheatre, getTheatres } from '../../features/theatres/api/theatresApi';
import { getShows } from '../../features/shows/api/showsApi';
import { fetchSeatInventory } from '../../features/seats/api/seatsApi';
import {
  DashboardFeatureCard,
  DashboardMediaTile,
  DashboardPageHeading,
  DashboardQuickLink,
  DashboardRankedFeed,
  DashboardSectionHeading,
} from '../../components/dashboard/DashboardComponents';

function formatShowTime(startTime) {
  if (!startTime) return 'Time to be announced';
  const date = new Date(startTime);
  if (Number.isNaN(date.getTime())) return 'Time to be announced';
  return date.toLocaleString('en-IN', {
    weekday: 'short',
    day: 'numeric',
    month: 'short',
    hour: '2-digit',
    minute: '2-digit',
    hour12: true,
  });
}

export function OperatorDashboardPage() {
  const { user } = useAuth();

  const { data: theatres = [] } = useQuery({
    queryKey: ['theatres'],
    queryFn: () => getTheatres(),
  });

  const activeTheatre = useMemo(() => {
    if (user?.theatreId) {
      return theatres.find((theatre) => theatre.theatreId === user.theatreId) || theatres[0] || null;
    }
    return theatres[0] || null;
  }, [theatres, user]);

  const effectiveTheatreId = activeTheatre?.theatreId || '';

  const { data: screens = [] } = useQuery({
    queryKey: ['theatreScreens', effectiveTheatreId],
    queryFn: () => getScreensByTheatre(effectiveTheatreId),
    enabled: Boolean(effectiveTheatreId),
  });

  const { data: shows = [] } = useQuery({
    queryKey: ['theatreShows', effectiveTheatreId],
    queryFn: () => getShows({ theatreId: effectiveTheatreId }),
    enabled: Boolean(effectiveTheatreId),
  });

  const { data: movies = [] } = useQuery({
    queryKey: ['operatorMovies'],
    queryFn: () => getMovies({ status: null }),
  });

  const topShows = shows.slice(0, 3);
  const inventoryQueries = useQueries({
    queries: topShows.map((show) => ({
      queryKey: ['showInventory', show.showId],
      queryFn: () => fetchSeatInventory(show.showId),
      enabled: Boolean(show.showId),
      staleTime: 15000,
    })),
  });

  const getOccupancyLabel = (index) => {
    const inventoryQuery = inventoryQueries[index];
    if (inventoryQuery?.isPending) return 'Loading occupancy';
    if (inventoryQuery?.isError) return 'Occupancy unavailable';
    const inventory = inventoryQuery?.data;
    if (!Array.isArray(inventory) || inventory.length === 0) return 'No seat inventory';
    const occupied = inventory.filter((seat) => seat.status === 'HELD' || seat.status === 'BOOKED').length;
    return `${Math.round((occupied / inventory.length) * 100)}% occupancy`;
  };

  const showItems = shows.slice(0, 7).map((show, index) => {
    const movie = movies.find((item) => item.movieId === show.movieId);
    const screen = screens.find((item) => item.screenId === show.screenId);
    const title = movie?.title || 'Scheduled movie feature';
    const subtitle = [screen?.screenName, formatShowTime(show.startTime)].filter(Boolean).join(' · ');
    const occupancy = index < 3 ? getOccupancyLabel(index) : null;

    return {
      id: show.showId,
      to: '/operator/shows',
      title,
      subtitle,
      poster: getMoviePosterUrl(movie),
      icon: Tv,
      metric: [occupancy, show.format, show.language].filter(Boolean).join(' · ') || 'Scheduled',
    };
  });

  const screenItems = screens.slice(0, 6).map((screen) => ({
    id: screen.screenId,
    to: '/operator/screens',
    title: screen.screenName || 'Cinema screen',
    subtitle: `${screen.totalCapacity || '—'} seats · ${activeTheatre?.name || 'Assigned theatre'}`,
    icon: Tv,
    metric: 'Screen configured',
  }));

  const featureCards = shows.slice(0, 3).map((show) => {
    const movie = movies.find((item) => item.movieId === show.movieId);
    const screen = screens.find((item) => item.screenId === show.screenId);

    return {
      to: '/operator/shows',
      poster: getMoviePosterUrl(movie),
      icon: Tv,
      eyebrow: 'Running show',
      title: movie?.title || 'Scheduled movie feature',
      description: [screen?.screenName || 'Screen assignment', formatShowTime(show.startTime)].join(' · '),
      metric: `${getOccupancyLabel(shows.indexOf(show))} · ${[show.format, show.language].filter(Boolean).join(' · ') || 'Scheduled'}`,
      action: 'Manage Shows',
    };
  });

  while (featureCards.length < 3 && featureCards.length < screens.length) {
    const screen = screens[featureCards.length];
    featureCards.push({
      to: '/operator/screens',
      icon: Tv,
      eyebrow: 'Cinema screen',
      title: screen.screenName || 'Configured screen',
      description: `${screen.totalCapacity || '—'} seats · ${activeTheatre?.name || 'Assigned theatre'}`,
      metric: 'Screen ready',
      action: 'Manage Screens',
    });
  }

  if (featureCards.length === 0) {
    featureCards.push(
      {
        to: '/operator/shows',
        icon: Calendar,
        eyebrow: 'Show scheduling',
        title: 'Program your next show',
        description: 'Schedule a movie and assign it to one of your configured screens.',
        metric: `${screens.length} screens`,
        action: 'Schedule Show',
      },
      {
        to: '/operator/screens',
        icon: Tv,
        eyebrow: 'Cinema screens',
        title: 'Manage auditorium screens',
        description: 'Review the screens and seating capacity configured for your venue.',
        metric: `${screens.length} screens`,
        action: 'Manage Screens',
      },
      {
        to: '/operator/seat-layout',
        icon: Layers,
        eyebrow: 'Seat blueprint',
        title: 'Maintain seat layouts',
        description: 'Keep seat configuration ready for each auditorium.',
        metric: 'Seat configuration',
        action: 'Open Layout',
      },
    );
  }

  if (featureCards.length < 3) {
    const quickCards = [
      {
        to: '/operator/shows',
        icon: Calendar,
        eyebrow: 'Show scheduling',
        title: 'Program your next show',
        description: 'Schedule a movie and assign it to one of your configured screens.',
        metric: `${screens.length} screens`,
        action: 'Schedule Show',
      },
      {
        to: '/operator/screens',
        icon: Tv,
        eyebrow: 'Cinema screens',
        title: 'Manage auditorium screens',
        description: 'Review the screens and seating capacity configured for your venue.',
        metric: `${screens.length} screens`,
        action: 'Manage Screens',
      },
      {
        to: '/operator/seat-layout',
        icon: Layers,
        eyebrow: 'Seat blueprint',
        title: 'Maintain seat layouts',
        description: 'Keep seat configuration ready for each auditorium.',
        metric: 'Seat configuration',
        action: 'Open Layout',
      },
    ];
    featureCards.push(...quickCards.slice(0, 3 - featureCards.length));
  }

  const rankedItems = showItems.length > 0
    ? showItems.map(({ id, title, subtitle, to }) => ({ id, title, subtitle, to }))
    : screenItems.map(({ id, title, subtitle, to }) => ({ id, title, subtitle, to }));

  return (
    <div className="mx-auto max-w-[1500px] space-y-8">
      <DashboardPageHeading
        eyebrow="Cinema operations"
        title="Your Cinema, In Focus"
        description={`${activeTheatre?.name || 'Assigned multiplex'}${activeTheatre?.city ? ` · ${activeTheatre.city}` : ''} — shows, screens, and day-to-day operations in one place.`}
      />

      <section>
        <DashboardSectionHeading
          title="Running Shows"
          description="Current programming and cinema screen status"
          aside={
            <div className="flex items-center gap-1.5" aria-hidden="true">
              <span className="h-1.5 w-5 rounded-full bg-[#E50914]" />
              <span className="h-1.5 w-1.5 rounded-full bg-white/15" />
              <span className="h-1.5 w-1.5 rounded-full bg-white/15" />
            </div>
          }
        />
        <div className="grid grid-cols-1 gap-4 lg:grid-cols-3">
          {featureCards.map((card, index) => (
            <DashboardFeatureCard key={`${card.eyebrow}-${index}`} {...card} />
          ))}
        </div>
      </section>

      <section className="grid grid-cols-1 gap-5 lg:grid-cols-12">
        <div className="lg:col-span-8">
          <DashboardSectionHeading
            title="Running Movies & Screens"
            description={`${shows.length} scheduled shows · ${screens.length} configured screens`}
          />
          {showItems.length > 0 ? (
            <div className="grid grid-cols-1 gap-3 md:grid-cols-2 xl:grid-cols-3">
              {showItems.slice(0, 6).map((item) => (
                <DashboardMediaTile key={item.id} {...item} />
              ))}
            </div>
          ) : screenItems.length > 0 ? (
            <div className="grid grid-cols-1 gap-3 md:grid-cols-2 xl:grid-cols-3">
              {screenItems.map((item) => (
                <DashboardMediaTile key={item.id} {...item} />
              ))}
            </div>
          ) : (
            <div className="rounded-xl border border-white/[0.06] bg-[#16161C] p-6 text-sm text-[#8E92A4]">
              No screens or scheduled shows are available for this theatre yet.
            </div>
          )}
        </div>

        <div className="lg:col-span-4">
          <DashboardRankedFeed
            title="Scheduled Shows"
            description="Scheduled screenings at your theatre"
            items={rankedItems}
          />
        </div>
      </section>

      <section>
        <DashboardSectionHeading
          title="Quick Operations"
          description="Your most-used cinema controls"
        />
        <div className="grid grid-cols-1 gap-3 md:grid-cols-3">
          <DashboardQuickLink
            to="/operator/shows"
            icon={Calendar}
            title="Show Scheduling"
            description="Program and manage screenings"
          />
          <DashboardQuickLink
            to="/operator/seat-layout"
            icon={Layers}
            title="Seat Layout"
            description="Configure auditorium seating"
          />
          <DashboardQuickLink
            to="/operator/occupancy"
            icon={Percent}
            title="Live Occupancy"
            description="Monitor seat inventory"
          />
        </div>
      </section>
    </div>
  );
}

export default OperatorDashboardPage;
