import { apiClient } from '../../../lib/apiClient';

/**
 * Fetch movies catalog from Movie Service via API Gateway.
 * Supported filters: ids, status, title, language, genre, page, size.
 */
export async function fetchMovies({ ids, status = 'ACTIVE', title, language, genre, city, size = 1000, page = 0, signal } = {}) {
  const queryParams = new URLSearchParams();

  if (Array.isArray(ids)) {
    if (ids.length === 0) return [];
    queryParams.set('ids', ids.join(','));
  }

  if (status) queryParams.set('status', status);
  if (title && title.trim()) queryParams.set('title', title.trim());
  if (language && language.trim()) queryParams.set('language', language.trim());
  if (genre && genre.trim()) queryParams.set('genre', genre.trim());
  if (city && city.trim()) queryParams.set('city', city.trim());
  if (size !== undefined && size !== null) queryParams.set('size', String(size));
  if (page !== undefined && page !== null) queryParams.set('page', String(page));

  const queryString = queryParams.toString();
  const path = `/movies${queryString ? `?${queryString}` : ''}`;

  const response = await apiClient.get(path, { signal });
  // Ensure array return even if paginated envelope or raw array
  if (Array.isArray(response)) {
    return response;
  }
  if (response && Array.isArray(response.content)) {
    return response.content;
  }
  return [];
}

/**
 * Fetch distinct movie IDs currently screening or scheduled in a city from Show Service.
 * GET /api/v1/shows/screening-movies?city={city}&upcomingOnly={boolean}
 */
export async function fetchScreeningMovieIds(city = 'Vijayawada', { upcomingOnly = true, signal } = {}) {
  const queryParams = new URLSearchParams({
    city: city || 'Vijayawada',
    upcomingOnly: String(upcomingOnly),
  });
  const response = await apiClient.get(`/shows/screening-movies?${queryParams.toString()}`, { signal });
  return Array.isArray(response) ? response : [];
}

/**
 * Location-aware movie catalogue resolver.
 * Retrieves all movies explicitly assigned to this city from Movie Service.
 */
export async function fetchScreeningMovies({
  city = 'Vijayawada',
  language,
  genre,
  title,
  status = 'ACTIVE',
  size = 1000,
  signal,
} = {}) {
  return fetchMovies({
    city,
    language,
    genre,
    title,
    status,
    size,
    signal,
  });
}

/**
 * Fetch detailed movie entity by ID from Movie Service.
 */
export async function fetchMovieById(movieId, { signal } = {}) {
  if (!movieId) {
    throw new Error('Movie ID is required');
  }
  return apiClient.get(`/movies/${encodeURIComponent(movieId)}`, { signal });
}

/**
 * ADMIN: Create new movie.
 * POST /api/v1/movies
 */
export async function createMovie(movieData, { signal } = {}) {
  return apiClient.post('/movies', movieData, { signal });
}

/**
 * ADMIN: Update existing movie.
 * PUT /api/v1/movies/{movieId}
 */
export async function updateMovie(movieId, movieData, { signal } = {}) {
  if (!movieId) throw new Error('Movie ID is required');
  return apiClient.put(`/movies/${encodeURIComponent(movieId)}`, movieData, { signal });
}

/**
 * ADMIN: Delete movie.
 * DELETE /api/v1/movies/{movieId}
 */
export async function deleteMovie(movieId, { signal } = {}) {
  if (!movieId) throw new Error('Movie ID is required');
  return apiClient.delete(`/movies/${encodeURIComponent(movieId)}`, { signal });
}

/**
 * ADMIN: Trigger TMDB movie synchronization into BookNGo database.
 * POST /api/v1/movies/sync
 */
export async function syncMoviesFromTmdb({ region = 'IN', pages = 2, signal } = {}) {
  const queryParams = new URLSearchParams();
  if (region) queryParams.set('region', region);
  if (pages) queryParams.set('pages', pages);
  const queryString = queryParams.toString();
  return apiClient.post(`/movies/sync${queryString ? `?${queryString}` : ''}`, {}, { signal });
}

/**
 * ADMIN: Import a single movie by TMDB ID directly into BookNGo catalog.
 * POST /api/v1/movies/tmdb/import/{tmdbId}
 */
export async function importMovieFromTmdb(tmdbId, { cities, signal } = {}) {
  if (!tmdbId) throw new Error('TMDB ID is required');
  const params = new URLSearchParams();
  if (Array.isArray(cities) && cities.length > 0) {
    params.set('cities', cities.join(','));
  }
  const queryString = params.toString();
  return apiClient.post(`/movies/tmdb/import/${encodeURIComponent(tmdbId)}${queryString ? `?${queryString}` : ''}`, {}, { signal });
}

/**
 * ADMIN: Update assigned cities for an existing movie.
 * PUT /api/v1/movies/{movieId}/cities
 */
export async function updateMovieCities(movieId, cities, { signal } = {}) {
  if (!movieId) throw new Error('Movie ID is required');
  return apiClient.put(`/movies/${encodeURIComponent(movieId)}/cities`, { cities }, { signal });
}

/**
 * Public: Discover now-playing movies from TMDB.
 * GET /api/v1/movies/tmdb/now-playing
 */
export async function fetchTmdbNowPlaying({ region = 'IN', page = 1, signal } = {}) {
  const queryParams = new URLSearchParams({ page: String(page) });
  if (region) queryParams.set('region', region);
  return apiClient.get(`/movies/tmdb/now-playing?${queryParams.toString()}`, { signal });
}

/**
 * Public: Discover popular movies from TMDB.
 * GET /api/v1/movies/tmdb/popular
 */
export async function fetchTmdbPopular({ page = 1, signal } = {}) {
  return apiClient.get(`/movies/tmdb/popular?page=${page}`, { signal });
}

/**
 * Public: Search movies across TMDB catalog.
 * GET /api/v1/movies/tmdb/search?query=...
 */
export async function fetchTmdbSearch({ query, page = 1, signal } = {}) {
  if (!query || !query.trim()) return { results: [] };
  const queryParams = new URLSearchParams({ query: query.trim(), page: String(page) });
  return apiClient.get(`/movies/tmdb/search?${queryParams.toString()}`, { signal });
}

/**
 * Public: Fetch TMDB movie details.
 * GET /api/v1/movies/tmdb/{tmdbId}
 */
export async function fetchTmdbMovieDetails(tmdbId, { signal } = {}) {
  if (!tmdbId) throw new Error('TMDB ID is required');
  return apiClient.get(`/movies/tmdb/${encodeURIComponent(tmdbId)}`, { signal });
}

// Convenient Aliases
export const getMovies = fetchMovies;
export const getMovieById = fetchMovieById;
