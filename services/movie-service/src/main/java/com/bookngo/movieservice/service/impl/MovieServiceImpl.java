package com.bookngo.movieservice.service.impl;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.UUID;
import java.util.stream.Collectors;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.bookngo.movieservice.dto.MovieCreateRequest;
import com.bookngo.movieservice.dto.MovieDto;
import com.bookngo.movieservice.dto.MoviePageResponse;
import com.bookngo.movieservice.entity.Movie;
import com.bookngo.movieservice.entity.MovieStatus;
import com.bookngo.movieservice.exception.ResourceNotFoundException;
import com.bookngo.movieservice.repository.MovieRepository;
import com.bookngo.movieservice.repository.MovieSpecification;
import com.bookngo.movieservice.config.TmdbProperties;
import com.bookngo.movieservice.service.MovieService;

import lombok.extern.slf4j.Slf4j;

@Service
@Slf4j
public class MovieServiceImpl implements MovieService {

    private final MovieRepository movieRepository;
    private final TmdbProperties tmdbProperties;

    @Autowired
    public MovieServiceImpl(MovieRepository movieRepository, TmdbProperties tmdbProperties) {
        this.movieRepository = movieRepository;
        this.tmdbProperties = tmdbProperties != null ? tmdbProperties : new TmdbProperties();
    }

    public MovieServiceImpl(MovieRepository movieRepository) {
        this(movieRepository, new TmdbProperties());
    }

    @Override
    @Transactional(readOnly = true)
    public MoviePageResponse listMovies(List<UUID> ids, String title, String language, String genre, String status, int page, int size) {
        return listMovies(ids, title, language, genre, status, null, page, size);
    }

    @Override
    @Transactional(readOnly = true)
    public MoviePageResponse listMovies(List<UUID> ids, String title, String language, String genre, String status, String city, int page, int size) {
        log.debug("Listing movies with filters - ids: {}, title: {}, language: {}, genre: {}, status: {}, city: {}, page: {}, size: {}",
                ids, title, language, genre, status, city, page, size);

        // Fetch movies with core relational filters (ids, title, language, status)
        Pageable pageable = PageRequest.of(0, 1000, Sort.by("createdAt").descending());
        Specification<Movie> spec = MovieSpecification.filterBy(ids, title, language, genre, status, city);
        Page<Movie> moviePage = movieRepository.findAll(spec, pageable);

        List<MovieDto> dtos = moviePage.getContent().stream()
                .filter(m -> {
                    // Filter by city if specified: strictly movies assigned to this city
                    if (city != null && !city.trim().isEmpty()) {
                        String normCity = city.trim().toLowerCase();
                        boolean matchesCity = m.getCities() != null && m.getCities().stream()
                                .anyMatch(c -> c != null && c.trim().equalsIgnoreCase(normCity));
                        if (!matchesCity) {
                            return false;
                        }
                    }

                    // Filter by genre if specified
                    if (genre != null && !genre.trim().isEmpty()) {
                        String normGenre = genre.trim().toLowerCase();
                        boolean matchesGenre = m.getGenres() != null && m.getGenres().stream()
                                .anyMatch(g -> g != null && g.trim().equalsIgnoreCase(normGenre));
                        if (!matchesGenre) {
                            return false;
                        }
                    }

                    return true;
                })
                .map(this::toDto)
                .collect(Collectors.toList());

        int totalElements = dtos.size();
        int pageSize = Math.max(1, size);
        int fromIndex = Math.min(page * pageSize, totalElements);
        int toIndex = Math.min(fromIndex + pageSize, totalElements);
        List<MovieDto> pagedDtos = dtos.subList(fromIndex, toIndex);
        int totalPages = (int) Math.ceil((double) totalElements / pageSize);

        return MoviePageResponse.builder()
                .content(pagedDtos)
                .totalElements((long) totalElements)
                .totalPages(totalPages)
                .build();
    }

    @Override
    @Transactional(readOnly = true)
    public MovieDto getMovieById(UUID movieId) {
        log.debug("Fetching movie by id: {}", movieId);
        Movie movie = movieRepository.findById(movieId)
                .orElseThrow(() -> new ResourceNotFoundException("Movie not found with id: " + movieId));
        return toDto(movie);
    }

