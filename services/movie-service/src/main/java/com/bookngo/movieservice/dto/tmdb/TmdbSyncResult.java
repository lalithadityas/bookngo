package com.bookngo.movieservice.dto.tmdb;

import java.time.OffsetDateTime;
import java.util.ArrayList;
import java.util.List;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class TmdbSyncResult {

    private boolean success;
    private int fetchedCount;
    private int insertedCount;
    private int updatedCount;
    private int failedCount;
    private OffsetDateTime syncedAt;
    private long durationMs;

    @Builder.Default
    private List<String> details = new ArrayList<>();
}

