package com.bookngo.movieservice.service.impl;

import java.time.LocalDate;
import java.time.OffsetDateTime;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;

import org.springframework.scheduling.annotation.Scheduled;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.bookngo.movieservice.config.TmdbProperties;
import com.bookngo.movieservice.dto.MovieDto;
import com.bookngo.movieservice.dto.tmdb.TmdbGenreDto;
import com.bookngo.movieservice.dto.tmdb.TmdbMovieDetailsDto;
import com.bookngo.movieservice.dto.tmdb.TmdbMovieDto;
import com.bookngo.movieservice.dto.tmdb.TmdbPagedResponse;
import com.bookngo.movieservice.dto.tmdb.TmdbSyncResult;
import com.bookngo.movieservice.entity.Movie;
import com.bookngo.movieservice.entity.MovieStatus;
import com.bookngo.movieservice.exception.ResourceNotFoundException;
import com.bookngo.movieservice.repository.MovieRepository;
import com.bookngo.movieservice.service.MovieService;
import com.bookngo.movieservice.service.TmdbClient;
import com.bookngo.movieservice.service.TmdbSyncService;

import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;

@Service
@RequiredArgsConstructor
@Slf4j
public class TmdbSyncServiceImpl implements TmdbSyncService {

    private final TmdbClient tmdbClient;
    private final MovieRepository movieRepository;
    private final MovieService movieService;
    private final TmdbProperties tmdbProperties;

    public static final java.util.Set<String> SUPPORTED_ORIGINAL_LANGUAGES = java.util.Set.of("te", "kn", "hi", "ml", "ta", "en");

    public static final Map<String, List<String>> CITY_LANGUAGE_MAP = Map.of(
            "vijayawada", List.of("te", "hi", "en"),
            "hyderabad", List.of("te", "hi", "en"),
            "bengaluru", List.of("kn", "te", "ta", "hi", "en"),
            "bangalore", List.of("kn", "te", "ta", "hi", "en")
    );

    private static final Map<String, String> LANGUAGE_MAP = Map.ofEntries(
            Map.entry("te", "Telugu"),
            Map.entry("hi", "Hindi"),
            Map.entry("en", "English"),
            Map.entry("ta", "Tamil"),
            Map.entry("ml", "Malayalam"),
            Map.entry("kn", "Kannada"),
            Map.entry("mr", "Marathi"),
            Map.entry("bn", "Bengali"),
            Map.entry("pa", "Punjabi"),
            Map.entry("es", "Spanish"),
            Map.entry("fr", "French"),
            Map.entry("de", "German"),
            Map.entry("ja", "Japanese"),
            Map.entry("ko", "Korean"),
            Map.entry("zh", "Chinese")
    );

    private static final Map<Integer, String> GENRE_ID_MAP = Map.ofEntries(
            Map.entry(28, "Action"),
            Map.entry(12, "Adventure"),
            Map.entry(16, "Animation"),
            Map.entry(35, "Comedy"),
            Map.entry(80, "Crime"),
            Map.entry(99, "Documentary"),
            Map.entry(18, "Drama"),
            Map.entry(10751, "Family"),
            Map.entry(14, "Fantasy"),
            Map.entry(36, "History"),
            Map.entry(27, "Horror"),
            Map.entry(10402, "Music"),
            Map.entry(9648, "Mystery"),
            Map.entry(10749, "Romance"),
            Map.entry(878, "Science Fiction"),
            Map.entry(10770, "TV Movie"),
            Map.entry(53, "Thriller"),
            Map.entry(10752, "War"),
            Map.entry(37, "Western")
    );

    @Override
    @Transactional
    public TmdbSyncResult syncMovies(String region, Integer pages) {
        return syncMovies(region, pages, null);
    }

