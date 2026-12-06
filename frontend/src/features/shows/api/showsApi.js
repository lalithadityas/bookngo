import { apiClient } from '../../../lib/apiClient';

/**
 * Search scheduled movie shows with flexible filtering.
 * Public endpoint: GET /api/v1/shows
 * Query params: movieId, theatreId, city, date (YYYY-MM-DD), language, format
 */
export async function fetchShows({
  movieId,
  theatreId,
  city = 'Vijayawada',
  date,
  language,
  format,
  signal,
} = {}) {
  const queryParams = new URLSearchParams();
  if (movieId) queryParams.set('movieId', movieId);
  if (theatreId) queryParams.set('theatreId', theatreId);
  if (city && city.trim()) queryParams.set('city', city.trim());
  if (date) queryParams.set('date', date);
  if (language && language.trim()) queryParams.set('language', language.trim());
  if (format && format.trim()) queryParams.set('format', format.trim());

  const queryString = queryParams.toString();
  const path = `/shows${queryString ? `?${queryString}` : ''}`;
  const response = await apiClient.get(path, { signal });
  return Array.isArray(response) ? response : [];
}

/**
 * Fetch detailed show entity by showId.
 * Public endpoint: GET /api/v1/shows/{showId}
 */
export async function fetchShowById(showId, { signal } = {}) {
  if (!showId) throw new Error('Show ID is required');
  return apiClient.get(`/shows/${encodeURIComponent(showId)}`, { signal });
}

/**
 * Fetch show pricing per seat category.
 * Public endpoint: GET /api/v1/shows/{showId}/pricing
 */
export async function fetchShowPricing(showId, { signal } = {}) {
  if (!showId) throw new Error('Show ID is required');
  const response = await apiClient.get(`/shows/${encodeURIComponent(showId)}/pricing`, { signal });
  return Array.isArray(response) ? response : [];
}

/**
 * Fetch cancellation policy for a show.
 * Public endpoint: GET /api/v1/shows/{showId}/cancellation-policy
 */
export async function fetchCancellationPolicy(showId, { signal } = {}) {
  if (!showId) throw new Error('Show ID is required');
  return apiClient.get(`/shows/${encodeURIComponent(showId)}/cancellation-policy`, { signal });
}

/**
 * Schedule a new movie show.
 * POST /api/v1/shows
 */
export async function createShow(showData, { signal } = {}) {
  return apiClient.post('/shows', showData, { signal });
}

/**
 * Update pricing for a show.
 * PUT /api/v1/shows/{showId}/pricing
 */
export async function updateShowPricing(showId, pricingData, { signal } = {}) {
  if (!showId) throw new Error('Show ID is required');
  return apiClient.put(`/shows/${encodeURIComponent(showId)}/pricing`, pricingData, { signal });
}

/**
 * Update cancellation policy for a show.
 * PUT /api/v1/shows/{showId}/cancellation-policy
 */
export async function updateCancellationPolicy(showId, policyData, { signal } = {}) {
  if (!showId) throw new Error('Show ID is required');
  return apiClient.put(`/shows/${encodeURIComponent(showId)}/cancellation-policy`, policyData, { signal });
}

// Convenient Aliases
export const fetchShowsByCity = (city = 'Vijayawada', opts = {}) => fetchShows({ city, ...opts });
export const getShows = fetchShows;
export const getShowById = fetchShowById;
export const getShowPricing = fetchShowPricing;
export const getCancellationPolicyByShow = fetchCancellationPolicy;
