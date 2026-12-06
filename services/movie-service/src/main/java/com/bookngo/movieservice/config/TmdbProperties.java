package com.bookngo.movieservice.config;

import org.springframework.boot.context.properties.ConfigurationProperties;
import org.springframework.context.annotation.Configuration;

import lombok.Data;

@Configuration
@ConfigurationProperties(prefix = "tmdb")
@Data
public class TmdbProperties {

    private Api api = new Api();
    private Sync sync = new Sync();

    @Data
    public static class Api {
        private String baseUrl = "https://api.themoviedb.org/3";
        private String imageBaseUrl = "https://image.tmdb.org/t/p";
        private String readAccessToken;
    }

    @Data
    public static class Sync {
        private boolean enabled = true;
        private String cron = "0 0 3 * * *"; // Daily at 3:00 AM
        private String region = "IN";
        private int defaultPages = 2;
    }

    public String buildPosterUrl(String posterPath, String size) {
        if (posterPath == null || posterPath.isBlank()) {
            return null;
        }
        String cleanPath = posterPath.startsWith("/") ? posterPath : "/" + posterPath;
        String cleanSize = (size == null || size.isBlank()) ? "w500" : size;
        return api.getImageBaseUrl() + "/" + cleanSize + cleanPath;
    }

    public String buildBackdropUrl(String backdropPath, String size) {
        if (backdropPath == null || backdropPath.isBlank()) {
            return null;
        }
        String cleanPath = backdropPath.startsWith("/") ? backdropPath : "/" + backdropPath;
        String cleanSize = (size == null || size.isBlank()) ? "original" : size;
        return api.getImageBaseUrl() + "/" + cleanSize + cleanPath;
    }
}