    @Override
    @Transactional
    public TmdbSyncResult syncMovies(String region, Integer pages, String city) {
        long startTime = System.currentTimeMillis();
        String targetRegion = (region != null && !region.isBlank()) ? region.trim() : tmdbProperties.getSync().getRegion();
        int maxPages = (pages != null && pages > 0) ? pages : tmdbProperties.getSync().getDefaultPages();

        log.info("Starting TMDB movie catalog synchronization. Region: {}, Pages: {}, City: {}", targetRegion, maxPages, city);

        Map<Long, TmdbMovieDto> uniqueMovies = new LinkedHashMap<>();

        // If a specific city is selected, target that city's regional theatrical release languages
        if (city != null && !city.isBlank()) {
            String normCity = city.trim().toLowerCase();
            List<String> targetLanguages = CITY_LANGUAGE_MAP.getOrDefault(normCity, List.of("te", "kn", "hi", "en"));
            for (String lang : targetLanguages) {
                for (int p = 1; p <= maxPages; p++) {
                    try {
                        TmdbPagedResponse response = tmdbClient.discoverTheatricalMovies(targetRegion, lang, p);
                        if (response != null && response.getResults() != null) {
                            for (TmdbMovieDto movie : response.getResults()) {
                                if (movie.getId() != null) {
                                    uniqueMovies.put(movie.getId(), movie);
                                }
                            }
                        }
                    } catch (Exception e) {
                        log.warn("Failed to discover TMDB theatrical movies for language '{}', page {}: {}", lang, p, e.getMessage());
                    }
                }
            }
        } else {
            // BookMyShow Model: Ingest Indian regional films (with_origin_country=IN) + Global Trending Hits + Now Playing
            LocalDate endDate = LocalDate.now().plusMonths(2);
            LocalDate startDate = LocalDate.now().minusMonths(4);

            // 1. Indian & Regional Releases (with_origin_country=IN)
            for (int p = 1; p <= maxPages; p++) {
                try {
                    TmdbPagedResponse response = tmdbClient.discoverIndianMovies(startDate, endDate, p);
                    if (response != null && response.getResults() != null) {
                        for (TmdbMovieDto movie : response.getResults()) {
                            if (movie.getId() != null) {
                                String lang = movie.getOriginalLanguage();
                                if (lang != null && SUPPORTED_ORIGINAL_LANGUAGES.contains(lang.toLowerCase().trim())) {
                                    uniqueMovies.put(movie.getId(), movie);
                                }
                            }
                        }
                    }
                } catch (Exception e) {
                    log.debug("discoverIndianMovies not available or failed: {}", e.getMessage());
                }
            }

            // 2. Global & Hollywood Hits (trending/movie/week)
            for (int p = 1; p <= maxPages; p++) {
                try {
                    TmdbPagedResponse response = tmdbClient.getTrendingMoviesWeek(p);
                    if (response != null && response.getResults() != null) {
                        for (TmdbMovieDto movie : response.getResults()) {
                            if (movie.getId() != null) {
                                uniqueMovies.put(movie.getId(), movie);
                            }
                        }
                    }
                } catch (Exception e) {
                    log.debug("getTrendingMoviesWeek not available or failed: {}", e.getMessage());
                }
            }

            // 3. Theatrical Now Playing
            for (int p = 1; p <= maxPages; p++) {
                try {
                    TmdbPagedResponse response = tmdbClient.getNowPlaying(targetRegion, p);
                    if (response != null && response.getResults() != null) {
                        for (TmdbMovieDto movie : response.getResults()) {
                            if (movie.getId() != null) {
                                String lang = movie.getOriginalLanguage();
                                if (lang != null && SUPPORTED_ORIGINAL_LANGUAGES.contains(lang.toLowerCase().trim())) {
                                    uniqueMovies.put(movie.getId(), movie);
                                } else {
                                    log.debug("Skipping movie '{}' (TMDB ID: {}) due to unsupported language '{}'",
                                            movie.getTitle(), movie.getId(), lang);
                                }
                            }
                        }
                    }
                } catch (Exception e) {
                    log.warn("Failed to fetch TMDB now-playing page {}: {}", p, e.getMessage());
                }
            }
        }

        int fetchedCount = uniqueMovies.size();
        int insertedCount = 0;
        int updatedCount = 0;
        int failedCount = 0;
        List<String> details = new ArrayList<>();

        for (TmdbMovieDto tmdbMovie : uniqueMovies.values()) {
            try {
                boolean isNew = processMovie(tmdbMovie);
                if (isNew) {
                    insertedCount++;
                    details.add(String.format("Inserted: %s (TMDB ID: %d)", tmdbMovie.getTitle(), tmdbMovie.getId()));
                } else {
                    updatedCount++;
                    details.add(String.format("Updated: %s (TMDB ID: %d)", tmdbMovie.getTitle(), tmdbMovie.getId()));
                }
            } catch (Exception e) {
                failedCount++;
                log.error("Failed to sync movie '{}' (TMDB ID: {}): {}", tmdbMovie.getTitle(), tmdbMovie.getId(), e.getMessage());
                details.add(String.format("Failed: %s (TMDB ID: %d): %s", tmdbMovie.getTitle(), tmdbMovie.getId(), e.getMessage()));
            }
        }

        long duration = System.currentTimeMillis() - startTime;
        log.info("TMDB synchronization finished in {} ms. Fetched: {}, Inserted: {}, Updated: {}, Failed: {}",
                duration, fetchedCount, insertedCount, updatedCount, failedCount);

        return TmdbSyncResult.builder()
                .success(failedCount == 0 || (insertedCount + updatedCount > 0))
                .fetchedCount(fetchedCount)
                .insertedCount(insertedCount)
                .updatedCount(updatedCount)
                .failedCount(failedCount)
                .syncedAt(OffsetDateTime.now())
                .durationMs(duration)
                .details(details)
                .build();
    }

