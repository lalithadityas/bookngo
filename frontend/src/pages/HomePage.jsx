import { useState, useMemo, useEffect } from 'react';
import { Link, useOutletContext } from 'react-router';
import { useMovies } from '../features/movies/hooks/useMovies';
import { MovieGrid } from '../features/movies/components/MovieGrid';
import { RealTimeAvailability } from '../features/shows/components/RealTimeAvailability';
import { getMoviePosterUrl, getMovieCoverUrl } from '../features/movies/lib/moviePosters';
import { Skeleton } from '../components/ui/Skeleton';
import {
  Ticket,
  Film,
  Clock,
  Swords,
  BookOpen,
  Smile,
  Heart,
  Rocket,
  Ghost,
  Eye,
  Compass,
  Trophy,
  Sparkles,
} from 'lucide-react';

function formatDuration(minutes) {
  if (!minutes || minutes <= 0) return '';
  const hrs = Math.floor(minutes / 60);
  const mins = minutes % 60;
  if (hrs > 0 && mins > 0) return `${hrs}h ${mins}m`;
  if (hrs > 0) return `${hrs}h`;
  return `${mins}m`;
}

function getMovieGenres(movie) {
  if (Array.isArray(movie?.genres)) return movie.genres.filter(Boolean);
  if (typeof movie?.genres === 'string') {
    return movie.genres.split(',').map((genre) => genre.trim()).filter(Boolean);
  }
  return [];
}

function isGenreMatch(genres, selectedGenre) {
  const normalize = (genre) => genre.toLowerCase().replace(/[\s-]/g, '');
  const selected = normalize(selectedGenre);
  return genres.some((genre) => {
    const normalized = normalize(genre);
    return selected === 'scifi'
      ? normalized === 'scifi' || normalized === 'sciencefiction'
      : normalized === selected;
  });
}

const COMING_SOON_FILTER = { status: 'COMING_SOON' };
const SUPPORTED_LANGUAGES = ['Telugu', 'Hindi', 'Kannada', 'Malayalam', 'Tamil', 'English'];
const MOVIE_CATEGORIES = [
  { name: 'Action', Icon: Swords },
  { name: 'Drama', Icon: BookOpen },
  { name: 'Comedy', Icon: Smile },
  { name: 'Romance', Icon: Heart },
  { name: 'Sci-Fi', Icon: Rocket },
  { name: 'Horror', Icon: Ghost },
  { name: 'Thriller', Icon: Eye },
  { name: 'Adventure', Icon: Compass },
  { name: 'Sports', Icon: Trophy },
  { name: 'Animation', Icon: Sparkles },
];

function HomeMoviePoster({ movie }) {
  const [imageError, setImageError] = useState(false);
  const posterUrl = getMoviePosterUrl(movie);
  const primaryGenre = getMovieGenres(movie)[0] || 'Cinema';
  const releaseYear = movie.releaseYear || movie.releaseDate?.slice(0, 4) || 'TBA';

  return (
    <Link
      to={`/movies/${movie.movieId}`}
      className="group relative block aspect-[2/3] w-[144px] shrink-0 overflow-hidden rounded-xl bg-[#0F1015] transition-transform duration-300 cinema-transition hover:scale-[1.03] hover:shadow-[0_16px_36px_rgba(229,9,20,0.16)] focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-red-500 sm:w-[156px] lg:w-[165px] xl:w-[174px]"
      title={movie.title}
    >
      {posterUrl && !imageError ? (
        <img
          src={posterUrl}
          alt={movie.title}
          onError={() => setImageError(true)}
          loading="lazy"
          className="h-full w-full object-cover transition-transform duration-500 cinema-transition group-hover:scale-[1.04]"
        />
      ) : (
        <div className="flex h-full w-full items-center justify-center bg-gradient-to-br from-[#060608] via-[#0F1015] to-red-950/30">
          <Film className="h-10 w-10 text-red-500/60" aria-hidden="true" />
        </div>
      )}
      <div
        className="absolute inset-0"
        style={{
          background:
            'linear-gradient(to top, rgba(0,0,0,0.92) 0%, rgba(0,0,0,0.4) 45%, transparent 100%)',
        }}
      />
      <div className="absolute inset-x-2 bottom-0 space-y-1 px-1 pb-3 text-center">
        <h3 className="line-clamp-2 text-sm font-bold leading-snug text-white">
          {movie.title}
        </h3>
        <p className="line-clamp-1 font-metadata text-[9px] text-[#A1A6B8]">
          {primaryGenre} <span aria-hidden="true">•</span> {releaseYear}
        </p>
      </div>
    </Link>
  );
}

