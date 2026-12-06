package com.bookngo.movieservice.repository;

import java.util.ArrayList;
import java.util.List;
import java.util.UUID;

import org.springframework.data.jpa.domain.Specification;

import com.bookngo.movieservice.entity.Movie;
import com.bookngo.movieservice.entity.MovieStatus;

import jakarta.persistence.criteria.Predicate;

public class MovieSpecification {

    private MovieSpecification() {
    }

    public static Specification<Movie> filterBy(String title, String language, String genre, String status) {
        return filterBy(null, title, language, genre, status, null);
    }

    public static Specification<Movie> filterBy(List<UUID> ids, String title, String language, String genre, String status) {
        return filterBy(ids, title, language, genre, status, null);
    }

    public static Specification<Movie> filterBy(List<UUID> ids, String title, String language, String genre, String status, String city) {
        return (root, query, cb) -> {
            List<Predicate> predicates = new ArrayList<>();

            if (ids != null) {
                if (ids.isEmpty()) {
                    predicates.add(cb.disjunction());
                } else {
                    predicates.add(root.get("movieId").in(ids));
                }
            }

            if (title != null && !title.trim().isEmpty()) {
                predicates.add(cb.like(cb.lower(root.get("title")), "%" + title.trim().toLowerCase() + "%"));
            }

            if (language != null && !language.trim().isEmpty()) {
                predicates.add(cb.equal(cb.lower(root.get("language")), language.trim().toLowerCase()));
            }

            // Status filter: defaults to ACTIVE if not supplied or blank; ALL returns all statuses
            if (status != null && "ALL".equalsIgnoreCase(status.trim())) {
                // No status predicate needed: match all movies
            } else if (status != null && !status.trim().isEmpty()) {
                try {
                    MovieStatus movieStatus = MovieStatus.valueOf(status.trim().toUpperCase());
                    predicates.add(cb.equal(root.get("status"), movieStatus));
                } catch (IllegalArgumentException e) {
                    // If invalid status is passed, match nothing
                    predicates.add(cb.disjunction());
                }
            } else {
                predicates.add(cb.equal(root.get("status"), MovieStatus.ACTIVE));
            }

            return cb.and(predicates.toArray(new Predicate[0]));
        };
    }
}
