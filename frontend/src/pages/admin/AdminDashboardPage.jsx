import { useQuery } from '@tanstack/react-query';
import {
  Building2,
  Film,
  Server,
  ShieldCheck,
} from 'lucide-react';
import { getMovies } from '../../features/movies/api/moviesApi';
import { getMoviePosterUrl } from '../../features/movies/lib/moviePosters';
import { getTheatres } from '../../features/theatres/api/theatresApi';
import {
  DashboardFeatureCard,
  DashboardMediaTile,
  DashboardPageHeading,
  DashboardQuickLink,
  DashboardRankedFeed,
  DashboardSectionHeading,
} from '../../components/dashboard/DashboardComponents';

export function AdminDashboardPage() {
  const { data: movies = [], isLoading: isMoviesLoading } = useQuery({
    queryKey: ['adminMovies'],
    queryFn: () => getMovies({ status: null }),
  });

  const { data: theatres = [], isLoading: isTheatresLoading } = useQuery({
    queryKey: ['theatres'],
    queryFn: () => getTheatres(),
  });

  const spotlightMovie = movies[0];
  const featureCards = [
    {
      to: '/admin/movies',
      poster: getMoviePosterUrl(spotlightMovie),
      icon: Film,
      eyebrow: 'Catalog & Metadata',
      title: spotlightMovie?.title || 'Active Catalog',
      description: `${spotlightMovie?.language || 'Manage releases, languages, and artwork'} · ${movies.length} titles`,
      metric: `${isMoviesLoading ? '…' : movies.length} titles`,
    },
    {
      to: '/admin/theatres',
      icon: Building2,
      eyebrow: 'Multiplex Network',
      title: theatres[0]?.name || 'Theatre Partners',
      description: theatres[0]?.city || 'Partner venues and cinema operations',
      metric: `${isTheatresLoading ? '…' : theatres.length} venues`,
    },
    {
      to: '/admin/services',
      icon: Server,
      eyebrow: 'Service Topology',
      title: 'Platform Services',
      description: 'Gateway, discovery, booking, and catalogue infrastructure',
      metric: '8 / 8 online',
    },
  ];

  const catalogItems = movies.slice(0, 6).map((movie) => ({
    id: movie.movieId,
    title: movie.title,
    subtitle: [
      Array.isArray(movie.genres) ? movie.genres[0] : movie.genres?.split(',')[0],
      movie.language,
    ].filter(Boolean).join(' · ') || 'Active release',
    metric: movie.releaseDate?.slice(0, 4) || 'In catalog',
    poster: getMoviePosterUrl(movie),
    icon: Film,
    to: '/admin/movies',
  }));

  const pulseItems = [
    ...theatres.map((theatre) => ({
      id: `theatre-${theatre.theatreId}`,
      title: theatre.name || 'Partner theatre',
      subtitle: [theatre.city, theatre.address].filter(Boolean).join(' · ') || 'Theatre network',
      to: '/admin/theatres',
    })),
    ...movies.map((movie) => ({
      id: `movie-${movie.movieId}`,
      title: movie.title || 'Catalog release',
      subtitle: [
        movie.language,
        Array.isArray(movie.genres) ? movie.genres[0] : movie.genres?.split(',')[0],
      ].filter(Boolean).join(' · ') || 'Active catalog',
      to: '/admin/movies',
    })),
  ].slice(0, 7);

  return (
    <div className="mx-auto max-w-[1500px] space-y-8">
      <DashboardPageHeading
        eyebrow="Root administration"
        title="Platform Overview"
        description="A clear view of BookNGo’s catalogue, cinema network, and service infrastructure."
      />

      <section>
        <DashboardSectionHeading
          title="Platform spotlight"
          description="Key areas across the BookNGo ecosystem"
          aside={
            <div className="flex items-center gap-1.5" aria-hidden="true">
              <span className="h-1.5 w-5 rounded-full bg-[#E50914]" />
              <span className="h-1.5 w-1.5 rounded-full bg-white/15" />
              <span className="h-1.5 w-1.5 rounded-full bg-white/15" />
            </div>
          }
        />
        <div className="grid grid-cols-1 gap-4 lg:grid-cols-3">
          {featureCards.map((card) => (
            <DashboardFeatureCard key={card.eyebrow} {...card} />
          ))}
        </div>
      </section>

      <section className="grid grid-cols-1 gap-5 lg:grid-cols-12">
        <div className="lg:col-span-8">
          <DashboardSectionHeading
            title="Active Catalog"
            description={`${isMoviesLoading ? 'Loading releases' : `${movies.length} titles`} · latest platform catalogue`}
          />
          {catalogItems.length > 0 ? (
            <div className="grid grid-cols-1 gap-3 md:grid-cols-2 xl:grid-cols-3">
              {catalogItems.map((item) => (
                <DashboardMediaTile key={item.id} {...item} />
              ))}
            </div>
          ) : (
            <div className="rounded-xl border border-white/[0.06] bg-[#16161C] p-6 text-sm text-[#8E92A4]">
              {isMoviesLoading ? 'Loading the active catalog…' : 'No catalog titles are available yet.'}
            </div>
          )}
        </div>

        <div className="lg:col-span-4">
          <DashboardRankedFeed
            title="Network & Catalog Pulse"
            description="Partner venues and recent catalog entries"
            items={pulseItems}
          />
        </div>
      </section>

      <section>
        <DashboardSectionHeading
          title="Quick Operations"
          description="Jump directly into platform administration"
        />
        <div className="grid grid-cols-1 gap-3 md:grid-cols-3">
          <DashboardQuickLink
            to="/admin/movies"
            icon={Film}
            title="Movies Catalog"
            description="Releases, metadata, and artwork"
          />
          <DashboardQuickLink
            to="/admin/theatres"
            icon={Building2}
            title="Theatres Network"
            description="Partner venues and screens"
          />
          <DashboardQuickLink
            to="/admin/services"
            icon={ShieldCheck}
            title="Platform Topology"
            description="Service health and infrastructure"
          />
        </div>
      </section>
    </div>
  );
}

export default AdminDashboardPage;
