import { apiClient } from '../../../lib/apiClient';

/**
 * Fetch verified theatres for a city or all theatres.
 * Public endpoint: GET /api/v1/theatres?city={city}
 */
export async function fetchTheatresByCity(city = 'Vijayawada', { signal } = {}) {
  const queryParams = new URLSearchParams();
  if (city && city.trim()) {
    queryParams.set('city', city.trim());
  }
  const queryString = queryParams.toString();
  const path = `/theatres${queryString ? `?${queryString}` : ''}`;
  const response = await apiClient.get(path, { signal });
  return Array.isArray(response) ? response : [];
}

/**
 * Fetch theatre by ID.
 * Public endpoint: GET /api/v1/theatres/{theatreId}
 */
export async function fetchTheatreById(theatreId, { signal } = {}) {
  if (!theatreId) throw new Error('Theatre ID is required');
  return apiClient.get(`/theatres/${encodeURIComponent(theatreId)}`, { signal });
}

/**
 * Fetch screens for a theatre.
 * Public endpoint: GET /api/v1/theatres/{theatreId}/screens
 */
export async function fetchScreensByTheatre(theatreId, { signal } = {}) {
  if (!theatreId) throw new Error('Theatre ID is required');
  const response = await apiClient.get(`/theatres/${encodeURIComponent(theatreId)}/screens`, { signal });
  return Array.isArray(response) ? response : [];
}

/**
 * Fetch physical seat configuration for a screen.
 * Public endpoint: GET /api/v1/screens/{screenId}/seats
 */
export async function fetchPhysicalSeatsByScreen(screenId, { signal } = {}) {
  if (!screenId) throw new Error('Screen ID is required');
  const response = await apiClient.get(`/screens/${encodeURIComponent(screenId)}/seats`, { signal });
  return Array.isArray(response) ? response : [];
}

/**
 * OPERATOR / ADMIN ENDPOINTS
 */

/**
 * Create a new theatre.
 * POST /api/v1/theatres
 */
export async function createTheatre(theatreData, { signal } = {}) {
  return apiClient.post('/theatres', theatreData, { signal });
}

/**
 * Update an existing theatre.
 * PUT /api/v1/theatres/{theatreId}
 */
export async function updateTheatre(theatreId, theatreData, { signal } = {}) {
  if (!theatreId) throw new Error('Theatre ID is required');
  return apiClient.put(`/theatres/${encodeURIComponent(theatreId)}`, theatreData, { signal });
}

/**
 * Create a screen in a theatre.
 * POST /api/v1/theatres/{theatreId}/screens
 */
export async function createScreen(theatreId, screenData, { signal } = {}) {
  if (!theatreId) throw new Error('Theatre ID is required');
  return apiClient.post(`/theatres/${encodeURIComponent(theatreId)}/screens`, screenData, { signal });
}

/**
 * Configure physical seats for a screen.
 * POST /api/v1/screens/{screenId}/seats
 */
export async function configureScreenSeats(screenId, seatData, { signal } = {}) {
  if (!screenId) throw new Error('Screen ID is required');
  return apiClient.post(`/screens/${encodeURIComponent(screenId)}/seats`, seatData, { signal });
}

// Convenient Aliases
export const getTheatres = fetchTheatresByCity;
export const getTheatreById = fetchTheatreById;
export const getScreensByTheatre = fetchScreensByTheatre;
export const getPhysicalSeatsByScreen = fetchPhysicalSeatsByScreen;
