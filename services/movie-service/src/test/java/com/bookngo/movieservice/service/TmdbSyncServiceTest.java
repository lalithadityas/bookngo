package com.bookngo.movieservice.service;

import java.time.LocalDate;
import java.time.OffsetDateTime;
import java.util.List;
import java.util.Optional;
import java.util.UUID;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertTrue;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.ArgumentMatchers.eq;
import org.mockito.Mock;
import static org.mockito.Mockito.never;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.when;
import org.mockito.junit.jupiter.MockitoExtension;

import com.bookngo.movieservice.config.TmdbProperties;
import com.bookngo.movieservice.dto.MovieDto;
import com.bookngo.movieservice.dto.tmdb.TmdbGenreDto;
import com.bookngo.movieservice.dto.tmdb.TmdbMovieDetailsDto;
import com.bookngo.movieservice.dto.tmdb.TmdbMovieDto;
import com.bookngo.movieservice.dto.tmdb.TmdbPagedResponse;
import com.bookngo.movieservice.dto.tmdb.TmdbSyncResult;
import com.bookngo.movieservice.entity.Movie;
import com.bookngo.movieservice.entity.MovieStatus;
import com.bookngo.movieservice.repository.MovieRepository;
import com.bookngo.movieservice.service.impl.TmdbSyncServiceImpl;

@ExtendWith(MockitoExtension.class)
class TmdbSyncServiceTest {

    @Mock
    private TmdbClient tmdbClient;

    @Mock
    private MovieRepository movieRepository;

    @Mock
    private MovieService movieService;

    private TmdbProperties tmdbProperties;
    private TmdbSyncServiceImpl syncService;

    @BeforeEach
    void setUp() {
        tmdbProperties = new TmdbProperties();
        tmdbProperties.getApi().setReadAccessToken("test-token");
        tmdbProperties.getSync().setRegion("IN");
        tmdbProperties.getSync().setDefaultPages(1);

        syncService = new TmdbSyncServiceImpl(tmdbClient, movieRepository, movieService, tmdbProperties);
    }

    @Test
    void testSyncMovies_InsertNewMovie() {
        TmdbMovieDto tmdbMovie = TmdbMovieDto.builder()
                .id(101L)
                .title("Kalki 2898 AD")
                .overview("Mythology meets futuristic sci-fi")
                .releaseDate("2024-06-27")
                .posterPath("/kalki_poster.jpg")
                .backdropPath("/kalki_backdrop.jpg")
                .originalLanguage("te")
                .genreIds(List.of(28, 878))
                .voteAverage(7.8)
                .voteCount(500)
                .popularity(120.5)
                .build();

        TmdbPagedResponse pagedResponse = TmdbPagedResponse.builder()
                .page(1)
                .results(List.of(tmdbMovie))
                .totalPages(1)
                .totalResults(1)
                .build();

        when(tmdbClient.getNowPlaying(eq("IN"), eq(1))).thenReturn(pagedResponse);
        when(movieRepository.findByTmdbId(101L)).thenReturn(Optional.empty());
        when(movieRepository.findFirstByTitleIgnoreCaseAndReleaseDate("Kalki 2898 AD", LocalDate.of(2024, 6, 27)))
                .thenReturn(Optional.empty());

        TmdbMovieDetailsDto details = TmdbMovieDetailsDto.builder()
                .id(101L)
                .title("Kalki 2898 AD")
                .runtime(180)
                .genres(List.of(new TmdbGenreDto(28, "Action"), new TmdbGenreDto(878, "Science Fiction")))
                .build();
        when(tmdbClient.getMovieDetails(101L)).thenReturn(Optional.of(details));

        TmdbSyncResult result = syncService.syncMovies("IN", 1);

        assertTrue(result.isSuccess());
        assertEquals(1, result.getFetchedCount());
        assertEquals(1, result.getInsertedCount());
        assertEquals(0, result.getUpdatedCount());
        assertEquals(0, result.getFailedCount());

        verify(movieRepository).save(any(Movie.class));
    }