    @Override
    @Transactional
    public MovieDto importMovieByTmdbId(Long tmdbId) {
        return importMovieByTmdbId(tmdbId, null);
    }

    @Override
    @Transactional
    public MovieDto importMovieByTmdbId(Long tmdbId, List<String> cities) {
        if (tmdbId == null) {
            throw new IllegalArgumentException("TMDB ID cannot be null");
        }

        log.info("Importing specific movie from TMDB with ID: {}, cities: {}", tmdbId, cities);
        TmdbMovieDetailsDto details = tmdbClient.getMovieDetails(tmdbId)
                .orElseThrow(() -> new ResourceNotFoundException("Movie not found on TMDB with id: " + tmdbId));

        TmdbMovieDto summary = TmdbMovieDto.builder()
                .id(details.getId())
                .title(details.getTitle())
                .overview(details.getOverview())
                .releaseDate(details.getReleaseDate())
                .posterPath(details.getPosterPath())
                .backdropPath(details.getBackdropPath())
                .originalLanguage(details.getOriginalLanguage())
                .voteAverage(details.getVoteAverage())
                .voteCount(details.getVoteCount())
                .build();

        processMovie(summary, details, cities);

        Movie movie = movieRepository.findByTmdbId(tmdbId)
                .orElseThrow(() -> new IllegalStateException("Failed to retrieve imported movie with TMDB ID: " + tmdbId));

        return movieService.getMovieById(movie.getMovieId());
    }

    @Override
    @Scheduled(cron = "${tmdb.sync.cron:0 0 3 * * *}")
    public void scheduledSync() {
        if (!tmdbProperties.getSync().isEnabled()) {
            log.info("Scheduled TMDB sync is disabled in configuration.");
            return;
        }

        String token = tmdbProperties.getApi().getReadAccessToken();
        if (token == null || token.isBlank()) {
            log.warn("Scheduled TMDB sync skipped: TMDB_API_READ_ACCESS_TOKEN is not configured.");
            return;
        }

        log.info("Triggering scheduled daily TMDB movie synchronization...");
        try {
            syncMovies(null, null);
        } catch (Exception e) {
            log.error("Scheduled TMDB sync failed: {}", e.getMessage(), e);
        }
    }

    /**
     * Process a single TMDB movie: insert if new, update if exists.
     * Returns true if newly inserted, false if updated.
     */
    private boolean processMovie(TmdbMovieDto tmdbMovie) {
        return processMovie(tmdbMovie, null, null);
    }

    private boolean processMovie(TmdbMovieDto tmdbMovie, TmdbMovieDetailsDto preloadedDetails) {
        return processMovie(tmdbMovie, preloadedDetails, null);
    }

