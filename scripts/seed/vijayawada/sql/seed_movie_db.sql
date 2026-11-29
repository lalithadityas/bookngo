-- BookNGo Vijayawada Seeder: Movie Service (movie_db)
-- Idempotent seed script
BEGIN;

INSERT INTO movies (movie_id, title, description, language, genres, duration_minutes, release_date, poster_reference, metadata, status, created_at, updated_at)
VALUES ('a1000000-0000-0000-0000-000000000001', 'Mandaadi', 'A skilled fishing community leader and former boat racer is forced back into a high-stakes traditional boat race and a rivalry with his former friend.', 'Telugu', '["Action", "Drama", "Sports"]'::jsonb, 154, '2026-09-10', NULL, '{"director": "Mathimaran Pugazhendhi", "cast": ["Soori", "Suhas", "Mahima Nambiar", "Sathyaraj"], "sourceClassification": "VERIFIED_CURRENT_SHOWTIME"}'::jsonb, 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (movie_id) DO UPDATE SET
    title = EXCLUDED.title,
    description = EXCLUDED.description,
    language = EXCLUDED.language,
    genres = EXCLUDED.genres,
    duration_minutes = EXCLUDED.duration_minutes,
    release_date = EXCLUDED.release_date,
    poster_reference = EXCLUDED.poster_reference,
    metadata = EXCLUDED.metadata,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO movies (movie_id, title, description, language, genres, duration_minutes, release_date, poster_reference, metadata, status, created_at, updated_at)
VALUES ('a1000000-0000-0000-0000-000000000002', 'Irumudi', 'An emotional action drama centering on a devout Ayyappa devotee and his deep bond and trials with his daughter.', 'Telugu', '["Action", "Drama", "Family"]'::jsonb, 145, '2026-08-21', NULL, '{"director": "Shiva Nirvana", "cast": ["Ravi Teja", "Priya Bhavani Shankar"], "sourceClassification": "VERIFIED_CURRENT_SHOWTIME"}'::jsonb, 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (movie_id) DO UPDATE SET
    title = EXCLUDED.title,
    description = EXCLUDED.description,
    language = EXCLUDED.language,
    genres = EXCLUDED.genres,
    duration_minutes = EXCLUDED.duration_minutes,
    release_date = EXCLUDED.release_date,
    poster_reference = EXCLUDED.poster_reference,
    metadata = EXCLUDED.metadata,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO movies (movie_id, title, description, language, genres, duration_minutes, release_date, poster_reference, metadata, status, created_at, updated_at)
VALUES ('a1000000-0000-0000-0000-000000000003', 'Mahendragiri Varahi', 'A YouTuber investigates mysterious deaths connected to the Mahendragiri dynasty and an ancient curse attributed to the goddess Varahi.', 'Telugu', '["Action", "Adventure", "Thriller"]'::jsonb, 154, '2026-09-10', NULL, '{"director": "Santhossh Jagarlapudi", "cast": ["Sumanth", "Aishwarya Rajesh"], "sourceClassification": "VERIFIED_CURRENT_SHOWTIME"}'::jsonb, 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (movie_id) DO UPDATE SET
    title = EXCLUDED.title,
    description = EXCLUDED.description,
    language = EXCLUDED.language,
    genres = EXCLUDED.genres,
    duration_minutes = EXCLUDED.duration_minutes,
    release_date = EXCLUDED.release_date,
    poster_reference = EXCLUDED.poster_reference,
    metadata = EXCLUDED.metadata,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO movies (movie_id, title, description, language, genres, duration_minutes, release_date, poster_reference, metadata, status, created_at, updated_at)
VALUES ('a1000000-0000-0000-0000-000000000004', 'Bethlehem Kudumba Unit', 'A vibrant romantic comedy following interpersonal relationships, community dynamics, and family reconciliations.', 'Telugu', '["Comedy", "Drama", "Romance"]'::jsonb, 155, '2026-08-21', NULL, '{"sourceClassification": "VERIFIED_CURRENT_SHOWTIME"}'::jsonb, 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (movie_id) DO UPDATE SET
    title = EXCLUDED.title,
    description = EXCLUDED.description,
    language = EXCLUDED.language,
    genres = EXCLUDED.genres,
    duration_minutes = EXCLUDED.duration_minutes,
    release_date = EXCLUDED.release_date,
    poster_reference = EXCLUDED.poster_reference,
    metadata = EXCLUDED.metadata,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO movies (movie_id, title, description, language, genres, duration_minutes, release_date, poster_reference, metadata, status, created_at, updated_at)
VALUES ('a1000000-0000-0000-0000-000000000005', 'Happy Journey', 'Seven women from diverse walks of life win a European tour that turns into a transformative voyage of self-discovery and bonding.', 'Telugu', '["Adventure", "Comedy", "Drama"]'::jsonb, 121, '2026-09-18', NULL, '{"director": "Abhiramm Naidu", "cast": ["Annapurnamma", "Aamani", "Jhansi", "Payal Radhakrishna"], "sourceClassification": "VERIFIED_CURRENT_SHOWTIME"}'::jsonb, 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (movie_id) DO UPDATE SET
    title = EXCLUDED.title,
    description = EXCLUDED.description,
    language = EXCLUDED.language,
    genres = EXCLUDED.genres,
    duration_minutes = EXCLUDED.duration_minutes,
    release_date = EXCLUDED.release_date,
    poster_reference = EXCLUDED.poster_reference,
    metadata = EXCLUDED.metadata,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO movies (movie_id, title, description, language, genres, duration_minutes, release_date, poster_reference, metadata, status, created_at, updated_at)
VALUES ('a1000000-0000-0000-0000-000000000006', 'Resident Evil', 'Survivors navigate horrific bio-organic weapon outbreaks in a desperate fight for survival.', 'Telugu', '["Action", "Sci-Fi", "Horror"]'::jsonb, 105, '2026-09-18', NULL, '{"dubbed": true, "sourceClassification": "VERIFIED_CURRENT_SHOWTIME"}'::jsonb, 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (movie_id) DO UPDATE SET
    title = EXCLUDED.title,
    description = EXCLUDED.description,
    language = EXCLUDED.language,
    genres = EXCLUDED.genres,
    duration_minutes = EXCLUDED.duration_minutes,
    release_date = EXCLUDED.release_date,
    poster_reference = EXCLUDED.poster_reference,
    metadata = EXCLUDED.metadata,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO movies (movie_id, title, description, language, genres, duration_minutes, release_date, poster_reference, metadata, status, created_at, updated_at)
VALUES ('a1000000-0000-0000-0000-000000000007', 'Epic - First Semester', 'Two Indian students experience university life, romantic complications, and identity in London.', 'Telugu', '["Comedy", "Drama"]'::jsonb, 135, '2026-09-11', NULL, '{"director": "Aditya Haasan", "cast": ["Anand Deverakonda", "Vaishnavi Chaitanya"], "sourceClassification": "VERIFIED_CURRENT_SHOWTIME"}'::jsonb, 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (movie_id) DO UPDATE SET
    title = EXCLUDED.title,
    description = EXCLUDED.description,
    language = EXCLUDED.language,
    genres = EXCLUDED.genres,
    duration_minutes = EXCLUDED.duration_minutes,
    release_date = EXCLUDED.release_date,
    poster_reference = EXCLUDED.poster_reference,
    metadata = EXCLUDED.metadata,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO movies (movie_id, title, description, language, genres, duration_minutes, release_date, poster_reference, metadata, status, created_at, updated_at)
VALUES ('a1000000-0000-0000-0000-000000000008', 'Secret Soldier', 'Two close friends become entangled in a national security crisis involving a missing rocket launch code and counter-espionage.', 'Telugu', '["Action", "Thriller"]'::jsonb, 118, '2026-09-18', NULL, '{"director": "Akki Viswanadha Reddy", "cast": ["Nihal Kodhaty", "Surya Srinivas", "Harshitha Bandlamuri"], "sourceClassification": "VERIFIED_CURRENT_SHOWTIME"}'::jsonb, 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (movie_id) DO UPDATE SET
    title = EXCLUDED.title,
    description = EXCLUDED.description,
    language = EXCLUDED.language,
    genres = EXCLUDED.genres,
    duration_minutes = EXCLUDED.duration_minutes,
    release_date = EXCLUDED.release_date,
    poster_reference = EXCLUDED.poster_reference,
    metadata = EXCLUDED.metadata,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO movies (movie_id, title, description, language, genres, duration_minutes, release_date, poster_reference, metadata, status, created_at, updated_at)
VALUES ('a1000000-0000-0000-0000-000000000009', 'Kaagitham Padavalu', 'A youthful romantic drama inspired by true events, tracing emotional milestones and heartfelt choices.', 'Telugu', '["Drama", "Romance"]'::jsonb, 139, '2026-09-18', NULL, '{"director": "MGR Thukaram", "cast": ["Vardhan Gurrala", "Krishna Priya"], "sourceClassification": "VERIFIED_CURRENT_SHOWTIME"}'::jsonb, 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (movie_id) DO UPDATE SET
    title = EXCLUDED.title,
    description = EXCLUDED.description,
    language = EXCLUDED.language,
    genres = EXCLUDED.genres,
    duration_minutes = EXCLUDED.duration_minutes,
    release_date = EXCLUDED.release_date,
    poster_reference = EXCLUDED.poster_reference,
    metadata = EXCLUDED.metadata,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO movies (movie_id, title, description, language, genres, duration_minutes, release_date, poster_reference, metadata, status, created_at, updated_at)
VALUES ('a1000000-0000-0000-0000-000000000010', 'Pithapuramlo Ala Modalaindi', 'A family action drama portraying rural community politics, emotional ties, and heroic standoffs.', 'Telugu', '["Action", "Drama", "Family"]'::jsonb, 119, '2026-09-18', NULL, '{"sourceClassification": "VERIFIED_CURRENT_SHOWTIME"}'::jsonb, 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (movie_id) DO UPDATE SET
    title = EXCLUDED.title,
    description = EXCLUDED.description,
    language = EXCLUDED.language,
    genres = EXCLUDED.genres,
    duration_minutes = EXCLUDED.duration_minutes,
    release_date = EXCLUDED.release_date,
    poster_reference = EXCLUDED.poster_reference,
    metadata = EXCLUDED.metadata,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO movies (movie_id, title, description, language, genres, duration_minutes, release_date, poster_reference, metadata, status, created_at, updated_at)
VALUES ('a1000000-0000-0000-0000-000000000011', 'Immortal', 'A young tenant uncovers a terrifying tribal myth and a sinister supernatural entity haunting his apartment.', 'Telugu', '["Horror", "Fantasy", "Thriller"]'::jsonb, 130, '2026-09-03', NULL, '{"director": "Mariyappan Chinna", "cast": ["G.V. Prakash Kumar", "Kayadu Lohar"], "sourceClassification": "VERIFIED_CURRENT_SHOWTIME"}'::jsonb, 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (movie_id) DO UPDATE SET
    title = EXCLUDED.title,
    description = EXCLUDED.description,
    language = EXCLUDED.language,
    genres = EXCLUDED.genres,
    duration_minutes = EXCLUDED.duration_minutes,
    release_date = EXCLUDED.release_date,
    poster_reference = EXCLUDED.poster_reference,
    metadata = EXCLUDED.metadata,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO movies (movie_id, title, description, language, genres, duration_minutes, release_date, poster_reference, metadata, status, created_at, updated_at)
VALUES ('a1000000-0000-0000-0000-000000000012', 'Mirzapur: The Movie', 'An intense theatrical expansion tracing crime rivalries, vengeance, and dynasty warfare in the Purvanchal heartland.', 'Hindi', '["Action", "Crime", "Thriller"]'::jsonb, 140, '2026-09-04', NULL, '{"director": "Gurmmeet Singh", "cast": ["Pankaj Tripathi", "Ali Fazal", "Divyenndu"], "sourceClassification": "VERIFIED_CURRENT_SHOWTIME"}'::jsonb, 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (movie_id) DO UPDATE SET
    title = EXCLUDED.title,
    description = EXCLUDED.description,
    language = EXCLUDED.language,
    genres = EXCLUDED.genres,
    duration_minutes = EXCLUDED.duration_minutes,
    release_date = EXCLUDED.release_date,
    poster_reference = EXCLUDED.poster_reference,
    metadata = EXCLUDED.metadata,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO movies (movie_id, title, description, language, genres, duration_minutes, release_date, poster_reference, metadata, status, created_at, updated_at)
VALUES ('a1000000-0000-0000-0000-000000000013', 'Hanuman Ansh', 'A mythological action tale inspired by legends of devotion, extraordinary courage, and cosmic battles.', 'Hindi', '["Action", "Fantasy", "Mythological"]'::jsonb, 135, '2026-08-07', NULL, '{"sourceClassification": "VERIFIED_CURRENT_SHOWTIME"}'::jsonb, 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (movie_id) DO UPDATE SET
    title = EXCLUDED.title,
    description = EXCLUDED.description,
    language = EXCLUDED.language,
    genres = EXCLUDED.genres,
    duration_minutes = EXCLUDED.duration_minutes,
    release_date = EXCLUDED.release_date,
    poster_reference = EXCLUDED.poster_reference,
    metadata = EXCLUDED.metadata,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO movies (movie_id, title, description, language, genres, duration_minutes, release_date, poster_reference, metadata, status, created_at, updated_at)
VALUES ('a1000000-0000-0000-0000-000000000014', 'Okka Chuputho', 'A tender romantic journey celebrating serendipity, contemporary youthful passions, and emotional dilemmas.', 'Telugu', '["Drama", "Romance"]'::jsonb, 125, '2026-09-18', NULL, '{"sourceClassification": "VERIFIED_CURRENT_SHOWTIME"}'::jsonb, 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (movie_id) DO UPDATE SET
    title = EXCLUDED.title,
    description = EXCLUDED.description,
    language = EXCLUDED.language,
    genres = EXCLUDED.genres,
    duration_minutes = EXCLUDED.duration_minutes,
    release_date = EXCLUDED.release_date,
    poster_reference = EXCLUDED.poster_reference,
    metadata = EXCLUDED.metadata,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

COMMIT;