    @Test
    void testSyncMovies_UpdateExistingMovie_Deduplication() {
        TmdbMovieDto tmdbMovie = TmdbMovieDto.builder()
                .id(202L)
                .title("Devara: Part 1")
                .overview("Coastal action drama")
                .releaseDate("2024-09-27")
                .posterPath("/devara_new_poster.jpg")
                .backdropPath("/devara_new_backdrop.jpg")
                .originalLanguage("te")
                .genreIds(List.of(28, 18))
                .voteAverage(8.1)
                .voteCount(800)
                .build();

        TmdbPagedResponse pagedResponse = TmdbPagedResponse.builder()
                .page(1)
                .results(List.of(tmdbMovie))
                .build();

        when(tmdbClient.getNowPlaying(eq("IN"), eq(1))).thenReturn(pagedResponse);

        UUID existingId = UUID.randomUUID();
        Movie existingMovie = Movie.builder()
                .movieId(existingId)
                .title("Devara: Part 1")
                .language("Telugu")
                .genres(List.of("Action", "Drama"))
                .durationMinutes(178)
                .releaseDate(LocalDate.of(2024, 9, 27))
                .posterReference("https://old-poster.jpg")
                .status(MovieStatus.ACTIVE)
                .build();

        // Existing movie has no tmdbId yet, but matches title & releaseDate
        when(movieRepository.findByTmdbId(202L)).thenReturn(Optional.empty());
        when(movieRepository.findFirstByTitleIgnoreCaseAndReleaseDate("Devara: Part 1", LocalDate.of(2024, 9, 27)))
                .thenReturn(Optional.of(existingMovie));

        TmdbSyncResult result = syncService.syncMovies("IN", 1);

        assertTrue(result.isSuccess());
        assertEquals(1, result.getFetchedCount());
        assertEquals(0, result.getInsertedCount());
        assertEquals(1, result.getUpdatedCount());
        assertEquals(0, result.getFailedCount());

        // Verifying that existing movieId is preserved and tmdbId is updated
        assertEquals(202L, existingMovie.getTmdbId());
        assertEquals("/devara_new_poster.jpg", existingMovie.getPosterPath());
        assertEquals("/devara_new_backdrop.jpg", existingMovie.getBackdropPath());
        assertNotNull(existingMovie.getLastSyncedAt());
        verify(movieRepository).save(existingMovie);
    }

    @Test
    void testImportMovieByTmdbId_Success() {
        Long tmdbId = 303L;
        UUID movieId = UUID.randomUUID();

        TmdbMovieDetailsDto details = TmdbMovieDetailsDto.builder()
                .id(tmdbId)
                .title("Pushpa 2: The Rule")
                .overview("The syndicate expands")
                .runtime(195)
                .releaseDate("2024-12-05")
                .originalLanguage("te")
                .posterPath("/pushpa2.jpg")
                .backdropPath("/pushpa2_bg.jpg")
                .genres(List.of(new TmdbGenreDto(28, "Action"), new TmdbGenreDto(80, "Crime")))
                .voteAverage(8.5)
                .voteCount(1200)
                .build();

        when(tmdbClient.getMovieDetails(tmdbId)).thenReturn(Optional.of(details));
        when(movieRepository.findByTmdbId(tmdbId))
                .thenReturn(Optional.empty()) // First check in processMovie
                .thenReturn(Optional.of(Movie.builder().movieId(movieId).tmdbId(tmdbId).title("Pushpa 2: The Rule").build())); // After save

        when(movieService.getMovieById(movieId)).thenReturn(MovieDto.builder()
                .movieId(movieId)
                .tmdbId(tmdbId)
                .title("Pushpa 2: The Rule")
                .posterUrl("https://image.tmdb.org/t/p/w500/pushpa2.jpg")
                .build());

        MovieDto result = syncService.importMovieByTmdbId(tmdbId);

        assertNotNull(result);
        assertEquals(tmdbId, result.getTmdbId());
        assertEquals("Pushpa 2: The Rule", result.getTitle());
        verify(movieRepository).save(any(Movie.class));
    }

