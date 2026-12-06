package com.bookngo.movieservice.service;

import java.util.Optional;

import org.springframework.http.HttpHeaders;
import org.springframework.http.MediaType;
import org.springframework.stereotype.Component;
import org.springframework.web.client.RestClient;

import com.bookngo.movieservice.config.TmdbProperties;
import com.bookngo.movieservice.dto.tmdb.TmdbMovieDetailsDto;
import com.bookngo.movieservice.dto.tmdb.TmdbPagedResponse;

import lombok.extern.slf4j.Slf4j;

@Component
@Slf4j
public class TmdbClient {

    private final TmdbProperties tmdbProperties;
    private final RestClient restClient;

    public TmdbClient(TmdbProperties tmdbProperties) {
        this.tmdbProperties = tmdbProperties;
        this.restClient = RestClient.builder()
                .baseUrl(tmdbProperties.getApi().getBaseUrl())
                .defaultHeader(HttpHeaders.ACCEPT, MediaType.APPLICATION_JSON_VALUE)
                .build();
    }

    private String getAuthHeader() {
        String token = tmdbProperties.getApi().getReadAccessToken();
        if (token == null || token.isBlank()) {
            throw new IllegalStateException("TMDB API Read Access Token is not configured. Please set TMDB_API_READ_ACCESS_TOKEN.");
        }
        return "Bearer " + token.trim();
    }

    public TmdbPagedResponse getNowPlaying(String region, int page) {
        log.debug("Fetching TMDB now playing movies for region: {}, page: {}", region, page);
        String targetRegion = (region != null && !region.isBlank()) ? region.trim() : tmdbProperties.getSync().getRegion();
        int targetPage = Math.max(1, page);

        return restClient.get()
                .uri(uriBuilder -> uriBuilder
                        .path("/movie/now_playing")
                        .queryParam("region", targetRegion)
                        .queryParam("page", targetPage)
                        .build())
                .header(HttpHeaders.AUTHORIZATION, getAuthHeader())
                .retrieve()
                .body(TmdbPagedResponse.class);
    }

    public TmdbPagedResponse discoverTheatricalMovies(String region, String originalLanguage, int page) {
        log.debug("Discovering TMDB theatrical movies for region: {}, language: {}, page: {}", region, originalLanguage, page);
        String targetRegion = (region != null && !region.isBlank()) ? region.trim() : tmdbProperties.getSync().getRegion();
        int targetPage = Math.max(1, page);

        return restClient.get()
                .uri(uriBuilder -> uriBuilder
                        .path("/discover/movie")
                        .queryParam("region", targetRegion)
                        .queryParam("with_release_type", "2|3")
                        .queryParam("with_original_language", originalLanguage)
                        .queryParam("sort_by", "popularity.desc")
                        .queryParam("page", targetPage)
                        .build())
                .header(HttpHeaders.AUTHORIZATION, getAuthHeader())
                .retrieve()
                .body(TmdbPagedResponse.class);
    }

    public TmdbPagedResponse getTrendingMoviesWeek(int page) {
        log.debug("Fetching TMDB trending movies of the week for page: {}", page);
        int targetPage = Math.max(1, page);

        return restClient.get()
                .uri(uriBuilder -> uriBuilder
                        .path("/trending/movie/week")
                        .queryParam("page", targetPage)
                        .build())
                .header(HttpHeaders.AUTHORIZATION, getAuthHeader())
                .retrieve()
                .body(TmdbPagedResponse.class);
    }

    public TmdbPagedResponse discoverIndianMovies(java.time.LocalDate startDate, java.time.LocalDate endDate, int page) {
        log.debug("Discovering TMDB Indian movies (with_origin_country=IN) from {} to {}, page: {}", startDate, endDate, page);
        int targetPage = Math.max(1, page);

        return restClient.get()
                .uri(uriBuilder -> {
                    var builder = uriBuilder
                            .path("/discover/movie")
                            .queryParam("with_origin_country", "IN")
                            .queryParam("sort_by", "popularity.desc")
                            .queryParam("page", targetPage);
                    if (startDate != null) {
                        builder.queryParam("release_date.gte", startDate.toString());
                    }
                    if (endDate != null) {
                        builder.queryParam("release_date.lte", endDate.toString());
                    }
                    return builder.build();
                })
                .header(HttpHeaders.AUTHORIZATION, getAuthHeader())
                .retrieve()
                .body(TmdbPagedResponse.class);
    }

    public TmdbPagedResponse getPopular(int page) {
        log.debug("Fetching TMDB popular movies for page: {}", page);
        int targetPage = Math.max(1, page);

        return restClient.get()
                .uri(uriBuilder -> uriBuilder
                        .path("/movie/popular")
                        .queryParam("page", targetPage)
                        .build())
                .header(HttpHeaders.AUTHORIZATION, getAuthHeader())
                .retrieve()
                .body(TmdbPagedResponse.class);
    }

    public TmdbPagedResponse searchMovies(String query, int page) {
        log.debug("Searching TMDB movies with query: {}, page: {}", query, page);
        int targetPage = Math.max(1, page);

        return restClient.get()
                .uri(uriBuilder -> uriBuilder
                        .path("/search/movie")
                        .queryParam("query", query)
                        .queryParam("page", targetPage)
                        .build())
                .header(HttpHeaders.AUTHORIZATION, getAuthHeader())
                .retrieve()
                .body(TmdbPagedResponse.class);
    }

    public Optional<TmdbMovieDetailsDto> getMovieDetails(Long tmdbId) {
        log.debug("Fetching TMDB movie details for tmdbId: {}", tmdbId);
        if (tmdbId == null) {
            return Optional.empty();
        }

        try {
            TmdbMovieDetailsDto details = restClient.get()
                    .uri("/movie/{tmdbId}?language=en-US", tmdbId)
                    .header(HttpHeaders.AUTHORIZATION, getAuthHeader())
                    .retrieve()
                    .body(TmdbMovieDetailsDto.class);
            return Optional.ofNullable(details);
        } catch (Exception e) {
            log.warn("Failed to fetch TMDB movie details for tmdbId {}: {}", tmdbId, e.getMessage());
            return Optional.empty();
        }
    }
}

