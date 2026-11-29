import { useQuery } from '@tanstack/react-query';
import { fetchMovies, fetchScreeningMovies } from '../api/moviesApi';
import { queryKeys } from '../../../app/queryClient';

export function useMovies(filters = {}) {
  const hasCityFilter = Boolean(filters.city);

  return useQuery({
    queryKey: queryKeys.movies.list(filters),
    queryFn: ({ signal }) => {
      if (hasCityFilter) {
        return fetchScreeningMovies({ ...filters, signal });
      }
      return fetchMovies({ ...filters, signal });
    },
  });
}

export function useScreeningMovies(filters = {}) {
  return useQuery({
    queryKey: ['screeningMovies', filters],
    queryFn: ({ signal }) => fetchScreeningMovies({ ...filters, signal }),
  });
}