    @Override
    @Transactional
    public MovieDto createMovie(MovieCreateRequest request) {
        log.info("Creating movie with title: {}", request.getTitle());

        Map<String, Object> metadata = request.getMetadata() != null ? request.getMetadata() : new java.util.HashMap<>();

        Movie movie = Movie.builder()
                .title(request.getTitle().trim())
                .description(request.getDescription())
                .language(request.getLanguage().trim())
                .genres(request.getGenres())
                .durationMinutes(request.getDurationMinutes())
                .releaseDate(request.getReleaseDate())
                .posterReference(request.getPosterReference())
                .tmdbId(request.getTmdbId())
                .posterPath(request.getPosterPath())
                .backdropPath(request.getBackdropPath())
                .metadata(metadata)
                .status(MovieStatus.ACTIVE)
                .cities(request.getCities() != null ? request.getCities() : new ArrayList<>())
                .build();

        Movie saved = movieRepository.save(movie);
        log.info("Movie created successfully with id: {}", saved.getMovieId());
        return toDto(saved);
    }

    @Override
    @Transactional
    public MovieDto updateMovie(UUID movieId, MovieCreateRequest request) {
        log.info("Updating movie with id: {}", movieId);

        Movie movie = movieRepository.findById(movieId)
                .orElseThrow(() -> new ResourceNotFoundException("Movie not found with id: " + movieId));

        movie.setTitle(request.getTitle().trim());
        movie.setDescription(request.getDescription());
        movie.setLanguage(request.getLanguage().trim());
        movie.setGenres(request.getGenres());
        movie.setDurationMinutes(request.getDurationMinutes());
        movie.setReleaseDate(request.getReleaseDate());
        movie.setPosterReference(request.getPosterReference());
        if (request.getTmdbId() != null) {
            movie.setTmdbId(request.getTmdbId());
        }
        if (request.getPosterPath() != null) {
            movie.setPosterPath(request.getPosterPath());
        }
        if (request.getBackdropPath() != null) {
            movie.setBackdropPath(request.getBackdropPath());
        }
        if (request.getMetadata() != null) {
            movie.setMetadata(request.getMetadata());
        }
        if (request.getCities() != null) {
            movie.setCities(request.getCities());
        }

        Movie updated = movieRepository.save(movie);
        log.info("Movie updated successfully with id: {}", updated.getMovieId());
        return toDto(updated);
    }

    @Override
    @Transactional
    public MovieDto updateMovieCities(UUID movieId, List<String> cities) {
        log.info("Updating cities for movie id {}: {}", movieId, cities);
        Movie movie = movieRepository.findById(movieId)
                .orElseThrow(() -> new ResourceNotFoundException("Movie not found with id: " + movieId));
        movie.setCities(cities != null ? new ArrayList<>(cities) : new ArrayList<>());
        Movie saved = movieRepository.save(movie);
        return toDto(saved);
    }

    @Override
    @Transactional
    public void deleteMovie(UUID movieId) {
        log.info("Deactivating (soft-deleting) movie with id: {}", movieId);

        Movie movie = movieRepository.findById(movieId)
                .orElseThrow(() -> new ResourceNotFoundException("Movie not found with id: " + movieId));

        movie.setStatus(MovieStatus.INACTIVE);
        movieRepository.save(movie);
        log.info("Movie deactivated successfully with id: {}", movieId);
    }

    private MovieDto toDto(Movie movie) {
        String posterUrl = null;
        if (movie.getPosterPath() != null && !movie.getPosterPath().isBlank()) {
            posterUrl = tmdbProperties.buildPosterUrl(movie.getPosterPath(), "w500");
        } else if (movie.getPosterReference() != null && !movie.getPosterReference().isBlank()) {
            posterUrl = movie.getPosterReference();
        }

        String backdropUrl = null;
        if (movie.getBackdropPath() != null && !movie.getBackdropPath().isBlank()) {
            backdropUrl = tmdbProperties.buildBackdropUrl(movie.getBackdropPath(), "original");
        }

        return MovieDto.builder()
                .movieId(movie.getMovieId())
                .title(movie.getTitle())
                .description(movie.getDescription())
                .language(movie.getLanguage())
                .genres(movie.getGenres())
                .durationMinutes(movie.getDurationMinutes())
                .releaseDate(movie.getReleaseDate())
                .posterReference(posterUrl != null ? posterUrl : movie.getPosterReference())
                .tmdbId(movie.getTmdbId())
                .posterPath(movie.getPosterPath())
                .backdropPath(movie.getBackdropPath())
                .posterUrl(posterUrl)
                .backdropUrl(backdropUrl)
                .lastSyncedAt(movie.getLastSyncedAt())
                .status(movie.getStatus() != null ? movie.getStatus().name() : null)
                .metadata(movie.getMetadata() != null ? movie.getMetadata() : java.util.Collections.emptyMap())
                .cities(movie.getCities() != null ? movie.getCities() : java.util.Collections.emptyList())
                .build();
    }
}
