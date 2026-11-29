import { useState } from 'react';
import { useQuery, useMutation } from '@tanstack/react-query';
import {
  getMovies,
  createMovie,
  deleteMovie,
  syncMoviesFromTmdb,
  fetchTmdbSearch,
  importMovieFromTmdb,
  updateMovieCities,
} from '../../features/movies/api/moviesApi';
import { getMoviePosterUrl } from '../../features/movies/lib/moviePosters';
import { useToast } from '../../context/useToast';
import { Button } from '../../components/ui/Button';
import { Badge } from '../../components/ui/Badge';
import { Modal } from '../../components/ui/Modal';
import { LoadingState } from '../../components/ui/LoadingState';
import {
  Film,
  Plus,
  Trash2,
  Search,
  Calendar,
  RefreshCw,
  Sparkles,
  DownloadCloud,
  Star,
  MapPin,
} from 'lucide-react';

const SUPPORTED_CITIES = [
  'Vijayawada',
  'Bengaluru',
  'Hyderabad',
  'Mumbai',
  'Delhi',
  'Chennai',
];

export function AdminMoviesPage() {
  const toast = useToast();
  const [searchTerm, setSearchTerm] = useState('');
  const [selectedCityFilter, setSelectedCityFilter] = useState('ALL');
  const [newMovieModalOpen, setNewMovieModalOpen] = useState(false);
  const [tmdbImportModalOpen, setTmdbImportModalOpen] = useState(false);

  // TMDB Search State
  const [tmdbSearchQuery, setTmdbSearchQuery] = useState('');
  const [tmdbSearchResults, setTmdbSearchResults] = useState([]);
  const [isSearchingTmdb, setIsSearchingTmdb] = useState(false);
  const [selectedImportCities, setSelectedImportCities] = useState([...SUPPORTED_CITIES]);

  // City Edit Modal state
  const [cityEditMovie, setCityEditMovie] = useState(null);
  const [editingCities, setEditingCities] = useState([]);

  // Manual Form states
  const [movieTitle, setMovieTitle] = useState('');
  const [movieDescription, setMovieDescription] = useState('');
  const [movieDuration, setMovieDuration] = useState('150');
  const [movieLanguage, setMovieLanguage] = useState('Telugu');
  const [movieCertification, setMovieCertification] = useState('UA');
  const [movieReleaseDate, setMovieReleaseDate] = useState(new Date().toISOString().split('T')[0]);
  const [movieGenres, setMovieGenres] = useState('Action, Drama');
  const [movieCities, setMovieCities] = useState([...SUPPORTED_CITIES]);

  // Fetch Movies (all movies, unpaginated up to 1000 items)
  const {
    data: movies = [],
    isLoading: isMoviesLoading,
    refetch: refetchMovies,
  } = useQuery({
    queryKey: ['adminMovies'],
    queryFn: () => getMovies({ status: 'ALL', size: 1000 }),
  });

  // Sync with TMDB Mutation
  const syncTmdbMutation = useMutation({
    mutationFn: () => syncMoviesFromTmdb({ region: 'IN', pages: 2 }),
    onSuccess: (result) => {
      const inserted = result?.insertedCount || 0;
      const updated = result?.updatedCount || 0;
      toast.success(
        `TMDB Sync Complete: ${inserted} new movies added, ${updated} existing updated!`
      );
      refetchMovies();
    },
    onError: (err) => {
      toast.error(err.message || 'Failed to sync with TMDB. Check API token configuration.');
    },
  });

  // Import TMDB Movie Mutation
  const importTmdbMutation = useMutation({
    mutationFn: ({ tmdbId, cities }) => importMovieFromTmdb(tmdbId, { cities }),
    onSuccess: (movie) => {
      const cityText = movie.cities && movie.cities.length > 0 ? ` for ${movie.cities.join(', ')}` : '';
      toast.success(`Imported "${movie.title}" successfully${cityText}!`);
      refetchMovies();
    },
    onError: (err) => {
      toast.error(err.message || 'Failed to import movie from TMDB');
    },
  });

  // Update Movie Cities Mutation
  const updateCitiesMutation = useMutation({
    mutationFn: ({ movieId, cities }) => updateMovieCities(movieId, cities),
    onSuccess: (movie) => {
      toast.success(`Updated assigned cities for "${movie.title}"`);
      refetchMovies();
      setCityEditMovie(null);
    },
    onError: (err) => {
      toast.error(err.message || 'Failed to update movie cities');
    },
  });

  // Handle TMDB Live Search
  const handleTmdbSearch = async (e) => {
    e?.preventDefault();
    if (!tmdbSearchQuery.trim()) return;
    setIsSearchingTmdb(true);
    try {
      const res = await fetchTmdbSearch({ query: tmdbSearchQuery.trim() });
      setTmdbSearchResults(res?.results || []);
    } catch (err) {
      toast.error(err.message || 'Failed to search TMDB');
    } finally {
      setIsSearchingTmdb(false);
    }
  };

  // Create Movie Mutation (Manual)
  const createMovieMutation = useMutation({
    mutationFn: () => {
      const genresList = movieGenres
        .split(',')
        .map((g) => g.trim())
        .filter(Boolean);

      return createMovie({
        title: movieTitle.trim(),
        description: movieDescription.trim(),
        durationMinutes: parseInt(movieDuration, 10) || 120,
        language: movieLanguage.trim(),
        certification: movieCertification.trim(),
        releaseDate: movieReleaseDate,
        genres: genresList,
        cities: movieCities,
        status: 'ACTIVE',
      });
    },
    onSuccess: () => {
      toast.success('Movie created successfully in catalog');
      setNewMovieModalOpen(false);
      setMovieTitle('');
      setMovieDescription('');
      refetchMovies();
    },
    onError: (err) => {
      toast.error(err.message || 'Failed to create movie');
    },
  });

  // Delete Movie Mutation
  const deleteMovieMutation = useMutation({
    mutationFn: (movieId) => deleteMovie(movieId),
    onSuccess: () => {
      toast.success('Movie removed from catalog');
      refetchMovies();
    },
    onError: (err) => {
      toast.error(err.message || 'Failed to delete movie');
    },
  });

  const filteredMovies = movies.filter((m) => {
    // City filter
    if (selectedCityFilter !== 'ALL') {
      const normCity = selectedCityFilter.toLowerCase();
      const hasCity = m.cities && m.cities.some((c) => c.toLowerCase() === normCity);
      const isLegacyVijayawada = normCity === 'vijayawada' && (!m.cities || m.cities.length === 0);
      if (!hasCity && !isLegacyVijayawada) {
        return false;
      }
    }
    // Search filter
    if (searchTerm.trim()) {
      const term = searchTerm.toLowerCase();
      const matchTitle = m.title?.toLowerCase().includes(term);
      const matchLang = m.language?.toLowerCase().includes(term);
      return matchTitle || matchLang;
    }
    return true;
  });

  return (
    <div className="space-y-6 max-w-7xl mx-auto">
      {/* Header */}
      <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-4 border-b border-white/10 pb-5">
        <div>
          <h1 className="text-2xl font-black text-white tracking-tight flex items-center gap-2.5">
            <Film className="w-6 h-6 text-red-500" />
            <span>Movie Releases Catalog</span>
          </h1>
          <p className="text-xs text-zinc-400 mt-1">
            Dynamic TMDB metadata synchronizer and authoritative cinema catalog.
          </p>
        </div>

        <div className="flex flex-wrap items-center gap-2.5">
          {/* TMDB Quick Sync Button */}
          <Button
            variant="outline"
            size="sm"
            onClick={() => syncTmdbMutation.mutate()}
            isLoading={syncTmdbMutation.isPending}
            className="gap-1.5 border-amber-500/30 text-amber-300 hover:bg-amber-500/10 text-xs"
            title="Fetch and sync currently playing & popular Indian releases from TMDB"
          >
            <RefreshCw className={`w-3.5 h-3.5 ${syncTmdbMutation.isPending ? 'animate-spin' : ''}`} />
            <span>Sync TMDB</span>
          </Button>

          {/* TMDB Live Import Button */}
          <Button
            variant="outline"
            size="sm"
            onClick={() => setTmdbImportModalOpen(true)}
            className="gap-1.5 border-emerald-500/30 text-emerald-300 hover:bg-emerald-500/10 text-xs"
          >
            <Sparkles className="w-3.5 h-3.5" />
            <span>Import from TMDB</span>
          </Button>

          {/* Manual Add Movie Button */}
          <Button
            variant="primary"
            size="sm"
            onClick={() => setNewMovieModalOpen(true)}
            className="gap-1.5 bg-red-600 hover:bg-red-500 text-xs"
          >
            <Plus className="w-3.5 h-3.5" />
            <span>Manual Entry</span>
          </Button>
        </div>
      </div>

      {/* City Filter Pills */}
      <div className="flex flex-wrap items-center gap-2 bg-[#121620] p-3 rounded-2xl border border-white/10">
        <span className="text-xs text-zinc-400 font-semibold flex items-center gap-1.5 mr-1">
          <MapPin className="w-3.5 h-3.5 text-red-400" />
          Filter by City:
        </span>
        <button
          type="button"
          onClick={() => setSelectedCityFilter('ALL')}
          className={`px-3 py-1 rounded-xl text-xs font-semibold transition cursor-pointer ${
            selectedCityFilter === 'ALL'
              ? 'bg-red-600 text-white shadow-sm'
              : 'bg-white/5 text-zinc-400 hover:text-white border border-white/10'
          }`}
        >
          All Cities ({movies.length})
        </button>
        {SUPPORTED_CITIES.map((city) => {
          const count = movies.filter((m) => {
            const has = m.cities && m.cities.some((c) => c.toLowerCase() === city.toLowerCase());
            const legacy = city.toLowerCase() === 'vijayawada' && (!m.cities || m.cities.length === 0);
            return has || legacy;
          }).length;
          return (
            <button
              key={city}
              type="button"
              onClick={() => setSelectedCityFilter(city)}
              className={`px-3 py-1 rounded-xl text-xs font-semibold transition cursor-pointer ${
                selectedCityFilter === city
                  ? 'bg-red-600 text-white shadow-sm'
                  : 'bg-white/5 text-zinc-400 hover:text-white border border-white/10'
              }`}
            >
              {city} ({count})
            </button>
          );
        })}
      </div>

      {/* Filter / Search Bar */}
      <div className="flex items-center gap-3">
        <div className="relative flex-1 max-w-md">
          <input
            type="text"
            placeholder="Search catalog by title or language..."
            value={searchTerm}
            onChange={(e) => setSearchTerm(e.target.value)}
            className="w-full bg-[#121620] border border-white/10 rounded-xl pl-9 pr-4 py-2 text-xs text-white placeholder-zinc-500 outline-none focus:border-red-500"
          />
          <Search className="w-4 h-4 text-zinc-500 absolute left-3 top-2.5" />
        </div>
        <span className="text-xs text-zinc-500">
          Showing {filteredMovies.length} of {movies.length} releases{selectedCityFilter !== 'ALL' ? ` for ${selectedCityFilter}` : ''}
        </span>
      </div>

      {/* Movie Grid */}
      {isMoviesLoading ? (
        <LoadingState message="Loading movie catalog..." />
      ) : filteredMovies.length === 0 ? (
        <div className="p-12 text-center border border-white/10 rounded-2xl bg-[#121620]">
          <Film className="w-8 h-8 text-zinc-600 mx-auto mb-2" />
          <h3 className="text-sm font-bold text-white">No Movies Found</h3>
          <p className="text-xs text-zinc-400 mt-1">
            Sync with TMDB or import any title from the global movie database.
          </p>
          <div className="mt-4 flex justify-center gap-3">
            <Button
              variant="outline"
              size="sm"
              onClick={() => syncTmdbMutation.mutate()}
              isLoading={syncTmdbMutation.isPending}
              className="gap-1.5 border-amber-500/30 text-amber-300"
            >
              <RefreshCw className="w-3.5 h-3.5" />
              <span>Run TMDB Sync Now</span>
            </Button>
          </div>
        </div>
      ) : (
        <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-4">
          {filteredMovies.map((m) => {
            const posterUrl = getMoviePosterUrl(m);
            const tmdbRating = m.metadata?.tmdbVoteAverage;

            return (
              <div
                key={m.movieId}
                className="p-4 rounded-2xl border border-white/10 bg-[#121620] flex flex-col justify-between gap-4 hover:border-white/20 transition group"
              >
                <div className="flex gap-4">
                  {/* Poster Thumbnail */}
                  <div className="w-20 h-28 rounded-xl overflow-hidden bg-slate-900 border border-white/10 shrink-0 relative">
                    {posterUrl ? (
                      <img
                        src={posterUrl}
                        alt={m.title}
                        className="w-full h-full object-cover object-center"
                        loading="lazy"
                      />
                    ) : (
                      <div className="w-full h-full flex items-center justify-center text-zinc-600">
                        <Film className="w-6 h-6" />
                      </div>
                    )}
                    {m.tmdbId && (
                      <span className="absolute bottom-1 right-1 text-[8px] font-black bg-black/80 text-amber-400 px-1 rounded">
                        TMDB
                      </span>
                    )}
                  </div>

                  {/* Movie Info */}
                  <div className="space-y-1.5 flex-1 min-w-0">
                    <div className="flex items-start justify-between gap-1">
                      <h3 className="font-bold text-white text-sm leading-snug line-clamp-1" title={m.title}>
                        {m.title}
                      </h3>
                      <Badge
                        variant={m.status === 'ACTIVE' ? 'success' : 'default'}
                        className="text-[9px] shrink-0"
                      >
                        {m.status || 'ACTIVE'}
                      </Badge>
                    </div>

                    <div className="flex flex-wrap items-center gap-1.5 text-[10px] text-zinc-400">
                      <span className="px-1.5 py-0.5 rounded bg-white/5 border border-white/10 font-medium">
                        {m.language}
                      </span>
                      <span className="px-1.5 py-0.5 rounded bg-white/5 border border-white/10">
                        {m.durationMinutes}m
                      </span>
                      {tmdbRating && (
                        <span className="px-1.5 py-0.5 rounded bg-amber-500/10 border border-amber-500/30 text-amber-300 flex items-center gap-0.5 font-bold">
                          <Star className="w-2.5 h-2.5 fill-amber-400 text-amber-400" />
                          {Number(tmdbRating).toFixed(1)}
                        </span>
                      )}
                    </div>

                    {m.releaseDate && (
                      <div className="flex items-center gap-1 text-[11px] text-zinc-500">
                        <Calendar className="w-3 h-3" />
                        <span>{m.releaseDate}</span>
                      </div>
                    )}

                    <p className="text-[11px] text-zinc-400 line-clamp-2 leading-relaxed">
                      {m.description || 'No description provided.'}
                    </p>
                  </div>
                </div>

                {/* Cities Visibility Badges */}
                <div className="pt-2 border-t border-white/5 flex items-center justify-between gap-2">
                  <div className="flex flex-wrap items-center gap-1 min-w-0">
                    <MapPin className="w-2.5 h-2.5 text-zinc-400 shrink-0" />
                    {m.cities && m.cities.length > 0 ? (
                      m.cities.map((city) => (
                        <span key={city} className="text-[9px] px-1.5 py-0.5 rounded bg-red-950/60 text-red-300 border border-red-500/30 font-semibold">
                          {city}
                        </span>
                      ))
                    ) : (
                      <span className="text-[9px] text-zinc-500 italic">All Cities (General)</span>
                    )}
                  </div>
                  <button
                    type="button"
                    onClick={() => {
                      setCityEditMovie(m);
                      setEditingCities(m.cities && m.cities.length > 0 ? [...m.cities] : [...SUPPORTED_CITIES]);
                    }}
                    className="text-[10px] text-amber-400 hover:text-amber-300 underline font-semibold shrink-0 cursor-pointer"
                  >
                    Edit Cities
                  </button>
                </div>

                {/* Footer with UUID / TMDB ID & Delete Action */}
                <div className="pt-3 border-t border-white/10 flex items-center justify-between text-[10px]">
                  <div className="text-zinc-500 space-x-1.5 truncate">
                    {m.tmdbId ? (
                      <span className="text-amber-400/80 font-mono">TMDB #{m.tmdbId}</span>
                    ) : (
                      <span className="font-mono">UUID: {m.movieId.substring(0, 8)}...</span>
                    )}
                  </div>

                  <button
                    type="button"
                    onClick={() => {
                      if (confirm(`Remove "${m.title}" from active catalog?`)) {
                        deleteMovieMutation.mutate(m.movieId);
                      }
                    }}
                    className="p-1 text-zinc-500 hover:text-rose-400 hover:bg-rose-950/30 rounded-lg transition"
                    title="Delete Movie"
                  >
                    <Trash2 className="w-3.5 h-3.5" />
                  </button>
                </div>
              </div>
            );
          })}
        </div>
      )}

      {/* Modal: TMDB Live Search & Import */}
      <Modal
        isOpen={tmdbImportModalOpen}
        onClose={() => setTmdbImportModalOpen(false)}
        title="Search & Import from The Movie Database (TMDB)"
      >
        <div className="space-y-4">
          <form onSubmit={handleTmdbSearch} className="flex gap-2">
            <input
              type="text"
              placeholder="Search TMDB (e.g. Kalki, Gladiator, Avengers, Interstellar)..."
              value={tmdbSearchQuery}
              onChange={(e) => setTmdbSearchQuery(e.target.value)}
              className="flex-1 h-11 px-4 rounded-xl border border-white/10 bg-[#121620] text-white text-sm outline-none focus:border-amber-500"
            />
            <Button
              type="submit"
              variant="primary"
              isLoading={isSearchingTmdb}
              className="bg-amber-600 hover:bg-amber-500 text-xs"
            >
              <Search className="w-4 h-4" />
              <span>Search</span>
            </Button>
          </form>

          {/* Target Cities Selector */}
          <div className="p-3 rounded-xl bg-white/[0.03] border border-white/10 space-y-2">
            <div className="flex items-center justify-between text-xs">
              <span className="font-bold text-zinc-300 flex items-center gap-1.5">
                <MapPin className="w-3.5 h-3.5 text-amber-400" />
                Target Cities (Movies will only appear in selected cities):
              </span>
              <button
                type="button"
                onClick={() => {
                  if (selectedImportCities.length === SUPPORTED_CITIES.length) {
                    setSelectedImportCities([]);
                  } else {
                    setSelectedImportCities([...SUPPORTED_CITIES]);
                  }
                }}
                className="text-[11px] text-amber-400 hover:underline cursor-pointer"
              >
                {selectedImportCities.length === SUPPORTED_CITIES.length ? 'Clear All' : 'Select All'}
              </button>
            </div>
            <div className="flex flex-wrap gap-1.5">
              {SUPPORTED_CITIES.map((city) => {
                const isSelected = selectedImportCities.includes(city);
                return (
                  <button
                    key={city}
                    type="button"
                    onClick={() => {
                      if (isSelected) {
                        setSelectedImportCities(selectedImportCities.filter((c) => c !== city));
                      } else {
                        setSelectedImportCities([...selectedImportCities, city]);
                      }
                    }}
                    className={`px-2.5 py-1 rounded-lg text-xs font-semibold transition cursor-pointer ${
                      isSelected
                        ? 'bg-amber-500/20 text-amber-300 border border-amber-500/40'
                        : 'bg-white/5 text-zinc-400 border border-white/10 hover:text-white'
                    }`}
                  >
                    {isSelected ? '✓ ' : '+ '} {city}
                  </button>
                );
              })}
            </div>
          </div>

          {/* Results list */}
          <div className="max-h-[380px] overflow-y-auto space-y-2 pr-1">
            {isSearchingTmdb ? (
              <LoadingState message="Searching TMDB global database..." />
            ) : tmdbSearchResults.length === 0 ? (
              <p className="text-xs text-zinc-500 text-center py-8">
                Type a movie title above to search TMDB's worldwide releases.
              </p>
            ) : (
              tmdbSearchResults.map((res) => {
                const posterPath = res.poster_path
                  ? `https://image.tmdb.org/t/p/w200${res.poster_path}`
                  : null;

                const existingMovie = movies.find((m) => m.tmdbId === res.id);
                const alreadyImported = Boolean(existingMovie);

                return (
                  <div
                    key={res.id}
                    className="p-3 rounded-xl border border-white/10 bg-white/[0.02] flex items-center justify-between gap-3 hover:border-white/20 transition"
                  >
                    <div className="flex items-center gap-3 min-w-0">
                      <div className="w-10 h-14 rounded-lg bg-zinc-900 border border-white/10 shrink-0 overflow-hidden">
                        {posterPath ? (
                          <img
                            src={posterPath}
                            alt={res.title}
                            className="w-full h-full object-cover"
                          />
                        ) : (
                          <Film className="w-5 h-5 text-zinc-600 m-auto mt-4" />
                        )}
                      </div>
                      <div className="min-w-0">
                        <h4 className="text-xs font-bold text-white truncate">{res.title}</h4>
                        <div className="flex items-center gap-2 text-[10px] text-zinc-400 mt-0.5">
                          <span>{res.release_date?.substring(0, 4) || 'TBA'}</span>
                          <span>•</span>
                          <span className="uppercase">{res.original_language}</span>
                          {res.vote_average > 0 && (
                            <>
                              <span>•</span>
                              <span className="text-amber-400 flex items-center gap-0.5">
                                ★ {Number(res.vote_average).toFixed(1)}
                              </span>
                            </>
                          )}
                        </div>
                        {alreadyImported && existingMovie.cities?.length > 0 && (
                          <div className="flex items-center gap-1 text-[9px] text-zinc-400 mt-1 truncate">
                            <MapPin className="w-2.5 h-2.5 text-zinc-500 shrink-0" />
                            <span>In: {existingMovie.cities.join(', ')}</span>
                          </div>
                        )}
                      </div>
                    </div>

                    <Button
                      size="sm"
                      variant="outline"
                      disabled={importTmdbMutation.isPending || updateCitiesMutation.isPending}
                      onClick={() => {
                        if (alreadyImported) {
                          const mergedCities = Array.from(new Set([...(existingMovie.cities || []), ...selectedImportCities]));
                          updateCitiesMutation.mutate({ movieId: existingMovie.movieId, cities: mergedCities });
                        } else {
                          importTmdbMutation.mutate({ tmdbId: res.id, cities: selectedImportCities });
                        }
                      }}
                      className={`text-xs shrink-0 ${
                        alreadyImported
                          ? 'border-blue-500/40 text-blue-300 hover:bg-blue-500/10'
                          : 'border-amber-500/30 text-amber-300 hover:bg-amber-500/10'
                      }`}
                    >
                      {alreadyImported ? (
                        <>
                          <MapPin className="w-3.5 h-3.5 mr-1 text-blue-400" />
                          <span>Add to Cities</span>
                        </>
                      ) : (
                        <>
                          <DownloadCloud className="w-3.5 h-3.5 mr-1" />
                          <span>Import</span>
                        </>
                      )}
                    </Button>
                  </div>
                );
              })
            )}
          </div>
        </div>
      </Modal>

      {/* Modal: Edit Movie Cities */}
      <Modal
        isOpen={Boolean(cityEditMovie)}
        onClose={() => setCityEditMovie(null)}
        title={`Assign Cities for "${cityEditMovie?.title}"`}
      >
        <div className="space-y-4">
          <p className="text-xs text-zinc-400">
            Select the cities where this film should be visible to customers in BookNGo.
          </p>
          <div className="flex flex-wrap gap-2">
            {SUPPORTED_CITIES.map((city) => {
              const isSelected = editingCities.includes(city);
              return (
                <button
                  key={city}
                  type="button"
                  onClick={() => {
                    if (isSelected) {
                      setEditingCities(editingCities.filter((c) => c !== city));
                    } else {
                      setEditingCities([...editingCities, city]);
                    }
                  }}
                  className={`px-3 py-1.5 rounded-xl text-xs font-semibold transition cursor-pointer ${
                    isSelected
                      ? 'bg-red-600 text-white shadow-md shadow-red-600/30 border border-red-500'
                      : 'bg-slate-900 text-zinc-400 border border-slate-800 hover:text-white'
                  }`}
                >
                  {isSelected ? '✓ ' : '+ '} {city}
                </button>
              );
            })}
          </div>
          <div className="flex justify-end gap-2 pt-4 border-t border-white/10">
            <Button
              variant="secondary"
              size="sm"
              onClick={() => setCityEditMovie(null)}
            >
              Cancel
            </Button>
            <Button
              variant="primary"
              size="sm"
              isLoading={updateCitiesMutation.isPending}
              onClick={() => {
                updateCitiesMutation.mutate({
                  movieId: cityEditMovie.movieId,
                  cities: editingCities,
                });
              }}
            >
              Save Cities
            </Button>
          </div>
        </div>
      </Modal>

      {/* Modal: Manual Add Movie */}
      <Modal
        isOpen={newMovieModalOpen}
        onClose={() => setNewMovieModalOpen(false)}
        title="Add Movie to Catalog Manually"
      >
        <div className="space-y-4">
          <div className="space-y-1.5">
            <label className="text-xs font-semibold uppercase text-zinc-400">Movie Title</label>
            <input
              type="text"
              placeholder="e.g. Kalki 2898 AD"
              value={movieTitle}
              onChange={(e) => setMovieTitle(e.target.value)}
              required
              className="w-full h-11 px-4 rounded-xl border border-white/10 bg-white/[0.04] text-white text-sm outline-none"
            />
          </div>

          <div className="space-y-1.5">
            <label className="text-xs font-semibold uppercase text-zinc-400">Synopsis</label>
            <textarea
              rows={3}
              placeholder="Brief movie synopsis..."
              value={movieDescription}
              onChange={(e) => setMovieDescription(e.target.value)}
              className="w-full p-3 rounded-xl border border-white/10 bg-white/[0.04] text-white text-sm outline-none resize-none"
            />
          </div>

          <div className="grid grid-cols-2 gap-3">
            <div className="space-y-1.5">
              <label className="text-xs font-semibold uppercase text-zinc-400">Duration (Minutes)</label>
              <input
                type="number"
                value={movieDuration}
                onChange={(e) => setMovieDuration(e.target.value)}
                required
                className="w-full h-11 px-4 rounded-xl border border-white/10 bg-white/[0.04] text-white text-sm outline-none"
              />
            </div>

            <div className="space-y-1.5">
              <label className="text-xs font-semibold uppercase text-zinc-400">Language</label>
              <select
                value={movieLanguage}
                onChange={(e) => setMovieLanguage(e.target.value)}
                className="w-full h-11 px-3 rounded-xl border border-white/10 bg-[#121620] text-white text-sm outline-none"
              >
                <option value="Telugu">Telugu</option>
                <option value="Hindi">Hindi</option>
                <option value="English">English</option>
                <option value="Tamil">Tamil</option>
                <option value="Malayalam">Malayalam</option>
                <option value="Kannada">Kannada</option>
              </select>
            </div>
          </div>

          <div className="grid grid-cols-2 gap-3">
            <div className="space-y-1.5">
              <label className="text-xs font-semibold uppercase text-zinc-400">Certification</label>
              <select
                value={movieCertification}
                onChange={(e) => setMovieCertification(e.target.value)}
                className="w-full h-11 px-3 rounded-xl border border-white/10 bg-[#121620] text-white text-sm outline-none"
              >
                <option value="U">U (Universal)</option>
                <option value="UA">UA (Parental Guidance)</option>
                <option value="A">A (Adults Only)</option>
              </select>
            </div>

            <div className="space-y-1.5">
              <label className="text-xs font-semibold uppercase text-zinc-400">Release Date</label>
              <input
                type="date"
                value={movieReleaseDate}
                onChange={(e) => setMovieReleaseDate(e.target.value)}
                className="w-full h-11 px-4 rounded-xl border border-white/10 bg-white/[0.04] text-white text-sm outline-none"
              />
            </div>
          </div>

          <div className="space-y-1.5">
            <label className="text-xs font-semibold uppercase text-zinc-400">Genres (comma-separated)</label>
            <input
              type="text"
              placeholder="e.g. Action, Sci-Fi, Thriller"
              value={movieGenres}
              onChange={(e) => setMovieGenres(e.target.value)}
              className="w-full h-11 px-4 rounded-xl border border-white/10 bg-white/[0.04] text-white text-sm outline-none"
            />
          </div>

          <div className="space-y-1.5">
            <label className="text-xs font-semibold uppercase text-zinc-400">Target Cities</label>
            <div className="flex flex-wrap gap-1.5">
              {SUPPORTED_CITIES.map((city) => {
                const isSelected = movieCities.includes(city);
                return (
                  <button
                    key={city}
                    type="button"
                    onClick={() => {
                      if (isSelected) {
                        setMovieCities(movieCities.filter((c) => c !== city));
                      } else {
                        setMovieCities([...movieCities, city]);
                      }
                    }}
                    className={`px-2.5 py-1 rounded-lg text-xs font-semibold transition cursor-pointer ${
                      isSelected
                        ? 'bg-red-600 text-white border border-red-500'
                        : 'bg-white/5 text-zinc-400 border border-white/10 hover:text-white'
                    }`}
                  >
                    {isSelected ? '✓ ' : '+ '} {city}
                  </button>
                );
              })}
            </div>
          </div>

          <div className="flex justify-end gap-3 pt-3">
            <Button variant="outline" onClick={() => setNewMovieModalOpen(false)}>
              Cancel
            </Button>
            <Button
              variant="primary"
              onClick={() => createMovieMutation.mutate()}
              isLoading={createMovieMutation.isPending}
              className="bg-red-600 hover:bg-red-500"
            >
              Save Movie
            </Button>
          </div>
        </div>
      </Modal>
    </div>
  );
}

export default AdminMoviesPage;