export function HomePage() {
  const { selectedCity = 'Vijayawada' } = useOutletContext() || {};
  const activeMoviesFilter = useMemo(() => ({
    status: 'ACTIVE',
    city: selectedCity,
  }), [selectedCity]);

  const { data: movies = [], isLoading, error, refetch } = useMovies(activeMoviesFilter);
  const { data: allMovies = [], isLoading: isLoadingAll } = useMovies({ status: 'ACTIVE' });
  const { data: comingSoonMovies = [], isLoading: loadingComingSoon } = useMovies(COMING_SOON_FILTER);

  const [selectedLanguage, setSelectedLanguage] = useState('ALL');
  const [selectedGenre, setSelectedGenre] = useState('ALL');

  // Hero Rotation State
  const [heroIndex, setHeroIndex] = useState(0);
  const [isPaused, setIsPaused] = useState(false);
  const [heroPosterErrorId, setHeroPosterErrorId] = useState(null);
  const [heroCoverErrorId, setHeroCoverErrorId] = useState(null);

  // Rotating movie list: Select top active movies (up to 5) for hero rotation
  const rotatingMovies = useMemo(() => {
    if (!movies || movies.length === 0) return [];
    return movies.slice(0, Math.min(5, movies.length));
  }, [movies]);

  // Current featured movie
  const currentHeroMovie = useMemo(() => {
    if (rotatingMovies.length === 0) return null;
    return rotatingMovies[heroIndex % rotatingMovies.length];
  }, [rotatingMovies, heroIndex]);

  // Automatic Hero Rotation Timer (Every 7 seconds)
  useEffect(() => {
    if (rotatingMovies.length <= 1 || isPaused) return;

    const timer = setInterval(() => {
      setHeroIndex((prev) => (prev + 1) % rotatingMovies.length);
    }, 7000);

    return () => clearInterval(timer);
  }, [rotatingMovies.length, isPaused]);

  const availableGenres = useMemo(() => {
    if (!movies) return [];
    const set = new Set(movies.flatMap(getMovieGenres));
    return Array.from(set);
  }, [movies]);

  // Filter movies for "Now Showing" section
  const filteredMovies = useMemo(() => {
    if (!movies) return [];
    return movies.filter((movie) => {
      const matchLang =
        selectedLanguage === 'ALL' ||
        (movie.language && movie.language.toLowerCase() === selectedLanguage.toLowerCase());
      const matchGenre =
        selectedGenre === 'ALL' || isGenreMatch(getMovieGenres(movie), selectedGenre);
      return matchLang && matchGenre;
    });
  }, [movies, selectedLanguage, selectedGenre]);

  const heroPosterUrl = currentHeroMovie ? getMoviePosterUrl(currentHeroMovie) : null;
  const heroCoverUrl = currentHeroMovie ? getMovieCoverUrl(currentHeroMovie) : null;

  const showHeroPosterFallback =
    (currentHeroMovie && heroPosterErrorId === currentHeroMovie.movieId) || !heroPosterUrl;

  const showHeroCover =
    heroCoverUrl && (!currentHeroMovie || heroCoverErrorId !== currentHeroMovie.movieId);

  return (
    <div className="w-full space-y-0 bg-[#060608] pb-20">
      {/* ============================================================ */}
      {/* 1. FULL-WIDTH CINEMATIC HERO SECTION                         */}
      {/* ============================================================ */}
      {isLoading ? (
        <div className="flex min-h-[540px] w-full animate-pulse items-center justify-center bg-[#060608]">
          <div className="text-xs font-semibold uppercase tracking-[0.18em] text-[#64697D]">Loading featured movies...</div>
        </div>
      ) : currentHeroMovie ? (
        <section
          onMouseEnter={() => setIsPaused(true)}
          onMouseLeave={() => setIsPaused(false)}
          className="relative isolate flex min-h-[540px] w-full items-center overflow-hidden bg-[#060608] py-10 lg:min-h-[590px] lg:py-12"
        >
          {/* Cover Image Background (Full-bleed across viewport) */}
          <div className="absolute inset-0 z-0 overflow-hidden pointer-events-none select-none">
            {showHeroCover && (
              <img
                key={`cover-${currentHeroMovie.movieId}`}
                src={heroCoverUrl}
                alt=""
                onError={() => setHeroCoverErrorId(currentHeroMovie.movieId)}
                className="h-full w-full scale-[1.04] animate-[hero-fade_800ms_ease-out] object-cover object-[70%_center] opacity-45 transition-opacity duration-700 sm:opacity-60"
              />
            )}
            <div
              className="absolute inset-0"
              style={{
                background:
                  'linear-gradient(90deg, #060608 0%, rgba(6,6,8,0.88) 42%, rgba(6,6,8,0.25) 100%), linear-gradient(to top, #060608 0%, transparent 35%), linear-gradient(to bottom, #060608 0%, transparent 18%), linear-gradient(270deg, rgba(6,6,8,0.7) 0%, transparent 18%)',
              }}
            />
          </div>

          {/* Inner Content Container */}
          <div className="relative z-10 mx-auto h-full w-full max-w-[1440px] px-4 sm:px-6 lg:px-10">
            <div className="flex h-full flex-col items-center gap-8 md:flex-row lg:gap-12">
              {/* Left Column: Portrait Movie Poster */}
              <div className="group aspect-[2/3] w-[176px] shrink-0 overflow-hidden rounded-2xl border border-white/10 bg-[#0F1015] shadow-[0_24px_60px_rgba(0,0,0,0.85)] transition-transform duration-500 cinema-transition hover:-translate-y-1 sm:w-[210px] lg:w-[230px]">
                {!showHeroPosterFallback ? (
                  <img
                    key={`poster-${currentHeroMovie.movieId}`}
                    src={heroPosterUrl}
                    alt={currentHeroMovie.title}
                    onError={() => setHeroPosterErrorId(currentHeroMovie.movieId)}
                    className="h-full w-full object-cover object-center transition-transform duration-700 cinema-transition group-hover:scale-[1.04]"
                  />
                ) : (
                  <div className="flex h-full w-full select-none flex-col justify-between bg-gradient-to-br from-[#060608] via-[#0F1015] to-red-950/30 p-6 text-center">
                    <span className="self-start rounded-full border border-red-500/30 bg-red-950/50 px-2.5 py-1 text-[9px] font-bold uppercase tracking-[0.16em] text-red-300">
                      Featured
                    </span>
                    <div className="my-auto space-y-3">
                      <div className="mx-auto flex h-14 w-14 items-center justify-center rounded-2xl border border-red-500/25 bg-red-600/10 text-red-400 shadow-[0_0_30px_rgba(229,9,20,0.15)]">
                        <Film className="w-7 h-7" />
                      </div>
                      <h4 className="line-clamp-2 text-base font-bold leading-snug text-white">
                        {currentHeroMovie.title}
                      </h4>
                    </div>
                    <span className="font-metadata text-[10px] text-[#A1A6B8]">
                      {currentHeroMovie.language}
                    </span>
                  </div>
                )}
              </div>

              {/* Right Column: Movie Details */}
              <div className="max-w-[720px] flex-1 space-y-4 text-center md:text-left">
                {/* Location Availability Badge */}
                <div className="inline-flex items-center gap-2 rounded-full border border-red-500/25 bg-red-600/[0.08] px-3 py-1.5 text-[10px] font-semibold tracking-[0.14em] text-red-300 shadow-[0_0_24px_rgba(229,9,20,0.08)]">
                  <span className="relative flex h-2 w-2">
                    <span className="absolute inline-flex h-full w-full animate-ping rounded-full bg-red-500/70" />
                    <span className="relative inline-flex h-2 w-2 rounded-full bg-[#E50914]" />
                  </span>
                  <span>NOW SHOWING IN {selectedCity.toUpperCase()}</span>
                </div>

                {/* Movie Title */}
                <h1 className="font-display text-[2.4rem] font-extrabold leading-[1.08] tracking-[-0.03em] text-white sm:text-5xl lg:text-6xl">
                  {currentHeroMovie.title}
                </h1>

                {/* Badges / Formats */}
                <div className="flex flex-wrap items-center justify-center md:justify-start gap-2 pt-0.5">
                  <span className="rounded-full border border-white/[0.1] bg-white/[0.04] px-2.5 py-1 font-metadata text-[10px] font-medium text-[#A1A6B8]">
                    2D
                  </span>
                  <span className="rounded-full border border-white/[0.1] bg-white/[0.04] px-2.5 py-1 font-metadata text-[10px] font-medium text-[#A1A6B8]">
                    3D
                  </span>
                  <span className="rounded-full border border-red-500/25 bg-red-600/[0.08] px-2.5 py-1 font-metadata text-[10px] font-semibold tracking-wider text-red-300">
                    IMAX
                  </span>
                  {currentHeroMovie.language && (
                    <span className="rounded-full border border-red-500/20 bg-red-600/[0.06] px-2.5 py-1 font-metadata text-[10px] font-medium text-red-200">
                      {currentHeroMovie.language}
                    </span>
                  )}
                </div>

                {/* Duration & Genres */}
                <div className="flex flex-wrap items-center justify-center gap-2.5 text-xs font-medium text-[#A1A6B8] md:justify-start sm:text-sm">
                  {currentHeroMovie.durationMinutes > 0 && (
                    <span className="font-metadata flex items-center gap-1.5 text-[10px] text-[#A1A6B8]">
                      <Clock className="h-3.5 w-3.5 text-[#64697D]" />
                      {formatDuration(currentHeroMovie.durationMinutes)}
                    </span>
                  )}
                  {getMovieGenres(currentHeroMovie).length > 0 && (
                    <>
                      <span className="text-[#64697D]">•</span>
                      <span>{getMovieGenres(currentHeroMovie).join(', ')}</span>
                    </>
                  )}
                  {currentHeroMovie.releaseDate && (
                    <>
                      <span className="text-[#64697D]">•</span>
                      <span className="font-metadata text-[10px]">
                        {new Date(currentHeroMovie.releaseDate).toLocaleDateString('en-IN', {
                          day: 'numeric',
                          month: 'short',
                          year: 'numeric',
                        })}
                      </span>
                    </>
                  )}
                </div>

                {/* Synopsis */}
                <p className="mx-auto max-w-xl line-clamp-2 text-xs leading-relaxed text-[#A1A6B8] sm:text-sm md:mx-0">
                  {currentHeroMovie.description ||
                    'Experience unmatched cinematic immersion across premier auditoriums in Vijayawada with instantaneous seat locking.'}
                </p>

                {/* CTAs */}
                <div className="flex flex-wrap items-center justify-center gap-3 pt-2 md:justify-start">
                  <Link to={`/movies/${currentHeroMovie.movieId}`}>
                    <span className="inline-flex items-center gap-2 rounded-xl bg-[#E50914] px-6 py-3 text-sm font-semibold text-white shadow-[0_8px_24px_rgba(229,9,20,0.35)] transition-all duration-300 cinema-transition hover:-translate-y-0.5 hover:bg-[#ff1e29] hover:shadow-[0_10px_30px_rgba(229,9,20,0.42)]">
                      <Ticket className="h-4 w-4" />
                      Book Tickets
                    </span>
                  </Link>

                  <Link to="/movies">
                    <span className="inline-flex items-center rounded-xl border border-white/10 bg-white/[0.06] px-6 py-3 text-sm font-semibold text-white backdrop-blur-md transition-all duration-300 cinema-transition hover:-translate-y-0.5 hover:bg-white/[0.12]">
                      Browse All Movies
                    </span>
                  </Link>
                </div>

                {/* Slide Rotation Indicators */}
                {rotatingMovies.length > 1 && (
                  <div className="flex items-center justify-center gap-2 pt-2 md:justify-start">
                    {rotatingMovies.map((movie, idx) => {
                      const isActive = idx === heroIndex % rotatingMovies.length;

                      return (
                        <button
                          key={movie.movieId}
                          onClick={() => setHeroIndex(idx)}
                          className="h-2 w-10 cursor-pointer"
                          aria-label={`Slide ${idx + 1}`}
                          aria-current={isActive ? 'true' : undefined}
                        >
                          <span className="relative block h-1 overflow-hidden rounded-full bg-white/15">
                            <span
                              key={isActive ? `active-${movie.movieId}-${heroIndex}` : `idle-${movie.movieId}`}
                              className={`hero-progress-fill absolute inset-y-0 left-0 rounded-full bg-[#E50914] ${
                                isActive ? '' : 'w-0'
                              }`}
                              style={{
                                animationPlayState: isPaused ? 'paused' : 'running',
                                animationName: isActive ? 'hero-progress' : 'none',
                              }}
                            />
                          </span>
                        </button>
                      );
                    })}
                  </div>
                )}
              </div>
            </div>
          </div>
        </section>
      ) : null}

      {/* Main Content Area (Wide Container) */}
      <div className="mx-auto w-full max-w-[1440px] space-y-14 px-4 sm:px-6 lg:px-10">
        {/* ============================================================ */}
        {/* 2. COMPACT FILTER STRIP (NOT A BOXED SAAS CARD)              */}
        {/* ============================================================ */}
        <section className="rounded-2xl border border-white/[0.07] bg-[rgba(22,24,32,0.65)] p-3 shadow-[0_12px_36px_rgba(0,0,0,0.18)] backdrop-blur-2xl sm:p-3.5">
          <div className="scrollbar-none flex items-center gap-3 overflow-x-auto">
            <div className="flex min-w-max items-center gap-2">
              <span className="mr-1 text-[9px] font-semibold uppercase tracking-[0.14em] text-[#64697D]">
                Language
              </span>
              {['ALL', ...SUPPORTED_LANGUAGES].map((language) => {
                const isActive = selectedLanguage.toLowerCase() === language.toLowerCase();
                return (
                  <button
                    key={language}
                    type="button"
                    aria-pressed={isActive}
                    onClick={() => setSelectedLanguage(language)}
                    className={`rounded-full border px-3.5 py-1.5 text-xs font-medium whitespace-nowrap transition-all duration-300 cinema-transition focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-red-500/60 ${
                      isActive
                        ? 'border-red-500 bg-[#E50914] text-white shadow-[0_0_15px_rgba(229,9,20,0.35)]'
                        : 'border-white/[0.06] bg-white/[0.03] text-[#A1A6B8] hover:bg-white/[0.08] hover:text-white'
                    }`}
                  >
                    {language === 'ALL' ? 'All' : language}
                  </button>
                );
              })}
            </div>

            <span className="h-5 w-px shrink-0 bg-white/10" aria-hidden="true" />

            <div className="flex min-w-max items-center gap-2">
              <span className="mr-1 text-[9px] font-semibold uppercase tracking-[0.14em] text-[#64697D]">
                Genre
              </span>
              {['ALL', ...availableGenres.slice(0, 8)].map((genre) => {
                const isActive = selectedGenre.toLowerCase() === genre.toLowerCase();
                return (
                  <button
                    key={genre}
                    type="button"
                    aria-pressed={isActive}
                    onClick={() => setSelectedGenre(genre)}
                    className={`rounded-full border px-3.5 py-1.5 text-xs font-medium whitespace-nowrap transition-all duration-300 cinema-transition focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-red-500/60 ${
                      isActive
                        ? 'border-red-500 bg-[#E50914] text-white shadow-[0_0_15px_rgba(229,9,20,0.35)]'
                        : 'border-white/[0.06] bg-white/[0.03] text-[#A1A6B8] hover:bg-white/[0.08] hover:text-white'
                    }`}
                  >
                    {genre === 'ALL' ? 'All' : genre}
                  </button>
                );
              })}
            </div>
          </div>
        </section>

        {/* ============================================================ */}
        {/* 3. NOW SHOWING SECTION (IN THEATRES NOW)                     */}
        {/* ============================================================ */}
        <section className="space-y-4">
          <div className="flex items-center justify-between gap-4">
            <div className="flex min-w-0 items-center gap-2 sm:gap-3">
              <h2 className="truncate font-display text-lg font-bold tracking-[-0.03em] text-white sm:text-2xl">
                Now Showing in {selectedCity}
              </h2>
              {!isLoading && (
                <span className="font-metadata shrink-0 rounded-full border border-white/[0.08] bg-white/[0.04] px-2 py-1 text-[9px] font-medium text-[#A1A6B8]">
                  {filteredMovies.length} Movies
                </span>
              )}
            </div>

            <Link
              to="/movies"
              className="group flex shrink-0 items-center gap-1.5 whitespace-nowrap text-xs font-semibold text-[#A1A6B8] transition-colors cinema-transition hover:text-red-400 sm:text-sm"
            >
              <span>Explore All Movies</span>
              <span className="transition-transform group-hover:translate-x-1">→</span>
            </Link>
          </div>

          {isLoading ? (
            <div className="flex gap-4 overflow-hidden" aria-label="Loading movies">
              {Array.from({ length: 6 }).map((_, index) => (
                <Skeleton
                  key={index}
                  className="aspect-[2/3] w-[144px] shrink-0 rounded-xl sm:w-[156px] lg:w-[165px] xl:w-[174px]"
                />
              ))}
            </div>
          ) : error || filteredMovies.length === 0 ? (
            <MovieGrid
              movies={[]}
              error={error}
              onRetry={refetch}
              emptyTitle={`No Movies Currently Screening in ${selectedCity}`}
              emptyDescription={`There are currently no scheduled shows in ${selectedCity} for the selected language or genre. Please check back soon or select another language.`}
            />
          ) : (
            <div className="scrollbar-none flex gap-4 overflow-x-auto overflow-y-hidden pb-2">
              {filteredMovies.map((movie) => (
                <HomeMoviePoster key={movie.movieId} movie={movie} />
              ))}
            </div>
          )}

          {/* ============================================================ */}
          {/* TRENDING NOW ROW (ALL CATALOGUE TITLES)                      */}
          {/* ============================================================ */}
          <div className="space-y-3 pt-6 border-t border-white/[0.06]">
            <div className="flex items-center justify-between gap-4">
              <div className="flex min-w-0 items-center gap-2 sm:gap-3">
                <h3 className="truncate font-display text-base font-bold tracking-[-0.02em] text-white sm:text-xl flex items-center gap-2">
                  <Sparkles className="w-4 h-4 text-amber-400" />
                  <span>Trending Now</span>
                </h3>
                <span className="font-metadata shrink-0 rounded-full border border-amber-500/25 bg-amber-500/10 px-2 py-0.5 text-[9px] font-semibold text-amber-300">
                  Top Releases
                </span>
              </div>

              <Link
                to="/movies"
                className="group flex shrink-0 items-center gap-1.5 whitespace-nowrap text-xs font-semibold text-[#A1A6B8] transition-colors cinema-transition hover:text-red-400 sm:text-sm"
              >
                <span>View All Movies</span>
                <span className="transition-transform group-hover:translate-x-1">→</span>
              </Link>
            </div>

            {isLoadingAll ? (
              <div className="flex gap-4 overflow-hidden" aria-label="Loading trending movies">
                {Array.from({ length: 6 }).map((_, index) => (
                  <Skeleton
                    key={index}
                    className="aspect-[2/3] w-[144px] shrink-0 rounded-xl sm:w-[156px] lg:w-[165px] xl:w-[174px]"
                  />
                ))}
              </div>
            ) : allMovies.length === 0 ? (
              <p className="text-xs text-zinc-500 py-4">No trending movies currently available.</p>
            ) : (
              <div className="scrollbar-none flex gap-4 overflow-x-auto overflow-y-hidden pb-2">
                {allMovies.map((movie) => (
                  <HomeMoviePoster key={`trending-${movie.movieId}`} movie={movie} />
                ))}
              </div>
            )}
          </div>

          <div className="space-y-3 pt-1">
            <div className="flex items-center justify-between gap-4">
              <h3 className="font-display text-base font-bold tracking-[-0.02em] text-white sm:text-lg">
                Explore by Category
              </h3>
              <Link
                to="/movies"
                className="group flex shrink-0 items-center gap-1 whitespace-nowrap text-xs font-semibold text-[#A1A6B8] transition-colors cinema-transition hover:text-red-400 sm:text-sm"
              >
                <span>View All</span>
                <span className="transition-transform group-hover:translate-x-1">→</span>
              </Link>
            </div>

            <div className="grid grid-cols-4 gap-3 sm:grid-cols-6 lg:grid-cols-10">
              {MOVIE_CATEGORIES.map(({ name, Icon }) => {
                const isActive = selectedGenre.toLowerCase() === name.toLowerCase();

                return (
                  <button
                    key={name}
                    type="button"
                    aria-pressed={isActive}
                    onClick={() => setSelectedGenre(isActive ? 'ALL' : name)}
                    className={`flex h-[95px] flex-col items-center justify-center rounded-xl border bg-[#0F1015] px-2 transition-all duration-300 cinema-transition hover:bg-[#171922] ${
                      isActive
                        ? 'border-red-500/70 bg-red-600/[0.08] text-white shadow-[0_0_20px_rgba(229,9,20,0.12)]'
                        : 'border-white/[0.06] text-[#A1A6B8] hover:border-red-500/40'
                    }`}
                  >
                    <Icon className="h-5 w-5" aria-hidden="true" />
                    <span className="mt-2 text-center text-xs">{name}</span>
                  </button>
                );
              })}
            </div>
          </div>
        </section>

        {/* ============================================================ */}
        {/* 4. ULTIMATE IMMERSION / EXPERIENCE SECTION                   */}
        {/* ============================================================ */}
        <section className="space-y-8 pt-2">
          <div className="text-center max-w-xl mx-auto space-y-2">
            <span className="text-xs font-bold uppercase tracking-widest text-red-500">
              Ultimate Immersion
            </span>
            <h3 className="font-display text-2xl font-bold tracking-[-0.03em] text-white sm:text-3xl">
              Experience Cinema Like Never Before
            </h3>
            <p className="text-xs text-[#A1A6B8] sm:text-sm">
              Choose from state-of-the-art booking protections designed for absolute realism and contention-free reservation.
            </p>
          </div>

          <div className="grid grid-cols-1 gap-4 md:grid-cols-3">
            <div className="group space-y-4 rounded-2xl border border-white/[0.06] bg-[#0F1015] p-6 transition-all duration-300 cinema-transition hover:border-red-500/35 hover:shadow-[0_12px_36px_rgba(229,9,20,0.08)] sm:p-7">
              <div className="flex h-10 w-10 items-center justify-center rounded-xl border border-red-500/20 bg-red-600/[0.08] text-red-400">
                <svg className="w-5 h-5" fill="none" viewBox="0 0 24 24" stroke="currentColor">
                  <path strokeLinecap="round" strokeLinejoin="round" strokeWidth="2" d="M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z" />
                </svg>
              </div>
              <h4 className="text-sm font-bold uppercase tracking-wide text-white">
                5-Minute Seat Hold
              </h4>
              <p className="text-xs leading-relaxed text-[#A1A6B8]">
                Selected seats are held server-side during checkout and automatically released when the hold expires to protect fair queueing.
              </p>
              <div className="text-xs font-semibold text-red-400 group-hover:text-red-300 pt-1 flex items-center gap-1">
                <span>Server-Side Protection</span>
                <span>→</span>
              </div>
            </div>

            <div className="group space-y-4 rounded-2xl border border-white/[0.06] bg-[#0F1015] p-6 transition-all duration-300 cinema-transition hover:border-red-500/35 hover:shadow-[0_12px_36px_rgba(229,9,20,0.08)] sm:p-7">
              <div className="flex h-10 w-10 items-center justify-center rounded-xl border border-red-500/20 bg-red-600/[0.08] text-red-400">
                <svg className="w-5 h-5" fill="none" viewBox="0 0 24 24" stroke="currentColor">
                  <path strokeLinecap="round" strokeLinejoin="round" strokeWidth="2" d="M9 12l2 2 4-4m5.618-4.016A11.955 11.955 0 0112 2.944a11.955 11.955 0 01-8.618 3.04A12.02 12.02 0 003 9c0 5.591 3.824 10.29 9 11.622 5.176-1.332 9-6.03 9-11.622 0-1.042-.133-2.052-.382-3.016z" />
                </svg>
              </div>
              <h4 className="text-sm font-bold uppercase tracking-wide text-white">
                Zero Double Booking
              </h4>
              <p className="text-xs leading-relaxed text-[#A1A6B8]">
                Transactional seat allocation protects show seats during concurrent booking attempts even during high-demand blockbusters.
              </p>
              <div className="flex items-center gap-1 pt-1 text-xs font-semibold text-red-400 group-hover:text-red-300">
                <span>Concurrency Engine</span>
                <span>→</span>
              </div>
            </div>

            <div className="group space-y-4 rounded-2xl border border-white/[0.06] bg-[#0F1015] p-6 transition-all duration-300 cinema-transition hover:border-red-500/35 hover:shadow-[0_12px_36px_rgba(229,9,20,0.08)] sm:p-7">
              <div className="flex h-10 w-10 items-center justify-center rounded-xl border border-red-500/20 bg-red-600/[0.08] text-red-400">
                <svg className="w-5 h-5" fill="none" viewBox="0 0 24 24" stroke="currentColor">
                  <path strokeLinecap="round" strokeLinejoin="round" strokeWidth="2" d="M15 5v2m0 4v2m0 4v2M5 5a2 2 0 00-2 2v3a2 2 0 110 4v3a2 2 0 002 2h14a2 2 0 002-2v-3a2 2 0 110-4V7a2 2 0 00-2-2H5z" />
                </svg>
              </div>
              <h4 className="text-sm font-bold uppercase tracking-wide text-white">
                Digital Ticket
              </h4>
              <p className="text-xs leading-relaxed text-[#A1A6B8]">
                Confirmed bookings provide an instant verified digital ticket and QR pass for the customer directly on their device.
              </p>
              <div className="flex items-center gap-1 pt-1 text-xs font-semibold text-red-400 group-hover:text-red-300">
                <span>Instant Access</span>
                <span>→</span>
              </div>
            </div>
          </div>
        </section>

        {/* ============================================================ */}
        {/* 5. REAL-TIME AVAILABILITY (THEATRES & SHOWS)                 */}
        {/* ============================================================ */}
        <div id="availability">
          <RealTimeAvailability selectedCity={selectedCity} />
        </div>

        {/* ============================================================ */}
        {/* 6. COMING SOON SECTION (TRUTHFUL ARCHITECTURE)               */}
        {/* ============================================================ */}
        <section className="space-y-4 border-t border-white/[0.06] pt-5">
          <div className="flex items-center justify-between">
            <div>
              <span className="mb-1 block text-[10px] font-semibold uppercase tracking-[0.16em] text-red-400">
                Coming Soon
              </span>
              <h3 className="font-display text-xl font-bold tracking-[-0.02em] text-white sm:text-2xl">
                Advance Booking Open
              </h3>
            </div>
          </div>

          {loadingComingSoon ? (
            <div className="scrollbar-none flex gap-4 overflow-hidden">
              {Array.from({ length: 5 }).map((_, index) => (
                <Skeleton
                  key={index}
                  className="aspect-[2/3] w-[144px] shrink-0 rounded-xl sm:w-[156px] lg:w-[165px] xl:w-[174px]"
                />
              ))}
            </div>
          ) : comingSoonMovies.length > 0 ? (
            <div className="scrollbar-none flex gap-4 overflow-x-auto overflow-y-hidden pb-2">
              {comingSoonMovies.map((movie) => (
                <HomeMoviePoster key={movie.movieId} movie={movie} />
              ))}
            </div>
          ) : (
            <div className="space-y-2 rounded-2xl border border-white/[0.06] bg-[#0F1015] p-8 text-center">
              <div className="mx-auto flex h-10 w-10 items-center justify-center rounded-xl border border-white/[0.06] bg-white/[0.03] text-[#64697D]">
                <svg className="w-5 h-5" fill="none" viewBox="0 0 24 24" stroke="currentColor">
                  <path strokeLinecap="round" strokeLinejoin="round" strokeWidth="2" d="M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z" />
                </svg>
              </div>
              <h4 className="text-sm font-semibold text-white">
                Upcoming titles will appear here when advance booking opens.
              </h4>
              <p className="mx-auto max-w-md text-xs text-[#8E92A4]">
                Screening dates and advance bookings will be published once distributor schedules are officially verified.
              </p>
            </div>
          )}
        </section>
      </div>
    </div>
  );
}

export default HomePage;
