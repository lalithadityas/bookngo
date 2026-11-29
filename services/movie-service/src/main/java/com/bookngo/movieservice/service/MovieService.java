package com.bookngo.movieservice.service;

import java.util.UUID;

import com.bookngo.movieservice.dto.MovieCreateRequest;
import com.bookngo.movieservice.dto.MovieDto;
import com.bookngo.movieservice.dto.MoviePageResponse;

public interface MovieService {

    MoviePageResponse listMovies(java.util.List<UUID> ids, String title, String language, String genre, String status, String city, int page, int size);

    default MoviePageResponse listMovies(java.util.List<UUID> ids, String title, String language, String genre, String status, int page, int size) {
        return listMovies(ids, title, language, genre, status, null, page, size);
    }

    default MoviePageResponse listMovies(String title, String language, String genre, String status, int page, int size) {
        return listMovies(null, title, language, genre, status, page, size);
    }

    MovieDto getMovieById(UUID movieId);

    MovieDto createMovie(MovieCreateRequest request);

    MovieDto updateMovie(UUID movieId, MovieCreateRequest request);

    MovieDto updateMovieCities(UUID movieId, java.util.List<String> cities);

    void deleteMovie(UUID movieId);
}