    private boolean processMovie(TmdbMovieDto tmdbMovie, TmdbMovieDetailsDto preloadedDetails, List<String> cities) {
        Long tmdbId = tmdbMovie.getId();
        LocalDate releaseDate = parseReleaseDate(tmdbMovie.getReleaseDate());

        // 1. Search existing by TMDB ID
        Optional<Movie> existingOpt = movieRepository.findByTmdbId(tmdbId);

        // 2. If not found by TMDB ID, search by title + release date to link manually added movies
        if (existingOpt.isEmpty() && releaseDate != null && tmdbMovie.getTitle() != null) {
            existingOpt = movieRepository.findFirstByTitleIgnoreCaseAndReleaseDate(tmdbMovie.getTitle().trim(), releaseDate);
        }

        OffsetDateTime now = OffsetDateTime.now();

        if (existingOpt.isPresent()) {
            Movie movie = existingOpt.get();
            log.debug("Updating existing movie: {} (BookNGo ID: {}, TMDB ID: {})", movie.getTitle(), movie.getMovieId(), tmdbId);

            movie.setTmdbId(tmdbId);
            if (tmdbMovie.getPosterPath() != null && !tmdbMovie.getPosterPath().isBlank()) {
                movie.setPosterPath(tmdbMovie.getPosterPath());
                movie.setPosterReference(tmdbProperties.buildPosterUrl(tmdbMovie.getPosterPath(), "w500"));
            }
            if (tmdbMovie.getBackdropPath() != null && !tmdbMovie.getBackdropPath().isBlank()) {
                movie.setBackdropPath(tmdbMovie.getBackdropPath());
            }
            if ((movie.getDescription() == null || movie.getDescription().isBlank()) && tmdbMovie.getOverview() != null) {
                movie.setDescription(tmdbMovie.getOverview());
            }

            if (cities != null && !cities.isEmpty()) {
                List<String> current = movie.getCities() != null ? new ArrayList<>(movie.getCities()) : new ArrayList<>();
                for (String c : cities) {
                    if (c != null && !c.isBlank() && !current.contains(c.trim())) {
                        current.add(c.trim());
                    }
                }
                movie.setCities(current);
            }

            Map<String, Object> meta = movie.getMetadata() != null ? movie.getMetadata() : new HashMap<>();
            if (tmdbMovie.getVoteAverage() != null) meta.put("tmdbVoteAverage", tmdbMovie.getVoteAverage());
            if (tmdbMovie.getVoteCount() != null) meta.put("tmdbVoteCount", tmdbMovie.getVoteCount());
            if (tmdbMovie.getPopularity() != null) meta.put("tmdbPopularity", tmdbMovie.getPopularity());
            movie.setMetadata(meta);

            movie.setLastSyncedAt(now);
            movieRepository.save(movie);
            return false;
        }

        // 3. New movie insertion
        log.debug("Inserting new movie from TMDB: {} (TMDB ID: {})", tmdbMovie.getTitle(), tmdbId);

        TmdbMovieDetailsDto details = preloadedDetails;
        if (details == null) {
            details = tmdbClient.getMovieDetails(tmdbId).orElse(null);
        }

        Integer durationMinutes = 120; // safe default
        List<String> genres = new ArrayList<>();

        if (details != null) {
            if (details.getRuntime() != null && details.getRuntime() > 0) {
                durationMinutes = details.getRuntime();
            }
            if (details.getGenres() != null && !details.getGenres().isEmpty()) {
                genres = details.getGenres().stream().map(TmdbGenreDto::getName).toList();
            }
        }

        if (genres.isEmpty() && tmdbMovie.getGenreIds() != null && !tmdbMovie.getGenreIds().isEmpty()) {
            genres = tmdbMovie.getGenreIds().stream()
                    .map(id -> GENRE_ID_MAP.getOrDefault(id, "Drama"))
                    .distinct()
                    .toList();
        }

        if (genres.isEmpty()) {
            genres = List.of("Drama");
        }

        String language = mapLanguage(tmdbMovie.getOriginalLanguage());
        String posterUrl = tmdbProperties.buildPosterUrl(tmdbMovie.getPosterPath(), "w500");

        Map<String, Object> meta = new HashMap<>();
        if (tmdbMovie.getVoteAverage() != null) meta.put("tmdbVoteAverage", tmdbMovie.getVoteAverage());
        if (tmdbMovie.getVoteCount() != null) meta.put("tmdbVoteCount", tmdbMovie.getVoteCount());
        if (tmdbMovie.getPopularity() != null) meta.put("tmdbPopularity", tmdbMovie.getPopularity());
        if (details != null && details.getTagline() != null) meta.put("tagline", details.getTagline());

        Movie newMovie = Movie.builder()
                .title(tmdbMovie.getTitle() != null ? tmdbMovie.getTitle().trim() : "Untitled")
                .description(tmdbMovie.getOverview() != null ? tmdbMovie.getOverview() : "")
                .language(language)
                .genres(genres)
                .durationMinutes(durationMinutes)
                .releaseDate(releaseDate)
                .tmdbId(tmdbId)
                .posterPath(tmdbMovie.getPosterPath())
                .backdropPath(tmdbMovie.getBackdropPath())
                .posterReference(posterUrl)
                .metadata(meta)
                .cities(cities != null ? new ArrayList<>(cities) : new ArrayList<>())
                .status(MovieStatus.ACTIVE)
                .lastSyncedAt(now)
                .build();

        movieRepository.save(newMovie);
        return true;
    }

    private LocalDate parseReleaseDate(String dateStr) {
        if (dateStr == null || dateStr.isBlank()) {
            return null;
        }
        try {
            return LocalDate.parse(dateStr.trim());
        } catch (Exception e) {
            log.debug("Failed to parse release date: {}", dateStr);
            return null;
        }
    }

    private String mapLanguage(String isoCode) {
        if (isoCode == null || isoCode.isBlank()) {
            return "English";
        }
        return LANGUAGE_MAP.getOrDefault(isoCode.toLowerCase().trim(), isoCode.toUpperCase());
    }
}

