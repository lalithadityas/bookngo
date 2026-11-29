package com.bookngo.movieservice.controller;

import java.util.UUID;

import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import com.bookngo.movieservice.dto.MovieCreateRequest;
import com.bookngo.movieservice.dto.MovieDto;
import com.bookngo.movieservice.dto.MoviePageResponse;
import com.bookngo.movieservice.dto.tmdb.TmdbMovieDetailsDto;
import com.bookngo.movieservice.dto.tmdb.TmdbPagedResponse;
import com.bookngo.movieservice.dto.tmdb.TmdbSyncResult;
import com.bookngo.movieservice.service.MovieService;
import com.bookngo.movieservice.service.TmdbClient;
import com.bookngo.movieservice.service.TmdbSyncService;

import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;

@RestController
@RequestMapping("/api/v1/movies")
@RequiredArgsConstructor
public class MovieController {

    private final MovieService movieService;
    private final TmdbSyncService tmdbSyncService;
    private final TmdbClient tmdbClient;

    @GetMapping
    public ResponseEntity<MoviePageResponse> listMovies(
            @RequestParam(required = false) java.util.List<UUID> ids,
            @RequestParam(required = false) String title,
            @RequestParam(required = false) String language,
            @RequestParam(required = false) String genre,
            @RequestParam(required = false, defaultValue = "ACTIVE") String status,
            @RequestParam(required = false) String city,
            @RequestParam(defaultValue = "0") int page,
            @RequestParam(defaultValue = "1000") int size) {
        MoviePageResponse response = movieService.listMovies(ids, title, language, genre, status, city, page, size);
        return ResponseEntity.ok(response);
    }

    @GetMapping("/{movieId}")
    public ResponseEntity<MovieDto> getMovieById(@PathVariable UUID movieId) {
        MovieDto movie = movieService.getMovieById(movieId);
        return ResponseEntity.ok(movie);
    }

    @PostMapping
    public ResponseEntity<MovieDto> createMovie(@Valid @RequestBody MovieCreateRequest request) {
        MovieDto createdMovie = movieService.createMovie(request);
        return ResponseEntity.status(HttpStatus.CREATED).body(createdMovie);
    }

    @PutMapping("/{movieId}")
    public ResponseEntity<MovieDto> updateMovie(
            @PathVariable UUID movieId,
            @Valid @RequestBody MovieCreateRequest request) {
        MovieDto updatedMovie = movieService.updateMovie(movieId, request);
        return ResponseEntity.ok(updatedMovie);
    }

    @DeleteMapping("/{movieId}")
    public ResponseEntity<Void> deleteMovie(@PathVariable UUID movieId) {
        movieService.deleteMovie(movieId);
        return ResponseEntity.noContent().build();
    }

    @PostMapping({"/sync", "/tmdb/sync"})
    public ResponseEntity<TmdbSyncResult> syncTmdbMovies(
            @RequestParam(required = false) String region,
            @RequestParam(required = false) Integer pages,
            @RequestParam(required = false) String city) {
        TmdbSyncResult result = tmdbSyncService.syncMovies(region, pages, city);
        return ResponseEntity.ok(result);
    }

    @PostMapping("/tmdb/import/{tmdbId}")
    public ResponseEntity<MovieDto> importTmdbMovie(
            @PathVariable Long tmdbId,
            @RequestParam(required = false) java.util.List<String> cities) {
        MovieDto importedMovie = tmdbSyncService.importMovieByTmdbId(tmdbId, cities);
        return ResponseEntity.status(HttpStatus.CREATED).body(importedMovie);
    }

    @PutMapping("/{movieId}/cities")
    public ResponseEntity<MovieDto> updateMovieCities(
            @PathVariable UUID movieId,
            @RequestBody java.util.Map<String, java.util.List<String>> request) {
        java.util.List<String> cities = request != null ? request.get("cities") : java.util.List.of();
        MovieDto updated = movieService.updateMovieCities(movieId, cities);
        return ResponseEntity.ok(updated);
    }

    @GetMapping("/tmdb/now-playing")
    public ResponseEntity<TmdbPagedResponse> getTmdbNowPlaying(
            @RequestParam(required = false) String region,
            @RequestParam(defaultValue = "1") int page) {
        TmdbPagedResponse response = tmdbClient.getNowPlaying(region, page);
        return ResponseEntity.ok(response);
    }

    @GetMapping("/tmdb/popular")
    public ResponseEntity<TmdbPagedResponse> getTmdbPopular(
            @RequestParam(defaultValue = "1") int page) {
        TmdbPagedResponse response = tmdbClient.getPopular(page);
        return ResponseEntity.ok(response);
    }

    @GetMapping("/tmdb/search")
    public ResponseEntity<TmdbPagedResponse> searchTmdbMovies(
            @RequestParam String query,
            @RequestParam(defaultValue = "1") int page) {
        TmdbPagedResponse response = tmdbClient.searchMovies(query, page);
        return ResponseEntity.ok(response);
    }

    @GetMapping("/tmdb/{tmdbId}")
    public ResponseEntity<TmdbMovieDetailsDto> getTmdbMovieDetails(@PathVariable Long tmdbId) {
        return tmdbClient.getMovieDetails(tmdbId)
                .map(ResponseEntity::ok)
                .orElse(ResponseEntity.notFound().build());
    }
}
