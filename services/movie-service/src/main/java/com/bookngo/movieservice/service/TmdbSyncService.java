package com.bookngo.movieservice.service;

import com.bookngo.movieservice.dto.MovieDto;
import com.bookngo.movieservice.dto.tmdb.TmdbSyncResult;

public interface TmdbSyncService {

    TmdbSyncResult syncMovies(String region, Integer pages);

    TmdbSyncResult syncMovies(String region, Integer pages, String city);

    MovieDto importMovieByTmdbId(Long tmdbId);

    MovieDto importMovieByTmdbId(Long tmdbId, java.util.List<String> cities);

    void scheduledSync();
}