    @Test
    void testSyncMovies_FiltersUnsupportedLanguages() {
        TmdbMovieDto teluguMovie = TmdbMovieDto.builder()
                .id(501L)
                .title("Telugu Hit")
                .originalLanguage("te")
                .releaseDate("2024-05-01")
                .build();

        TmdbMovieDto koreanMovie = TmdbMovieDto.builder()
                .id(502L)
                .title("Foreign Release")
                .originalLanguage("ko")
                .releaseDate("2024-05-01")
                .build();

        TmdbMovieDto spanishMovie = TmdbMovieDto.builder()
                .id(503L)
                .title("Spanish Title")
                .originalLanguage("es")
                .releaseDate("2024-05-01")
                .build();

        TmdbMovieDto hindiMovie = TmdbMovieDto.builder()
                .id(504L)
                .title("Hindi Release")
                .originalLanguage("hi")
                .releaseDate("2024-05-01")
                .build();

        TmdbPagedResponse response = TmdbPagedResponse.builder()
                .page(1)
                .results(List.of(teluguMovie, koreanMovie, spanishMovie, hindiMovie))
                .build();

        when(tmdbClient.getNowPlaying(eq("IN"), eq(1))).thenReturn(response);
        when(movieRepository.findByTmdbId(any())).thenReturn(Optional.empty());

        TmdbSyncResult result = syncService.syncMovies("IN", 1);

        assertTrue(result.isSuccess());
        // Only telugu and hindi should be fetched and processed (2 out of 4)
        assertEquals(2, result.getFetchedCount());
        assertEquals(2, result.getInsertedCount());
    }

    @Test
    void testSyncMovies_WithCity_Bengaluru_TargetsKannadaAndRegional() {
        TmdbMovieDto kannadaMovie = TmdbMovieDto.builder()
                .id(601L)
                .title("Kantara Legend")
                .originalLanguage("kn")
                .releaseDate("2024-05-01")
                .build();

        TmdbPagedResponse knResponse = TmdbPagedResponse.builder()
                .page(1)
                .results(List.of(kannadaMovie))
                .build();

        when(tmdbClient.discoverTheatricalMovies(eq("IN"), eq("kn"), eq(1))).thenReturn(knResponse);
        when(movieRepository.findByTmdbId(601L)).thenReturn(Optional.empty());

        TmdbSyncResult result = syncService.syncMovies("IN", 1, "Bengaluru");

        assertTrue(result.isSuccess());
        verify(tmdbClient).discoverTheatricalMovies(eq("IN"), eq("kn"), eq(1));
        assertTrue(result.getFetchedCount() >= 1);
    }

    @Test
    void testSyncMovies_BookMyShowModel_IncludesIndianAndTrending() {
        TmdbMovieDto ramayana = TmdbMovieDto.builder()
                .id(701L)
                .title("Ramayana: Rise of a Legend")
                .originalLanguage("hi")
                .releaseDate("2026-11-05")
                .build();

        TmdbMovieDto doomsday = TmdbMovieDto.builder()
                .id(702L)
                .title("Avengers: Doomsday")
                .originalLanguage("en")
                .releaseDate("2026-12-16")
                .build();

        when(tmdbClient.discoverIndianMovies(any(), any(), eq(1))).thenReturn(
                TmdbPagedResponse.builder().page(1).results(List.of(ramayana)).build());
        when(tmdbClient.getTrendingMoviesWeek(eq(1))).thenReturn(
                TmdbPagedResponse.builder().page(1).results(List.of(doomsday)).build());
        when(tmdbClient.getNowPlaying(eq("IN"), eq(1))).thenReturn(
                TmdbPagedResponse.builder().page(1).results(List.of()).build());

        when(movieRepository.findByTmdbId(any())).thenReturn(Optional.empty());

        TmdbSyncResult result = syncService.syncMovies("IN", 1);

        assertTrue(result.isSuccess());
        assertEquals(2, result.getFetchedCount());
        assertEquals(2, result.getInsertedCount());
    }
}

