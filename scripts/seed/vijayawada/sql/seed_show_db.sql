-- BookNGo Vijayawada Seeder: Show Service (show_db)
-- Idempotent seed script
BEGIN;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000001', 'a1000000-0000-0000-0000-000000000006', 'b1000000-0000-0000-0000-000000000001', 'c1000000-0000-0000-0000-000000000001', '2026-09-27T10:00:00+05:30', '2026-09-27T11:45:00+05:30', '2D', 'COMPLETED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('0514ae80-d026-5139-b5b4-804d3f2988f5', 'd1000000-0000-0000-0000-000000000001', 'REGULAR', 175.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('27c97121-aa6d-5467-8f08-451556f7e5fd', 'd1000000-0000-0000-0000-000000000001', 'PREMIUM', 250.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('5f98823d-01da-56fd-b6a8-4b99f1eaaf7d', 'd1000000-0000-0000-0000-000000000001', 'VIP', 350.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('db59fbd2-3248-5f8b-aa0f-b753dcd93626', 'd1000000-0000-0000-0000-000000000001', 'CANCELLABLE', '2026-09-27T08:00:00+05:30', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000002', 'a1000000-0000-0000-0000-000000000013', 'b1000000-0000-0000-0000-000000000001', 'c1000000-0000-0000-0000-000000000002', '2026-09-27T10:05:00+05:30', '2026-09-27T12:20:00+05:30', '2D', 'COMPLETED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('f1054a76-4350-5b2a-8984-9579019ab9ce', 'd1000000-0000-0000-0000-000000000002', 'REGULAR', 175.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('3d25978e-a5c8-565c-a698-aedc15f0c3b1', 'd1000000-0000-0000-0000-000000000002', 'PREMIUM', 250.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('4b498d93-fa43-5d51-9bcf-ee4a4d99c310', 'd1000000-0000-0000-0000-000000000002', 'VIP', 350.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('2dd8aacc-78de-5384-97bd-09f34b3ec34f', 'd1000000-0000-0000-0000-000000000002', 'CANCELLABLE', '2026-09-27T08:05:00+05:30', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000003', 'a1000000-0000-0000-0000-000000000012', 'b1000000-0000-0000-0000-000000000001', 'c1000000-0000-0000-0000-000000000003', '2026-09-27T10:25:00+05:30', '2026-09-27T12:45:00+05:30', '2D', 'COMPLETED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('9c863b8a-76ca-5ba6-b80b-4fbc8e4fbdda', 'd1000000-0000-0000-0000-000000000003', 'REGULAR', 175.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('ca3c9f95-008c-57f2-83b3-7de45787e428', 'd1000000-0000-0000-0000-000000000003', 'PREMIUM', 250.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('4202782c-dbb5-5c6a-845f-5a8c808086c0', 'd1000000-0000-0000-0000-000000000003', 'VIP', 350.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('62029346-6eca-510d-bb37-a913a1aaaab9', 'd1000000-0000-0000-0000-000000000003', 'CANCELLABLE', '2026-09-27T08:25:00+05:30', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000004', 'a1000000-0000-0000-0000-000000000009', 'b1000000-0000-0000-0000-000000000001', 'c1000000-0000-0000-0000-000000000001', '2026-09-27T12:05:00+05:30', '2026-09-27T14:24:00+05:30', '2D', 'COMPLETED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('cc6a88de-6a82-5edf-be4a-f56300986bee', 'd1000000-0000-0000-0000-000000000004', 'REGULAR', 175.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('29aad343-6c71-58e6-a244-47cebf742d0c', 'd1000000-0000-0000-0000-000000000004', 'PREMIUM', 250.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('10dafb1b-93b0-5afe-b2e3-86f7857cc990', 'd1000000-0000-0000-0000-000000000004', 'VIP', 350.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('ffe2932c-72e9-5b35-a699-795a5729809c', 'd1000000-0000-0000-0000-000000000004', 'CANCELLABLE', '2026-09-27T10:05:00+05:30', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000005', 'a1000000-0000-0000-0000-000000000001', 'b1000000-0000-0000-0000-000000000001', 'c1000000-0000-0000-0000-000000000002', '2026-09-27T13:10:00+05:30', '2026-09-27T15:44:00+05:30', '2D', 'COMPLETED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('99a317ca-31de-5cec-bcfc-e394b561391b', 'd1000000-0000-0000-0000-000000000005', 'REGULAR', 175.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('08157266-89b0-5f9a-82b1-876344fafbb9', 'd1000000-0000-0000-0000-000000000005', 'PREMIUM', 250.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('048ce8e5-253d-58af-a695-800243adc32e', 'd1000000-0000-0000-0000-000000000005', 'VIP', 350.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('b5dbcee1-c6b1-5a59-9f49-06f6fb183838', 'd1000000-0000-0000-0000-000000000005', 'CANCELLABLE', '2026-09-27T11:10:00+05:30', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000006', 'a1000000-0000-0000-0000-000000000008', 'b1000000-0000-0000-0000-000000000001', 'c1000000-0000-0000-0000-000000000003', '2026-09-27T14:20:00+05:30', '2026-09-27T16:18:00+05:30', '2D', 'COMPLETED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('35ce40cf-ea01-5918-a82e-236c700b2b18', 'd1000000-0000-0000-0000-000000000006', 'REGULAR', 175.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('3989596a-d795-5c26-bb43-de9a4c25099a', 'd1000000-0000-0000-0000-000000000006', 'PREMIUM', 250.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('f9fef9b6-5867-54e4-af00-4e4348a741f1', 'd1000000-0000-0000-0000-000000000006', 'VIP', 350.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('212bdb1e-0b99-58af-b131-1c7d2993604d', 'd1000000-0000-0000-0000-000000000006', 'CANCELLABLE', '2026-09-27T12:20:00+05:30', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000007', 'a1000000-0000-0000-0000-000000000005', 'b1000000-0000-0000-0000-000000000001', 'c1000000-0000-0000-0000-000000000001', '2026-09-27T15:00:00+05:30', '2026-09-27T17:01:00+05:30', '2D', 'COMPLETED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('55af9517-b327-5846-a311-17d0050f132f', 'd1000000-0000-0000-0000-000000000007', 'REGULAR', 175.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('6afe0569-0f90-5bb6-b14f-5668c8d15971', 'd1000000-0000-0000-0000-000000000007', 'PREMIUM', 250.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('5eb135c7-c59e-532f-b82e-279e40ebb25c', 'd1000000-0000-0000-0000-000000000007', 'VIP', 350.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('f25c3097-13a4-5b7e-ab5c-31b7c27ad799', 'd1000000-0000-0000-0000-000000000007', 'CANCELLABLE', '2026-09-27T13:00:00+05:30', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000008', 'a1000000-0000-0000-0000-000000000003', 'b1000000-0000-0000-0000-000000000001', 'c1000000-0000-0000-0000-000000000002', '2026-09-27T16:20:00+05:30', '2026-09-27T18:54:00+05:30', '2D', 'COMPLETED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('fa91aa52-195e-5c91-b6da-207fb04ebaa2', 'd1000000-0000-0000-0000-000000000008', 'REGULAR', 175.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('63f24f22-4995-594e-841f-66c742dee10d', 'd1000000-0000-0000-0000-000000000008', 'PREMIUM', 250.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('dd5219c8-760e-5010-9411-daa6f94165c5', 'd1000000-0000-0000-0000-000000000008', 'VIP', 350.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('f4a1bcca-3c03-5930-add3-9ff707efda83', 'd1000000-0000-0000-0000-000000000008', 'CANCELLABLE', '2026-09-27T14:20:00+05:30', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000009', 'a1000000-0000-0000-0000-000000000004', 'b1000000-0000-0000-0000-000000000001', 'c1000000-0000-0000-0000-000000000001', '2026-09-27T19:05:00+05:30', '2026-09-27T21:40:00+05:30', '2D', 'SCHEDULED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('da505574-7b40-50b1-98c6-792d321a0fd7', 'd1000000-0000-0000-0000-000000000009', 'REGULAR', 175.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('16969136-25e2-5dc9-9860-9a27540ff32e', 'd1000000-0000-0000-0000-000000000009', 'PREMIUM', 250.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('6a557c61-a13d-565e-bb0e-193e2a57c481', 'd1000000-0000-0000-0000-000000000009', 'VIP', 350.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('d45c0243-ca82-5544-bbe5-c9e23e5cba87', 'd1000000-0000-0000-0000-000000000009', 'CANCELLABLE', '2026-09-27T17:05:00+05:30', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000010', 'a1000000-0000-0000-0000-000000000001', 'b1000000-0000-0000-0000-000000000001', 'c1000000-0000-0000-0000-000000000002', '2026-09-27T19:30:00+05:30', '2026-09-27T22:04:00+05:30', '2D', 'SCHEDULED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('aa49aee9-d7cd-510a-a6c8-bbd5c75f1536', 'd1000000-0000-0000-0000-000000000010', 'REGULAR', 175.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('b83b52e4-13aa-509a-9464-4786447315c4', 'd1000000-0000-0000-0000-000000000010', 'PREMIUM', 250.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('6bed0ea5-dab4-5ad8-8906-710c6a5a1aa3', 'd1000000-0000-0000-0000-000000000010', 'VIP', 350.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('c0365e46-bbf5-5f1f-8750-7febcf9c5e21', 'd1000000-0000-0000-0000-000000000010', 'CANCELLABLE', '2026-09-27T17:30:00+05:30', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000011', 'a1000000-0000-0000-0000-000000000002', 'b1000000-0000-0000-0000-000000000001', 'c1000000-0000-0000-0000-000000000001', '2026-09-27T22:20:00+05:30', '2026-09-28T00:45:00+05:30', '2D', 'SCHEDULED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('749c0e73-2f37-5c69-bd21-2fc956b242ec', 'd1000000-0000-0000-0000-000000000011', 'REGULAR', 175.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('64d7426d-1aca-5c83-bde1-383dbcc6a6c3', 'd1000000-0000-0000-0000-000000000011', 'PREMIUM', 250.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('f12edb5e-7656-5b5f-9f44-e92ec20a9fbc', 'd1000000-0000-0000-0000-000000000011', 'VIP', 350.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('252d4960-7480-5a2d-bf48-e79850d402de', 'd1000000-0000-0000-0000-000000000011', 'CANCELLABLE', '2026-09-27T20:20:00+05:30', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000012', 'a1000000-0000-0000-0000-000000000001', 'b1000000-0000-0000-0000-000000000001', 'c1000000-0000-0000-0000-000000000002', '2026-09-27T22:40:00+05:30', '2026-09-28T01:14:00+05:30', '2D', 'SCHEDULED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('8f6791b8-2259-5888-af74-520e5fbddf2b', 'd1000000-0000-0000-0000-000000000012', 'REGULAR', 175.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('db53c436-bf3b-5eb4-99d0-fc879c182122', 'd1000000-0000-0000-0000-000000000012', 'PREMIUM', 250.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('9a410cd3-4e5b-56b5-91b0-00228f7f8d4e', 'd1000000-0000-0000-0000-000000000012', 'VIP', 350.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('188e6e51-8a4e-570d-8da5-57d3da1d6093', 'd1000000-0000-0000-0000-000000000012', 'CANCELLABLE', '2026-09-27T20:40:00+05:30', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000013', 'a1000000-0000-0000-0000-000000000005', 'b1000000-0000-0000-0000-000000000001', 'c1000000-0000-0000-0000-000000000003', '2026-09-27T22:50:00+05:30', '2026-09-28T00:51:00+05:30', '2D', 'SCHEDULED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('65ac5273-3208-5ba6-93c3-8109fb1a5eb5', 'd1000000-0000-0000-0000-000000000013', 'REGULAR', 175.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('cfe107f4-d44d-53b0-b68b-53f54fe761b6', 'd1000000-0000-0000-0000-000000000013', 'PREMIUM', 250.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('3092a84f-77aa-58e0-8f9e-3b5d0da628f6', 'd1000000-0000-0000-0000-000000000013', 'VIP', 350.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('92c486ca-a1ed-5bf2-8845-c05d2feaf2b0', 'd1000000-0000-0000-0000-000000000013', 'CANCELLABLE', '2026-09-27T20:50:00+05:30', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000014', 'a1000000-0000-0000-0000-000000000007', 'b1000000-0000-0000-0000-000000000002', 'c1000000-0000-0000-0000-000000000004', '2026-09-27T10:25:00+05:30', '2026-09-27T12:40:00+05:30', '2D', 'COMPLETED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('b5dcb160-d92a-5806-aadf-da628a1eb451', 'd1000000-0000-0000-0000-000000000014', 'REGULAR', 175.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('2b0c363b-76f8-5cec-a666-994b2bf132aa', 'd1000000-0000-0000-0000-000000000014', 'PREMIUM', 250.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('8cb5b9f5-b65b-5291-bda4-136b4b4ccc74', 'd1000000-0000-0000-0000-000000000014', 'VIP', 350.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('7f03cf00-42b4-53b1-99c7-f5c468f06f3b', 'd1000000-0000-0000-0000-000000000014', 'CANCELLABLE', '2026-09-27T08:25:00+05:30', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000015', 'a1000000-0000-0000-0000-000000000001', 'b1000000-0000-0000-0000-000000000002', 'c1000000-0000-0000-0000-000000000005', '2026-09-27T10:45:00+05:30', '2026-09-27T13:19:00+05:30', '2D', 'COMPLETED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('b7d858ff-0601-5022-8297-52027df03261', 'd1000000-0000-0000-0000-000000000015', 'REGULAR', 175.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('84c7e5be-9e4a-5d0d-bdb2-8b19c99b4c3e', 'd1000000-0000-0000-0000-000000000015', 'PREMIUM', 250.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('924b81e3-4771-51d7-aa54-fab9fe57730a', 'd1000000-0000-0000-0000-000000000015', 'VIP', 350.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('5ab6ff60-53a7-5eb8-83bb-6e52b0cbfe97', 'd1000000-0000-0000-0000-000000000015', 'CANCELLABLE', '2026-09-27T08:45:00+05:30', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000016', 'a1000000-0000-0000-0000-000000000003', 'b1000000-0000-0000-0000-000000000002', 'c1000000-0000-0000-0000-000000000006', '2026-09-27T10:55:00+05:30', '2026-09-27T13:29:00+05:30', '2D', 'COMPLETED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('ecf61a2d-971d-5fc7-8db6-38937674b4a0', 'd1000000-0000-0000-0000-000000000016', 'REGULAR', 175.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('982eb2cb-005f-555d-8a2b-35db6f8b8b38', 'd1000000-0000-0000-0000-000000000016', 'PREMIUM', 250.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('f3332c57-18a8-5a36-8779-7f7eef59a4e2', 'd1000000-0000-0000-0000-000000000016', 'VIP', 350.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('6b58d829-1fb9-5f9e-b061-73bc14160c7c', 'd1000000-0000-0000-0000-000000000016', 'CANCELLABLE', '2026-09-27T08:55:00+05:30', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000017', 'a1000000-0000-0000-0000-000000000006', 'b1000000-0000-0000-0000-000000000002', 'c1000000-0000-0000-0000-000000000007', '2026-09-27T11:00:00+05:30', '2026-09-27T12:45:00+05:30', '2D', 'COMPLETED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('64b8bf2d-e573-51bf-9123-d356d1e2c894', 'd1000000-0000-0000-0000-000000000017', 'REGULAR', 175.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('ab19f21a-b686-57be-bf97-5bf594974847', 'd1000000-0000-0000-0000-000000000017', 'PREMIUM', 250.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('e3321edf-e67f-55a6-ad57-1cd1e5ee9f2d', 'd1000000-0000-0000-0000-000000000017', 'VIP', 350.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('80b16927-1782-5d02-b181-d5a6f3338eb8', 'd1000000-0000-0000-0000-000000000017', 'CANCELLABLE', '2026-09-27T09:00:00+05:30', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000018', 'a1000000-0000-0000-0000-000000000006', 'b1000000-0000-0000-0000-000000000002', 'c1000000-0000-0000-0000-000000000004', '2026-09-27T12:55:00+05:30', '2026-09-27T14:40:00+05:30', '2D', 'COMPLETED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('d1b73f74-4c71-5acc-b343-1112827c0df4', 'd1000000-0000-0000-0000-000000000018', 'REGULAR', 175.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('87c39448-ae3e-5504-bfe6-6c8121e4b001', 'd1000000-0000-0000-0000-000000000018', 'PREMIUM', 250.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('7e5f596a-722a-5358-9f71-a5eee112f70f', 'd1000000-0000-0000-0000-000000000018', 'VIP', 350.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('ebc1f329-470d-5b8c-828a-21ec2f1be043', 'd1000000-0000-0000-0000-000000000018', 'CANCELLABLE', '2026-09-27T10:55:00+05:30', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000019', 'a1000000-0000-0000-0000-000000000001', 'b1000000-0000-0000-0000-000000000002', 'c1000000-0000-0000-0000-000000000007', '2026-09-27T13:20:00+05:30', '2026-09-27T15:54:00+05:30', '2D', 'COMPLETED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('7054def2-dd66-51c9-b5c2-c0ef8219cf1a', 'd1000000-0000-0000-0000-000000000019', 'REGULAR', 175.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('cccd2029-32a2-5aa9-bb15-ed457b91d7b9', 'd1000000-0000-0000-0000-000000000019', 'PREMIUM', 250.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('2cfb9f6b-2d11-5a5f-9d88-e2265e88b795', 'd1000000-0000-0000-0000-000000000019', 'VIP', 350.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('8d591369-f85d-5e3e-8b7e-8fb742967968', 'd1000000-0000-0000-0000-000000000019', 'CANCELLABLE', '2026-09-27T11:20:00+05:30', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000020', 'a1000000-0000-0000-0000-000000000007', 'b1000000-0000-0000-0000-000000000002', 'c1000000-0000-0000-0000-000000000005', '2026-09-27T13:30:00+05:30', '2026-09-27T15:45:00+05:30', '2D', 'COMPLETED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('786101b8-dd3d-5775-90f3-fa0e4a22b9f6', 'd1000000-0000-0000-0000-000000000020', 'REGULAR', 175.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('6c7bb116-46de-514a-b2aa-6c25a3417097', 'd1000000-0000-0000-0000-000000000020', 'PREMIUM', 250.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('0dbd146c-e9d9-57fd-930d-419011782486', 'd1000000-0000-0000-0000-000000000020', 'VIP', 350.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('5e36bb49-414f-5a24-b898-2dd56e3e48b0', 'd1000000-0000-0000-0000-000000000020', 'CANCELLABLE', '2026-09-27T11:30:00+05:30', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000021', 'a1000000-0000-0000-0000-000000000004', 'b1000000-0000-0000-0000-000000000002', 'c1000000-0000-0000-0000-000000000006', '2026-09-27T13:45:00+05:30', '2026-09-27T16:20:00+05:30', '2D', 'COMPLETED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('713c4ba5-589e-5c42-9294-d9571bca954b', 'd1000000-0000-0000-0000-000000000021', 'REGULAR', 175.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('d5952b7e-9b81-5bc3-b6c1-efcd4ad2ded1', 'd1000000-0000-0000-0000-000000000021', 'PREMIUM', 250.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('c9481c5b-98f8-54a9-b19e-a1248efd15f3', 'd1000000-0000-0000-0000-000000000021', 'VIP', 350.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('879b313c-6b3d-5579-819b-7377a31b4f85', 'd1000000-0000-0000-0000-000000000021', 'CANCELLABLE', '2026-09-27T11:45:00+05:30', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000022', 'a1000000-0000-0000-0000-000000000005', 'b1000000-0000-0000-0000-000000000002', 'c1000000-0000-0000-0000-000000000008', '2026-09-27T14:05:00+05:30', '2026-09-27T16:06:00+05:30', '2D', 'COMPLETED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('537253bd-06a8-5b95-849e-d637425b428b', 'd1000000-0000-0000-0000-000000000022', 'REGULAR', 175.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('fe591603-a7ff-5292-a7a6-03246d5468ff', 'd1000000-0000-0000-0000-000000000022', 'PREMIUM', 250.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('4d1defb3-403c-5a5e-a632-fa73bb074c8b', 'd1000000-0000-0000-0000-000000000022', 'VIP', 350.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('a48a7c0b-8ffd-5bae-a9a9-f23a88fc1d3f', 'd1000000-0000-0000-0000-000000000022', 'CANCELLABLE', '2026-09-27T12:05:00+05:30', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000023', 'a1000000-0000-0000-0000-000000000002', 'b1000000-0000-0000-0000-000000000002', 'c1000000-0000-0000-0000-000000000004', '2026-09-27T15:05:00+05:30', '2026-09-27T17:30:00+05:30', '2D', 'COMPLETED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('ce3a882e-25e0-5151-ae00-5905b32aed0c', 'd1000000-0000-0000-0000-000000000023', 'REGULAR', 175.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('af890515-3520-5555-90e8-a309f04021b1', 'd1000000-0000-0000-0000-000000000023', 'PREMIUM', 250.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('95d504d3-1cb4-5812-891b-f77404922bae', 'd1000000-0000-0000-0000-000000000023', 'VIP', 350.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('ad8c4cb2-90af-5b09-960b-6385f3689a7c', 'd1000000-0000-0000-0000-000000000023', 'CANCELLABLE', '2026-09-27T13:05:00+05:30', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000024', 'a1000000-0000-0000-0000-000000000004', 'b1000000-0000-0000-0000-000000000002', 'c1000000-0000-0000-0000-000000000005', '2026-09-27T16:30:00+05:30', '2026-09-27T19:05:00+05:30', '2D', 'COMPLETED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('98a0080a-7234-598c-a9da-7e0deaacb911', 'd1000000-0000-0000-0000-000000000024', 'REGULAR', 175.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('16f12e67-5556-51b6-84e2-69bdbff3afa1', 'd1000000-0000-0000-0000-000000000024', 'PREMIUM', 250.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('ab254cb4-0795-5079-8b04-837b62630ccb', 'd1000000-0000-0000-0000-000000000024', 'VIP', 350.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('09b8c924-ff1a-5d05-bc11-3517da7eb025', 'd1000000-0000-0000-0000-000000000024', 'CANCELLABLE', '2026-09-27T14:30:00+05:30', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000025', 'a1000000-0000-0000-0000-000000000003', 'b1000000-0000-0000-0000-000000000002', 'c1000000-0000-0000-0000-000000000006', '2026-09-27T16:40:00+05:30', '2026-09-27T19:14:00+05:30', '2D', 'COMPLETED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('10219e38-5dcb-58b2-a9a4-730d0497547f', 'd1000000-0000-0000-0000-000000000025', 'REGULAR', 175.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('3fef0e31-3d05-57e5-b9ea-2a95ef723796', 'd1000000-0000-0000-0000-000000000025', 'PREMIUM', 250.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('75242e37-ee16-5334-9754-cef86ba667ff', 'd1000000-0000-0000-0000-000000000025', 'VIP', 350.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('63e3e4de-804e-5ced-b1ff-287603fb8192', 'd1000000-0000-0000-0000-000000000025', 'CANCELLABLE', '2026-09-27T14:40:00+05:30', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000026', 'a1000000-0000-0000-0000-000000000001', 'b1000000-0000-0000-0000-000000000002', 'c1000000-0000-0000-0000-000000000007', '2026-09-27T16:55:00+05:30', '2026-09-27T19:29:00+05:30', '2D', 'COMPLETED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('4fab395f-75b1-5e0c-96d1-62b127c5a961', 'd1000000-0000-0000-0000-000000000026', 'REGULAR', 175.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('e0e8bd0d-404f-5a3e-9bec-99eb39e9631e', 'd1000000-0000-0000-0000-000000000026', 'PREMIUM', 250.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('3accf662-1c32-525c-9d9b-a4a402981a0a', 'd1000000-0000-0000-0000-000000000026', 'VIP', 350.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('8241b5ee-b43d-560c-b71d-868838de7b28', 'd1000000-0000-0000-0000-000000000026', 'CANCELLABLE', '2026-09-27T14:55:00+05:30', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000027', 'a1000000-0000-0000-0000-000000000006', 'b1000000-0000-0000-0000-000000000002', 'c1000000-0000-0000-0000-000000000004', '2026-09-27T18:05:00+05:30', '2026-09-27T19:50:00+05:30', '2D', 'SCHEDULED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('ca390141-e118-51d3-abd2-02387f59071f', 'd1000000-0000-0000-0000-000000000027', 'REGULAR', 175.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('9e9b3aca-16e9-53c2-bc72-90023358693c', 'd1000000-0000-0000-0000-000000000027', 'PREMIUM', 250.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('6f66e584-f315-59c4-8fe9-8be9a1098bbc', 'd1000000-0000-0000-0000-000000000027', 'VIP', 350.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('7ffcfd2f-c2bc-5f80-960c-7da15297d3b3', 'd1000000-0000-0000-0000-000000000027', 'CANCELLABLE', '2026-09-27T16:05:00+05:30', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000028', 'a1000000-0000-0000-0000-000000000004', 'b1000000-0000-0000-0000-000000000002', 'c1000000-0000-0000-0000-000000000005', '2026-09-27T19:35:00+05:30', '2026-09-27T22:10:00+05:30', '2D', 'SCHEDULED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('60a96d6f-fa8d-5ad0-9156-7da7a4cb8e43', 'd1000000-0000-0000-0000-000000000028', 'REGULAR', 175.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('423862ca-5fa8-535c-83fb-d126defb1347', 'd1000000-0000-0000-0000-000000000028', 'PREMIUM', 250.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('d37450f2-d294-5a2b-9e89-d633361ff82f', 'd1000000-0000-0000-0000-000000000028', 'VIP', 350.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('cd78aa67-b0a7-5f4d-aebb-a5e98deb05f6', 'd1000000-0000-0000-0000-000000000028', 'CANCELLABLE', '2026-09-27T17:35:00+05:30', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000029', 'a1000000-0000-0000-0000-000000000001', 'b1000000-0000-0000-0000-000000000002', 'c1000000-0000-0000-0000-000000000006', '2026-09-27T19:40:00+05:30', '2026-09-27T22:14:00+05:30', '2D', 'SCHEDULED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('2db92518-e90d-536b-93f2-74ccaabb84bf', 'd1000000-0000-0000-0000-000000000029', 'REGULAR', 175.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('bc8254f5-aee3-5111-86c1-34471def12a4', 'd1000000-0000-0000-0000-000000000029', 'PREMIUM', 250.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('d80f3a75-3132-5490-9dae-272db8d82a1b', 'd1000000-0000-0000-0000-000000000029', 'VIP', 350.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('efe31cd3-4556-55fa-a91c-1ae9a788230e', 'd1000000-0000-0000-0000-000000000029', 'CANCELLABLE', '2026-09-27T17:40:00+05:30', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000030', 'a1000000-0000-0000-0000-000000000007', 'b1000000-0000-0000-0000-000000000002', 'c1000000-0000-0000-0000-000000000007', '2026-09-27T19:50:00+05:30', '2026-09-27T22:05:00+05:30', '2D', 'SCHEDULED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('5e58e065-3fac-536b-8e11-dc33055c02f2', 'd1000000-0000-0000-0000-000000000030', 'REGULAR', 175.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('82edf309-aab4-5af6-a44a-bbe20b461ede', 'd1000000-0000-0000-0000-000000000030', 'PREMIUM', 250.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('9a18c737-2eda-5c86-9ae0-751ace3ec65c', 'd1000000-0000-0000-0000-000000000030', 'VIP', 350.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('f00d2879-f0ba-5c80-a4e9-178671973b22', 'd1000000-0000-0000-0000-000000000030', 'CANCELLABLE', '2026-09-27T17:50:00+05:30', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000031', 'a1000000-0000-0000-0000-000000000003', 'b1000000-0000-0000-0000-000000000002', 'c1000000-0000-0000-0000-000000000004', '2026-09-27T20:05:00+05:30', '2026-09-27T22:39:00+05:30', '2D', 'SCHEDULED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('4ec7f261-5a4a-5e19-a910-f710276e175f', 'd1000000-0000-0000-0000-000000000031', 'REGULAR', 175.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('e22bb682-10a1-56fa-9261-04c00ce42208', 'd1000000-0000-0000-0000-000000000031', 'PREMIUM', 250.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('6ed16a7c-9b13-5c48-bdd2-50c5113b2a85', 'd1000000-0000-0000-0000-000000000031', 'VIP', 350.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('427f9b0c-5ca4-5471-872f-d353fe243aa6', 'd1000000-0000-0000-0000-000000000031', 'CANCELLABLE', '2026-09-27T18:05:00+05:30', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000032', 'a1000000-0000-0000-0000-000000000002', 'b1000000-0000-0000-0000-000000000002', 'c1000000-0000-0000-0000-000000000008', '2026-09-27T20:15:00+05:30', '2026-09-27T22:40:00+05:30', '2D', 'SCHEDULED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('b8dac42a-e733-5bb9-93ca-217b291bcf4d', 'd1000000-0000-0000-0000-000000000032', 'REGULAR', 175.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('3e5820f5-1f67-5c2f-b6bf-1bf0b4dd2a23', 'd1000000-0000-0000-0000-000000000032', 'PREMIUM', 250.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('775d012e-aa0c-59a6-b797-1652c8371cbd', 'd1000000-0000-0000-0000-000000000032', 'VIP', 350.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('8c7612f0-a60a-5b36-8f60-8c2d2e33796d', 'd1000000-0000-0000-0000-000000000032', 'CANCELLABLE', '2026-09-27T18:15:00+05:30', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000033', 'a1000000-0000-0000-0000-000000000003', 'b1000000-0000-0000-0000-000000000002', 'c1000000-0000-0000-0000-000000000005', '2026-09-27T22:45:00+05:30', '2026-09-28T01:19:00+05:30', '2D', 'SCHEDULED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('ea0d4ccd-5b00-55b8-8a74-3b9116fe6ff1', 'd1000000-0000-0000-0000-000000000033', 'REGULAR', 175.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('91448119-02bb-5058-9c94-b15cd93dc2c7', 'd1000000-0000-0000-0000-000000000033', 'PREMIUM', 250.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('f6a9dbb7-8b0c-5be9-83cd-397340d36710', 'd1000000-0000-0000-0000-000000000033', 'VIP', 350.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('0318b6a4-b8f7-5773-b5b8-77a1771c54ce', 'd1000000-0000-0000-0000-000000000033', 'CANCELLABLE', '2026-09-27T20:45:00+05:30', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000034', 'a1000000-0000-0000-0000-000000000004', 'b1000000-0000-0000-0000-000000000002', 'c1000000-0000-0000-0000-000000000004', '2026-09-27T22:50:00+05:30', '2026-09-28T01:25:00+05:30', '2D', 'SCHEDULED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('bf24c3ca-79fd-57ff-999f-25d3cdd0a7cf', 'd1000000-0000-0000-0000-000000000034', 'REGULAR', 175.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('b45690ef-176c-5468-a90b-0fc436db5f77', 'd1000000-0000-0000-0000-000000000034', 'PREMIUM', 250.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('c710a61d-8d7e-5a68-84c5-9d72595abf90', 'd1000000-0000-0000-0000-000000000034', 'VIP', 350.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('9e4e9d37-2474-5b2e-b5d6-9ebd805a7961', 'd1000000-0000-0000-0000-000000000034', 'CANCELLABLE', '2026-09-27T20:50:00+05:30', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000035', 'a1000000-0000-0000-0000-000000000007', 'b1000000-0000-0000-0000-000000000002', 'c1000000-0000-0000-0000-000000000006', '2026-09-27T22:55:00+05:30', '2026-09-28T01:10:00+05:30', '2D', 'SCHEDULED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('54c0abd6-349c-5dfd-98a9-6d65f094a9ec', 'd1000000-0000-0000-0000-000000000035', 'REGULAR', 175.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('8cf306f8-398b-5bb1-939c-15039e71d6b3', 'd1000000-0000-0000-0000-000000000035', 'PREMIUM', 250.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('90729372-2f51-5db8-b4d3-0d8f4b8e6c1d', 'd1000000-0000-0000-0000-000000000035', 'VIP', 350.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('b59c74fd-ad38-53db-84e3-16d180ec6625', 'd1000000-0000-0000-0000-000000000035', 'CANCELLABLE', '2026-09-27T20:55:00+05:30', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000036', 'a1000000-0000-0000-0000-000000000001', 'b1000000-0000-0000-0000-000000000002', 'c1000000-0000-0000-0000-000000000007', '2026-09-27T23:15:00+05:30', '2026-09-28T01:49:00+05:30', '2D', 'SCHEDULED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('03b6ec7b-3b0b-560b-9bf1-e0595fa6e076', 'd1000000-0000-0000-0000-000000000036', 'REGULAR', 175.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('cc5e0766-85e1-5eba-af5b-28385dbb0b57', 'd1000000-0000-0000-0000-000000000036', 'PREMIUM', 250.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('4dc37316-9dd8-5c95-84c6-0bb175e294ee', 'd1000000-0000-0000-0000-000000000036', 'VIP', 350.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('479d8155-18d7-5fcc-8001-ef7fdb527aff', 'd1000000-0000-0000-0000-000000000036', 'CANCELLABLE', '2026-09-27T21:15:00+05:30', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000037', 'a1000000-0000-0000-0000-000000000004', 'b1000000-0000-0000-0000-000000000003', 'c1000000-0000-0000-0000-000000000010', '2026-09-27T10:30:00+05:30', '2026-09-27T13:05:00+05:30', '2D', 'COMPLETED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('a37aa969-f4ac-5de3-af0a-f4f31d2ee78d', 'd1000000-0000-0000-0000-000000000037', 'REGULAR', 175.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('b7de8b22-cd74-57b4-aa3d-16c69ffa23f2', 'd1000000-0000-0000-0000-000000000037', 'PREMIUM', 250.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('7497c371-f937-5b14-bdcb-8406a3f62749', 'd1000000-0000-0000-0000-000000000037', 'VIP', 350.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('92acf26c-ad15-5743-a4bf-0ee16ff19541', 'd1000000-0000-0000-0000-000000000037', 'CANCELLABLE', '2026-09-27T08:30:00+05:30', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000038', 'a1000000-0000-0000-0000-000000000001', 'b1000000-0000-0000-0000-000000000003', 'c1000000-0000-0000-0000-000000000011', '2026-09-27T10:30:00+05:30', '2026-09-27T13:04:00+05:30', '2D', 'COMPLETED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('cf53605e-5eb8-5ce7-8c13-f42a5af7f2b4', 'd1000000-0000-0000-0000-000000000038', 'REGULAR', 175.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('775c1763-59cd-5a5a-b267-135323ad6294', 'd1000000-0000-0000-0000-000000000038', 'PREMIUM', 250.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('f1aaf3a9-6a93-5060-93cb-3644e23549a9', 'd1000000-0000-0000-0000-000000000038', 'VIP', 350.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('732cbe0d-1349-5830-b2a7-ea27f78ccfa2', 'd1000000-0000-0000-0000-000000000038', 'CANCELLABLE', '2026-09-27T08:30:00+05:30', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000039', 'a1000000-0000-0000-0000-000000000006', 'b1000000-0000-0000-0000-000000000003', 'c1000000-0000-0000-0000-000000000012', '2026-09-27T11:00:00+05:30', '2026-09-27T12:45:00+05:30', '2D', 'COMPLETED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('81f6c7bd-3c02-519c-aa7e-c4181352f2ac', 'd1000000-0000-0000-0000-000000000039', 'REGULAR', 175.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('dc78cd09-8d7b-5d30-9185-c9dc357b1bc1', 'd1000000-0000-0000-0000-000000000039', 'PREMIUM', 250.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('7efee9ae-464d-537a-8fec-3d9b7151616f', 'd1000000-0000-0000-0000-000000000039', 'VIP', 350.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('8a2efcce-651c-5aa6-829a-73ac9e5bd2ce', 'd1000000-0000-0000-0000-000000000039', 'CANCELLABLE', '2026-09-27T09:00:00+05:30', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000040', 'a1000000-0000-0000-0000-000000000001', 'b1000000-0000-0000-0000-000000000003', 'c1000000-0000-0000-0000-000000000012', '2026-09-27T13:00:00+05:30', '2026-09-27T15:34:00+05:30', '2D', 'COMPLETED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('f2a0abf4-d040-5183-9987-093ecf26d766', 'd1000000-0000-0000-0000-000000000040', 'REGULAR', 175.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('01cf4363-e196-53fc-87f9-35462c45b5f3', 'd1000000-0000-0000-0000-000000000040', 'PREMIUM', 250.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('e61f6926-b1e2-562e-8090-1f83695e3a6e', 'd1000000-0000-0000-0000-000000000040', 'VIP', 350.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('335ac7eb-99be-58b7-a399-772f1b0d2099', 'd1000000-0000-0000-0000-000000000040', 'CANCELLABLE', '2026-09-27T11:00:00+05:30', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000041', 'a1000000-0000-0000-0000-000000000006', 'b1000000-0000-0000-0000-000000000003', 'c1000000-0000-0000-0000-000000000013', '2026-09-27T13:10:00+05:30', '2026-09-27T14:55:00+05:30', '2D', 'COMPLETED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('2f783338-5b3a-5362-b89f-ada6d44e061a', 'd1000000-0000-0000-0000-000000000041', 'REGULAR', 175.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('a4fc140e-a917-52c4-825d-fa7d05dfdf19', 'd1000000-0000-0000-0000-000000000041', 'PREMIUM', 250.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('c9fc87ed-2e72-5c62-bd15-af924ee11430', 'd1000000-0000-0000-0000-000000000041', 'VIP', 350.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('b4651e8a-f2ab-54e7-be9b-832f55c44123', 'd1000000-0000-0000-0000-000000000041', 'CANCELLABLE', '2026-09-27T11:10:00+05:30', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000042', 'a1000000-0000-0000-0000-000000000004', 'b1000000-0000-0000-0000-000000000003', 'c1000000-0000-0000-0000-000000000010', '2026-09-27T13:40:00+05:30', '2026-09-27T16:15:00+05:30', '2D', 'COMPLETED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('2f4671b9-1109-5fdc-ac9d-c587a0bbe891', 'd1000000-0000-0000-0000-000000000042', 'REGULAR', 175.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('102e48ca-49cc-5e3b-a518-b708361a06da', 'd1000000-0000-0000-0000-000000000042', 'PREMIUM', 250.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('b6c28175-6911-5bfc-b789-af1635e6ddce', 'd1000000-0000-0000-0000-000000000042', 'VIP', 350.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('56d028d2-df06-56d4-a769-8242655b9d53', 'd1000000-0000-0000-0000-000000000042', 'CANCELLABLE', '2026-09-27T11:40:00+05:30', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000043', 'a1000000-0000-0000-0000-000000000005', 'b1000000-0000-0000-0000-000000000003', 'c1000000-0000-0000-0000-000000000011', '2026-09-27T13:40:00+05:30', '2026-09-27T15:41:00+05:30', '2D', 'COMPLETED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('9ba095b9-fd54-502d-a88a-a9796af3c8aa', 'd1000000-0000-0000-0000-000000000043', 'REGULAR', 175.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('b20e4b75-ee06-51d3-aaf1-146e956867e5', 'd1000000-0000-0000-0000-000000000043', 'PREMIUM', 250.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('1dd318ab-9b39-53f6-9d12-35f2b5a5b4c2', 'd1000000-0000-0000-0000-000000000043', 'VIP', 350.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('ba967857-610b-5e27-bcae-42db5c7ad60b', 'd1000000-0000-0000-0000-000000000043', 'CANCELLABLE', '2026-09-27T11:40:00+05:30', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000044', 'a1000000-0000-0000-0000-000000000002', 'b1000000-0000-0000-0000-000000000003', 'c1000000-0000-0000-0000-000000000013', '2026-09-27T15:20:00+05:30', '2026-09-27T17:45:00+05:30', '2D', 'COMPLETED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('90b4d114-f1f7-52f6-be00-ec97c74c8df3', 'd1000000-0000-0000-0000-000000000044', 'REGULAR', 175.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('4dba4665-416d-5966-9e0a-811bca8bef47', 'd1000000-0000-0000-0000-000000000044', 'PREMIUM', 250.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('16c6e26b-732d-5822-bf38-9d19b2f71e46', 'd1000000-0000-0000-0000-000000000044', 'VIP', 350.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('e58344f8-021d-5d33-9bed-873a3f18ab69', 'd1000000-0000-0000-0000-000000000044', 'CANCELLABLE', '2026-09-27T13:20:00+05:30', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000045', 'a1000000-0000-0000-0000-000000000007', 'b1000000-0000-0000-0000-000000000003', 'c1000000-0000-0000-0000-000000000011', '2026-09-27T16:15:00+05:30', '2026-09-27T18:30:00+05:30', '2D', 'COMPLETED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('a687672d-360f-523f-840f-3d162645bf6a', 'd1000000-0000-0000-0000-000000000045', 'REGULAR', 175.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('8f191a71-fa52-5a67-b023-c59152cdacdc', 'd1000000-0000-0000-0000-000000000045', 'PREMIUM', 250.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('5d352846-2049-5cce-a826-9892323d3a46', 'd1000000-0000-0000-0000-000000000045', 'VIP', 350.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('e5e39020-7205-523d-9df8-083a0b4a6e0d', 'd1000000-0000-0000-0000-000000000045', 'CANCELLABLE', '2026-09-27T14:15:00+05:30', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000046', 'a1000000-0000-0000-0000-000000000003', 'b1000000-0000-0000-0000-000000000003', 'c1000000-0000-0000-0000-000000000012', '2026-09-27T16:15:00+05:30', '2026-09-27T18:49:00+05:30', '2D', 'COMPLETED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('0e8ecbe4-df6f-584f-859a-2739fe4d7f4b', 'd1000000-0000-0000-0000-000000000046', 'REGULAR', 175.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('11a77df7-d9fe-5269-9e15-e9cb1e8c3544', 'd1000000-0000-0000-0000-000000000046', 'PREMIUM', 250.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('6936fc18-b4dc-5fc7-8c1c-a1b3a37268c5', 'd1000000-0000-0000-0000-000000000046', 'VIP', 350.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('31bf8998-4c67-52cd-99ff-f92a602f86ef', 'd1000000-0000-0000-0000-000000000046', 'CANCELLABLE', '2026-09-27T14:15:00+05:30', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000047', 'a1000000-0000-0000-0000-000000000001', 'b1000000-0000-0000-0000-000000000003', 'c1000000-0000-0000-0000-000000000010', '2026-09-27T16:55:00+05:30', '2026-09-27T19:29:00+05:30', '2D', 'COMPLETED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('ce03efb9-2387-5ccb-88d4-786398cb2737', 'd1000000-0000-0000-0000-000000000047', 'REGULAR', 175.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('3e88445c-8333-514b-b807-899531689e75', 'd1000000-0000-0000-0000-000000000047', 'PREMIUM', 250.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('b067f6ac-f409-54d0-801b-de2e6712d142', 'd1000000-0000-0000-0000-000000000047', 'VIP', 350.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('4b992830-9869-5dae-87b8-bff6e5a5a8bf', 'd1000000-0000-0000-0000-000000000047', 'CANCELLABLE', '2026-09-27T14:55:00+05:30', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000048', 'a1000000-0000-0000-0000-000000000006', 'b1000000-0000-0000-0000-000000000003', 'c1000000-0000-0000-0000-000000000013', '2026-09-27T18:20:00+05:30', '2026-09-27T20:05:00+05:30', '2D', 'SCHEDULED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('85976655-4fbd-5d98-8aac-465ac7e0719d', 'd1000000-0000-0000-0000-000000000048', 'REGULAR', 175.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('c61621ce-2b02-5ff2-b5a8-a9ef7a36de46', 'd1000000-0000-0000-0000-000000000048', 'PREMIUM', 250.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('20c5bb0a-69eb-518d-91b6-ec06fe2684bb', 'd1000000-0000-0000-0000-000000000048', 'VIP', 350.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('826010b8-de75-5c6d-8ada-a06330e41f31', 'd1000000-0000-0000-0000-000000000048', 'CANCELLABLE', '2026-09-27T16:20:00+05:30', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000049', 'a1000000-0000-0000-0000-000000000001', 'b1000000-0000-0000-0000-000000000003', 'c1000000-0000-0000-0000-000000000011', '2026-09-27T19:20:00+05:30', '2026-09-27T21:54:00+05:30', '2D', 'SCHEDULED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('0884954e-db82-5f58-b5c6-49c582699b3a', 'd1000000-0000-0000-0000-000000000049', 'REGULAR', 175.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('6a952a2d-41a3-50a9-a0f3-f2de32257b15', 'd1000000-0000-0000-0000-000000000049', 'PREMIUM', 250.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('4145b58e-d94a-5455-9727-c6d16a03ffa3', 'd1000000-0000-0000-0000-000000000049', 'VIP', 350.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('afd95b55-f3fc-573e-a621-85c739130735', 'd1000000-0000-0000-0000-000000000049', 'CANCELLABLE', '2026-09-27T17:20:00+05:30', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000050', 'a1000000-0000-0000-0000-000000000005', 'b1000000-0000-0000-0000-000000000003', 'c1000000-0000-0000-0000-000000000012', '2026-09-27T19:25:00+05:30', '2026-09-27T21:26:00+05:30', '2D', 'SCHEDULED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('a253ebde-e808-5e7b-b47d-538bb1ff5ed1', 'd1000000-0000-0000-0000-000000000050', 'REGULAR', 175.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('e68788d7-7141-5b8a-8204-ad3fbc1d9e9c', 'd1000000-0000-0000-0000-000000000050', 'PREMIUM', 250.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('5db52bf4-6583-51fb-8be4-61c919edcc34', 'd1000000-0000-0000-0000-000000000050', 'VIP', 350.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('14da5729-7cae-5b70-871c-ee0333911ecf', 'd1000000-0000-0000-0000-000000000050', 'CANCELLABLE', '2026-09-27T17:25:00+05:30', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000051', 'a1000000-0000-0000-0000-000000000004', 'b1000000-0000-0000-0000-000000000003', 'c1000000-0000-0000-0000-000000000010', '2026-09-27T20:10:00+05:30', '2026-09-27T22:45:00+05:30', '2D', 'SCHEDULED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('81108e12-429d-5549-bc9b-2352c2cd269a', 'd1000000-0000-0000-0000-000000000051', 'REGULAR', 175.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('950a1c81-65e3-56d2-b790-98f9288c508f', 'd1000000-0000-0000-0000-000000000051', 'PREMIUM', 250.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('6fdfc82f-8b89-5d11-81d4-eeb28e415752', 'd1000000-0000-0000-0000-000000000051', 'VIP', 350.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('1221d5ee-0ce3-56a6-a813-1dc76d4e5675', 'd1000000-0000-0000-0000-000000000051', 'CANCELLABLE', '2026-09-27T18:10:00+05:30', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000052', 'a1000000-0000-0000-0000-000000000002', 'b1000000-0000-0000-0000-000000000003', 'c1000000-0000-0000-0000-000000000013', '2026-09-27T20:30:00+05:30', '2026-09-27T22:55:00+05:30', '2D', 'SCHEDULED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('35a618e6-01ec-549f-ba48-84a464742fdb', 'd1000000-0000-0000-0000-000000000052', 'REGULAR', 175.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('d145b41f-dc26-57e7-b4ae-ac786b5c0b99', 'd1000000-0000-0000-0000-000000000052', 'PREMIUM', 250.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('5ad88bed-fb17-5bc5-b7b6-d687335223b3', 'd1000000-0000-0000-0000-000000000052', 'VIP', 350.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('a44cb695-4f9a-572f-bfef-6c01cbbdbfad', 'd1000000-0000-0000-0000-000000000052', 'CANCELLABLE', '2026-09-27T18:30:00+05:30', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000053', 'a1000000-0000-0000-0000-000000000001', 'b1000000-0000-0000-0000-000000000003', 'c1000000-0000-0000-0000-000000000011', '2026-09-27T22:30:00+05:30', '2026-09-28T01:04:00+05:30', '2D', 'SCHEDULED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('badf772c-dcf1-5341-aad7-cf77963b6a7c', 'd1000000-0000-0000-0000-000000000053', 'REGULAR', 175.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('800d6fc2-bb83-591e-a310-866a0973d9cc', 'd1000000-0000-0000-0000-000000000053', 'PREMIUM', 250.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('8adddf0b-b677-5b31-9f06-7309d9b56a5e', 'd1000000-0000-0000-0000-000000000053', 'VIP', 350.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('c32727e8-4c42-5d77-8e8a-60bc829cdbb3', 'd1000000-0000-0000-0000-000000000053', 'CANCELLABLE', '2026-09-27T20:30:00+05:30', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000054', 'a1000000-0000-0000-0000-000000000006', 'b1000000-0000-0000-0000-000000000003', 'c1000000-0000-0000-0000-000000000010', '2026-09-27T23:30:00+05:30', '2026-09-28T01:15:00+05:30', '2D', 'SCHEDULED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('167f8bea-d5d5-589d-84ce-c25cfa09e072', 'd1000000-0000-0000-0000-000000000054', 'REGULAR', 175.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('b860cde3-0086-5571-aa08-850832198679', 'd1000000-0000-0000-0000-000000000054', 'PREMIUM', 250.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('9775737c-16ae-56ff-a53c-21ec3398c18c', 'd1000000-0000-0000-0000-000000000054', 'VIP', 350.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('86ce4908-cda6-5755-8abc-173f49811f4a', 'd1000000-0000-0000-0000-000000000054', 'CANCELLABLE', '2026-09-27T21:30:00+05:30', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000055', 'a1000000-0000-0000-0000-000000000005', 'b1000000-0000-0000-0000-000000000006', 'c1000000-0000-0000-0000-000000000022', '2026-09-27T11:55:00+05:30', '2026-09-27T13:56:00+05:30', '2D', 'COMPLETED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('f1d4cde3-9f6f-5627-a392-338c18584479', 'd1000000-0000-0000-0000-000000000055', 'REGULAR', 175.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('f560f72c-91da-569f-bc12-29879d5da6f4', 'd1000000-0000-0000-0000-000000000055', 'PREMIUM', 250.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('2a5356cd-0202-5150-9307-83a90e991143', 'd1000000-0000-0000-0000-000000000055', 'VIP', 350.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('ae876bc2-0794-5320-b133-6f348a3bd0ee', 'd1000000-0000-0000-0000-000000000055', 'CANCELLABLE', '2026-09-27T09:55:00+05:30', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000056', 'a1000000-0000-0000-0000-000000000006', 'b1000000-0000-0000-0000-000000000006', 'c1000000-0000-0000-0000-000000000023', '2026-09-27T12:35:00+05:30', '2026-09-27T14:20:00+05:30', '2D', 'COMPLETED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('b03b64a3-bc6d-50dc-b979-a5e9f415c624', 'd1000000-0000-0000-0000-000000000056', 'REGULAR', 175.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('fa71147d-c9b4-56c2-a5e5-93ca33aee959', 'd1000000-0000-0000-0000-000000000056', 'PREMIUM', 250.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('9dfdf1a7-57de-507f-9946-1cd95e3cf029', 'd1000000-0000-0000-0000-000000000056', 'VIP', 350.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('217e9709-160c-534e-8cb8-870262d131be', 'd1000000-0000-0000-0000-000000000056', 'CANCELLABLE', '2026-09-27T10:35:00+05:30', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000057', 'a1000000-0000-0000-0000-000000000001', 'b1000000-0000-0000-0000-000000000006', 'c1000000-0000-0000-0000-000000000024', '2026-09-27T12:50:00+05:30', '2026-09-27T15:24:00+05:30', '2D', 'COMPLETED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('500c779a-c717-52d6-a54b-c05774c4ee97', 'd1000000-0000-0000-0000-000000000057', 'REGULAR', 175.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('e7f932fa-ba30-50cf-a6e7-575ec9946050', 'd1000000-0000-0000-0000-000000000057', 'PREMIUM', 250.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('4391e27d-f288-5c89-a6ab-00add3560945', 'd1000000-0000-0000-0000-000000000057', 'VIP', 350.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('4de79728-d392-5529-b64f-0f0a03b37808', 'd1000000-0000-0000-0000-000000000057', 'CANCELLABLE', '2026-09-27T10:50:00+05:30', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000058', 'a1000000-0000-0000-0000-000000000008', 'b1000000-0000-0000-0000-000000000006', 'c1000000-0000-0000-0000-000000000022', '2026-09-27T14:30:00+05:30', '2026-09-27T16:28:00+05:30', '2D', 'COMPLETED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('b8ae85f7-b64f-5311-b01b-a099968efb06', 'd1000000-0000-0000-0000-000000000058', 'REGULAR', 175.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('c4d51e21-8d86-5f16-b764-4ff6354c2387', 'd1000000-0000-0000-0000-000000000058', 'PREMIUM', 250.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('92398677-e889-5d97-b1cf-50a1ea8659e0', 'd1000000-0000-0000-0000-000000000058', 'VIP', 350.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('a39b665e-c0ec-5b45-80ba-864449eb17ea', 'd1000000-0000-0000-0000-000000000058', 'CANCELLABLE', '2026-09-27T12:30:00+05:30', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000059', 'a1000000-0000-0000-0000-000000000010', 'b1000000-0000-0000-0000-000000000006', 'c1000000-0000-0000-0000-000000000023', '2026-09-27T14:45:00+05:30', '2026-09-27T16:44:00+05:30', '2D', 'COMPLETED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('48072f92-a729-5d4a-92ea-b04b593a34c2', 'd1000000-0000-0000-0000-000000000059', 'REGULAR', 175.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('0c2da482-36d9-5ed9-a849-372c336d2b18', 'd1000000-0000-0000-0000-000000000059', 'PREMIUM', 250.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('b188d38c-d66a-5f2b-a511-41da6e6e9d84', 'd1000000-0000-0000-0000-000000000059', 'VIP', 350.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('49fd4a69-fbaa-5c58-94ae-a2b51f975d04', 'd1000000-0000-0000-0000-000000000059', 'CANCELLABLE', '2026-09-27T12:45:00+05:30', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000060', 'a1000000-0000-0000-0000-000000000001', 'b1000000-0000-0000-0000-000000000006', 'c1000000-0000-0000-0000-000000000024', '2026-09-27T16:00:00+05:30', '2026-09-27T18:34:00+05:30', '2D', 'COMPLETED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('7b98914d-3c0e-5f2b-8037-8742f71d39e5', 'd1000000-0000-0000-0000-000000000060', 'REGULAR', 175.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('21da6f41-091b-5415-a4f0-5dfc4ed49066', 'd1000000-0000-0000-0000-000000000060', 'PREMIUM', 250.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('3b531647-bab5-5e43-a821-bcbf8622c966', 'd1000000-0000-0000-0000-000000000060', 'VIP', 350.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('4b01f296-6264-5496-b1c8-2511700a4809', 'd1000000-0000-0000-0000-000000000060', 'CANCELLABLE', '2026-09-27T14:00:00+05:30', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000061', 'a1000000-0000-0000-0000-000000000002', 'b1000000-0000-0000-0000-000000000006', 'c1000000-0000-0000-0000-000000000022', '2026-09-27T17:05:00+05:30', '2026-09-27T19:30:00+05:30', '2D', 'COMPLETED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('edaf63ee-2ab4-5c85-b7e4-7df4fd095735', 'd1000000-0000-0000-0000-000000000061', 'REGULAR', 175.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('23aeb9d7-e8e8-5db3-aa2c-dd34b68c3936', 'd1000000-0000-0000-0000-000000000061', 'PREMIUM', 250.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('9dcb5d84-ea20-5fa2-b194-aa9a7f966d35', 'd1000000-0000-0000-0000-000000000061', 'VIP', 350.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('1631298d-159b-51cd-a501-93cb53ccfa8d', 'd1000000-0000-0000-0000-000000000061', 'CANCELLABLE', '2026-09-27T15:05:00+05:30', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000062', 'a1000000-0000-0000-0000-000000000006', 'b1000000-0000-0000-0000-000000000006', 'c1000000-0000-0000-0000-000000000023', '2026-09-27T17:20:00+05:30', '2026-09-27T19:05:00+05:30', '2D', 'COMPLETED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('87b99508-b714-5601-9abd-681434d6d756', 'd1000000-0000-0000-0000-000000000062', 'REGULAR', 175.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('a23b702a-2f18-5c68-a791-2e8cd678f068', 'd1000000-0000-0000-0000-000000000062', 'PREMIUM', 250.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('5fbb2dfa-a2ab-5bef-baab-ea5aa4bc005a', 'd1000000-0000-0000-0000-000000000062', 'VIP', 350.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('ba819964-320c-59c1-8532-945e9030c75f', 'd1000000-0000-0000-0000-000000000062', 'CANCELLABLE', '2026-09-27T15:20:00+05:30', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000063', 'a1000000-0000-0000-0000-000000000001', 'b1000000-0000-0000-0000-000000000006', 'c1000000-0000-0000-0000-000000000024', '2026-09-27T19:10:00+05:30', '2026-09-27T21:44:00+05:30', '2D', 'SCHEDULED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('ee4c9ba6-1805-592b-b53c-3d3c288a68be', 'd1000000-0000-0000-0000-000000000063', 'REGULAR', 175.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('f0efc79d-def2-5a65-8cae-1ca428ce6c10', 'd1000000-0000-0000-0000-000000000063', 'PREMIUM', 250.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('ffbe5c0e-8f9e-50dd-9b39-ca52d6fd8751', 'd1000000-0000-0000-0000-000000000063', 'VIP', 350.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('be28b02a-e3a9-5ebc-9313-521dcb5827fb', 'd1000000-0000-0000-0000-000000000063', 'CANCELLABLE', '2026-09-27T17:10:00+05:30', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000064', 'a1000000-0000-0000-0000-000000000006', 'b1000000-0000-0000-0000-000000000006', 'c1000000-0000-0000-0000-000000000022', '2026-09-27T19:50:00+05:30', '2026-09-27T21:35:00+05:30', '2D', 'SCHEDULED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('4e708595-8e3b-56b1-9f16-67f2b837cc7a', 'd1000000-0000-0000-0000-000000000064', 'REGULAR', 175.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('3deb1e86-483b-53da-ae9b-8f258befff19', 'd1000000-0000-0000-0000-000000000064', 'PREMIUM', 250.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('5eb4f02b-7a4d-5bfd-9ff0-b25fad0bbb53', 'd1000000-0000-0000-0000-000000000064', 'VIP', 350.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('eca26517-4421-5dcb-98c0-744b5b929682', 'd1000000-0000-0000-0000-000000000064', 'CANCELLABLE', '2026-09-27T17:50:00+05:30', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000065', 'a1000000-0000-0000-0000-000000000005', 'b1000000-0000-0000-0000-000000000006', 'c1000000-0000-0000-0000-000000000023', '2026-09-27T20:15:00+05:30', '2026-09-27T22:16:00+05:30', '2D', 'SCHEDULED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('37a0d3e2-aa6b-5c30-b9df-ae5129e3e724', 'd1000000-0000-0000-0000-000000000065', 'REGULAR', 175.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('6e015f70-119d-5264-ad0b-220ff307c098', 'd1000000-0000-0000-0000-000000000065', 'PREMIUM', 250.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('760736d6-855f-5597-b20e-84601b765ab5', 'd1000000-0000-0000-0000-000000000065', 'VIP', 350.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('96f1f1e0-a517-55b1-9444-8146dc588fd1', 'd1000000-0000-0000-0000-000000000065', 'CANCELLABLE', '2026-09-27T18:15:00+05:30', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000066', 'a1000000-0000-0000-0000-000000000003', 'b1000000-0000-0000-0000-000000000006', 'c1000000-0000-0000-0000-000000000022', '2026-09-27T22:00:00+05:30', '2026-09-28T00:34:00+05:30', '2D', 'SCHEDULED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('6624e896-ef5b-50da-888f-84a9717d8f89', 'd1000000-0000-0000-0000-000000000066', 'REGULAR', 175.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('094ce7c1-bbf6-5841-ac88-1892434a56cd', 'd1000000-0000-0000-0000-000000000066', 'PREMIUM', 250.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('6fde1a74-6e2a-5eb3-9b32-3c88cb4de7b6', 'd1000000-0000-0000-0000-000000000066', 'VIP', 350.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('480721de-1c2d-53e6-acea-c1296b5b358e', 'd1000000-0000-0000-0000-000000000066', 'CANCELLABLE', '2026-09-27T20:00:00+05:30', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000067', 'a1000000-0000-0000-0000-000000000001', 'b1000000-0000-0000-0000-000000000006', 'c1000000-0000-0000-0000-000000000024', '2026-09-27T22:20:00+05:30', '2026-09-28T00:54:00+05:30', '2D', 'SCHEDULED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('b42e3cf1-6121-5a00-a09b-730e356fd956', 'd1000000-0000-0000-0000-000000000067', 'REGULAR', 175.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('6e10d9ad-4d91-54c6-b310-915d871e7ccf', 'd1000000-0000-0000-0000-000000000067', 'PREMIUM', 250.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('5a9ba3a5-5d32-5288-b50d-2cabcde34419', 'd1000000-0000-0000-0000-000000000067', 'VIP', 350.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('670c9163-0010-544b-9c23-0359d8b949a2', 'd1000000-0000-0000-0000-000000000067', 'CANCELLABLE', '2026-09-27T20:20:00+05:30', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000068', 'a1000000-0000-0000-0000-000000000014', 'b1000000-0000-0000-0000-000000000006', 'c1000000-0000-0000-0000-000000000023', '2026-09-27T22:50:00+05:30', '2026-09-28T00:55:00+05:30', '2D', 'SCHEDULED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('aedb95e1-ba70-5b9b-9d7a-61f946876977', 'd1000000-0000-0000-0000-000000000068', 'REGULAR', 175.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('6e8f7dd8-60d5-58ab-bce1-f90983f5ac5f', 'd1000000-0000-0000-0000-000000000068', 'PREMIUM', 250.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('bd261b0b-6a34-51c3-a432-7dfae6f1c458', 'd1000000-0000-0000-0000-000000000068', 'VIP', 350.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('7fd56af8-275c-504c-8008-fea554720423', 'd1000000-0000-0000-0000-000000000068', 'CANCELLABLE', '2026-09-27T20:50:00+05:30', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000069', 'a1000000-0000-0000-0000-000000000002', 'b1000000-0000-0000-0000-000000000008', 'c1000000-0000-0000-0000-000000000027', '2026-09-27T11:30:00+05:30', '2026-09-27T13:55:00+05:30', '2D', 'COMPLETED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('a8fabdc1-be9d-52bd-9a21-3778fb108346', 'd1000000-0000-0000-0000-000000000069', 'REGULAR', 150.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('cdfe71d6-6658-593d-b230-4f85ad7f2870', 'd1000000-0000-0000-0000-000000000069', 'PREMIUM', 200.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('4a3d5ffd-8c82-57a8-849e-0b30d884922d', 'd1000000-0000-0000-0000-000000000069', 'VIP', 300.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('5746de15-c135-5ffa-adbd-4285c6f32e14', 'd1000000-0000-0000-0000-000000000069', 'NON_CANCELLABLE', NULL, 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000070', 'a1000000-0000-0000-0000-000000000002', 'b1000000-0000-0000-0000-000000000008', 'c1000000-0000-0000-0000-000000000027', '2026-09-27T14:45:00+05:30', '2026-09-27T17:10:00+05:30', '2D', 'COMPLETED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('67975fca-8ada-5d38-abc2-0d65fe569d25', 'd1000000-0000-0000-0000-000000000070', 'REGULAR', 150.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('26faf303-5747-5321-b8a0-ee878fc6e80f', 'd1000000-0000-0000-0000-000000000070', 'PREMIUM', 200.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('cbc5011c-c194-59af-9aa6-da34176c97fd', 'd1000000-0000-0000-0000-000000000070', 'VIP', 300.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('88697b10-d96c-575f-8302-717d9282721b', 'd1000000-0000-0000-0000-000000000070', 'NON_CANCELLABLE', NULL, 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000071', 'a1000000-0000-0000-0000-000000000002', 'b1000000-0000-0000-0000-000000000008', 'c1000000-0000-0000-0000-000000000027', '2026-09-27T18:30:00+05:30', '2026-09-27T20:55:00+05:30', '2D', 'SCHEDULED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('969c9de2-c49b-5321-a8f2-772af0f2e398', 'd1000000-0000-0000-0000-000000000071', 'REGULAR', 150.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('e5d5be57-09b8-5872-97b4-21dbd739b2d5', 'd1000000-0000-0000-0000-000000000071', 'PREMIUM', 200.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('60a81846-3a80-5d6e-b0fa-4a1b2c2e9009', 'd1000000-0000-0000-0000-000000000071', 'VIP', 300.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('11d3dc0d-fe32-54ab-890b-eaeb6668f388', 'd1000000-0000-0000-0000-000000000071', 'NON_CANCELLABLE', NULL, 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000072', 'a1000000-0000-0000-0000-000000000002', 'b1000000-0000-0000-0000-000000000008', 'c1000000-0000-0000-0000-000000000027', '2026-09-27T22:00:00+05:30', '2026-09-28T00:25:00+05:30', '2D', 'SCHEDULED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('4a7d16fb-5570-53cc-849b-ec91ec832962', 'd1000000-0000-0000-0000-000000000072', 'REGULAR', 150.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('65b7a1cc-7710-5699-802a-36d59bfb22a2', 'd1000000-0000-0000-0000-000000000072', 'PREMIUM', 200.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('5fb34eb1-3c25-5578-89bc-f9e9107f866d', 'd1000000-0000-0000-0000-000000000072', 'VIP', 300.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('0591ca63-8680-5905-8a1d-c54e1dd9f4fa', 'd1000000-0000-0000-0000-000000000072', 'NON_CANCELLABLE', NULL, 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000073', 'a1000000-0000-0000-0000-000000000003', 'b1000000-0000-0000-0000-000000000008', 'c1000000-0000-0000-0000-000000000028', '2026-09-27T11:30:00+05:30', '2026-09-27T14:04:00+05:30', '2D', 'COMPLETED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('6df9ac4e-e8ba-54b1-bcfd-955b1adfb997', 'd1000000-0000-0000-0000-000000000073', 'REGULAR', 150.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('9a4d9ffd-ca5c-58e9-a127-1ca2fb2457ad', 'd1000000-0000-0000-0000-000000000073', 'PREMIUM', 200.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('2ac02704-d098-5b94-8f84-5228a402d5cf', 'd1000000-0000-0000-0000-000000000073', 'VIP', 300.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('f0dfdb85-f181-5f5a-8c2f-87bdf0767924', 'd1000000-0000-0000-0000-000000000073', 'NON_CANCELLABLE', NULL, 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000074', 'a1000000-0000-0000-0000-000000000003', 'b1000000-0000-0000-0000-000000000008', 'c1000000-0000-0000-0000-000000000028', '2026-09-27T14:45:00+05:30', '2026-09-27T17:19:00+05:30', '2D', 'COMPLETED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('8c2142f1-c216-55b2-ac6a-62d53c3e1dd4', 'd1000000-0000-0000-0000-000000000074', 'REGULAR', 150.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('c421a5fb-82cb-5438-b9ce-aefb65b0ff0f', 'd1000000-0000-0000-0000-000000000074', 'PREMIUM', 200.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('dad53a53-889f-51a2-9eab-c3acf1bc45fc', 'd1000000-0000-0000-0000-000000000074', 'VIP', 300.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('8db20fa4-eb2a-59bb-b62e-6e2705fc0318', 'd1000000-0000-0000-0000-000000000074', 'NON_CANCELLABLE', NULL, 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000075', 'a1000000-0000-0000-0000-000000000003', 'b1000000-0000-0000-0000-000000000008', 'c1000000-0000-0000-0000-000000000028', '2026-09-27T18:30:00+05:30', '2026-09-27T21:04:00+05:30', '2D', 'SCHEDULED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('5283257c-07f1-5a36-809f-f0cb5a92c1ee', 'd1000000-0000-0000-0000-000000000075', 'REGULAR', 150.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('f95c8852-30d1-5b49-a71d-f7bef842785b', 'd1000000-0000-0000-0000-000000000075', 'PREMIUM', 200.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('6cf974dd-2e30-5c01-bfcb-e5fbdcc6da53', 'd1000000-0000-0000-0000-000000000075', 'VIP', 300.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('9cb51352-5962-5112-a776-ef454e27d05e', 'd1000000-0000-0000-0000-000000000075', 'NON_CANCELLABLE', NULL, 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000076', 'a1000000-0000-0000-0000-000000000003', 'b1000000-0000-0000-0000-000000000008', 'c1000000-0000-0000-0000-000000000028', '2026-09-27T22:00:00+05:30', '2026-09-28T00:34:00+05:30', '2D', 'SCHEDULED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('e1846fe6-21bd-5288-897a-e6297e471e57', 'd1000000-0000-0000-0000-000000000076', 'REGULAR', 150.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('5755fbbc-5924-5cf3-8d59-cb28be115cdb', 'd1000000-0000-0000-0000-000000000076', 'PREMIUM', 200.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('dab08d80-4ea0-5acf-976d-85d30e5c4a40', 'd1000000-0000-0000-0000-000000000076', 'VIP', 300.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('014566cb-2f4f-5ff2-a745-5536e7b2c7f0', 'd1000000-0000-0000-0000-000000000076', 'NON_CANCELLABLE', NULL, 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000077', 'a1000000-0000-0000-0000-000000000001', 'b1000000-0000-0000-0000-000000000008', 'c1000000-0000-0000-0000-000000000029', '2026-09-27T11:30:00+05:30', '2026-09-27T14:04:00+05:30', '2D', 'COMPLETED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('c447c0fc-8d32-5c45-97f3-df1fdeefa13e', 'd1000000-0000-0000-0000-000000000077', 'REGULAR', 150.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('f0de7dd4-818b-55a2-8370-a489b6de4692', 'd1000000-0000-0000-0000-000000000077', 'PREMIUM', 200.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('05403580-1941-5789-871f-53a5085de46d', 'd1000000-0000-0000-0000-000000000077', 'VIP', 300.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('9dd7aacf-3e32-5787-98db-6d6bfa739645', 'd1000000-0000-0000-0000-000000000077', 'NON_CANCELLABLE', NULL, 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000078', 'a1000000-0000-0000-0000-000000000001', 'b1000000-0000-0000-0000-000000000008', 'c1000000-0000-0000-0000-000000000029', '2026-09-27T14:45:00+05:30', '2026-09-27T17:19:00+05:30', '2D', 'COMPLETED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('f261c4fe-f47d-5a26-8636-983f0f0fbc59', 'd1000000-0000-0000-0000-000000000078', 'REGULAR', 150.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('d83c07e0-a04d-5cce-8644-a296011d3382', 'd1000000-0000-0000-0000-000000000078', 'PREMIUM', 200.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('f9e6aca2-ec91-53c1-8eed-ad8abfe6d1e3', 'd1000000-0000-0000-0000-000000000078', 'VIP', 300.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('157b5852-a9c3-5aaa-9c7d-df3d1aee288d', 'd1000000-0000-0000-0000-000000000078', 'NON_CANCELLABLE', NULL, 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000079', 'a1000000-0000-0000-0000-000000000001', 'b1000000-0000-0000-0000-000000000008', 'c1000000-0000-0000-0000-000000000029', '2026-09-27T18:30:00+05:30', '2026-09-27T21:04:00+05:30', '2D', 'SCHEDULED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('ffadde86-6de7-5611-8790-c190fc76169d', 'd1000000-0000-0000-0000-000000000079', 'REGULAR', 150.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('66f6dfff-5e53-5cba-b8ee-a500a4495f76', 'd1000000-0000-0000-0000-000000000079', 'PREMIUM', 200.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('953d4dc9-19cd-5d50-91d6-70d1d782d07f', 'd1000000-0000-0000-0000-000000000079', 'VIP', 300.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('eecfb5b5-1506-52ef-8aba-c14fd8c59407', 'd1000000-0000-0000-0000-000000000079', 'NON_CANCELLABLE', NULL, 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000080', 'a1000000-0000-0000-0000-000000000001', 'b1000000-0000-0000-0000-000000000008', 'c1000000-0000-0000-0000-000000000029', '2026-09-27T22:00:00+05:30', '2026-09-28T00:34:00+05:30', '2D', 'SCHEDULED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('531e168e-1327-56ed-8d82-c10191f86305', 'd1000000-0000-0000-0000-000000000080', 'REGULAR', 150.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('d90a8084-672d-56c1-a37b-994fa1f57082', 'd1000000-0000-0000-0000-000000000080', 'PREMIUM', 200.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('3357ab45-2d2d-5cfc-98a3-d80b05f859de', 'd1000000-0000-0000-0000-000000000080', 'VIP', 300.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('4c0a68e8-3ca1-5d3d-af0a-37ed694f7bea', 'd1000000-0000-0000-0000-000000000080', 'NON_CANCELLABLE', NULL, 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000081', 'a1000000-0000-0000-0000-000000000005', 'b1000000-0000-0000-0000-000000000005', 'c1000000-0000-0000-0000-000000000018', '2026-09-27T14:25:00+05:30', '2026-09-27T16:26:00+05:30', '2D', 'COMPLETED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('9a795af5-658d-5210-995d-6cb8d276d478', 'd1000000-0000-0000-0000-000000000081', 'REGULAR', 175.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('6296c329-7ffa-5b2a-94a1-84888cdee87b', 'd1000000-0000-0000-0000-000000000081', 'PREMIUM', 250.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('25ea4077-af57-54f9-a5a6-bbdc30d63542', 'd1000000-0000-0000-0000-000000000081', 'VIP', 350.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('915f4750-7a46-53e7-b2c8-664692df9eef', 'd1000000-0000-0000-0000-000000000081', 'CANCELLABLE', '2026-09-27T12:25:00+05:30', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000082', 'a1000000-0000-0000-0000-000000000004', 'b1000000-0000-0000-0000-000000000005', 'c1000000-0000-0000-0000-000000000019', '2026-09-27T16:05:00+05:30', '2026-09-27T18:40:00+05:30', '2D', 'COMPLETED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('96e79c0a-8b80-5025-bfbd-057d031cd37e', 'd1000000-0000-0000-0000-000000000082', 'REGULAR', 175.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('7387cdb4-3c6b-5807-8872-09a93e232290', 'd1000000-0000-0000-0000-000000000082', 'PREMIUM', 250.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('27555bb7-54a1-5475-8768-1dc93057a47d', 'd1000000-0000-0000-0000-000000000082', 'VIP', 350.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('d4b849e6-d669-5dbc-a0ae-905db2de7b3d', 'd1000000-0000-0000-0000-000000000082', 'CANCELLABLE', '2026-09-27T14:05:00+05:30', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000083', 'a1000000-0000-0000-0000-000000000002', 'b1000000-0000-0000-0000-000000000005', 'c1000000-0000-0000-0000-000000000018', '2026-09-27T17:00:00+05:30', '2026-09-27T19:25:00+05:30', '2D', 'COMPLETED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('d004f37c-59f1-58ed-9013-20898743faf7', 'd1000000-0000-0000-0000-000000000083', 'REGULAR', 175.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('a44cc82f-1c4c-5c46-a941-b98b5fe0a7df', 'd1000000-0000-0000-0000-000000000083', 'PREMIUM', 250.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('d139806e-ecaa-5d41-a598-001a55a32ede', 'd1000000-0000-0000-0000-000000000083', 'VIP', 350.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('50e96430-064c-5d87-bb08-4d1882377eab', 'd1000000-0000-0000-0000-000000000083', 'CANCELLABLE', '2026-09-27T15:00:00+05:30', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000084', 'a1000000-0000-0000-0000-000000000006', 'b1000000-0000-0000-0000-000000000005', 'c1000000-0000-0000-0000-000000000020', '2026-09-27T17:20:00+05:30', '2026-09-27T19:05:00+05:30', '2D', 'COMPLETED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('7424ecb8-16a6-5712-a8da-5ac1b276417d', 'd1000000-0000-0000-0000-000000000084', 'REGULAR', 175.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('563159f4-93e4-5d0d-af10-512d70e3e91a', 'd1000000-0000-0000-0000-000000000084', 'PREMIUM', 250.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('682e9d06-b66c-5821-b629-0c76df038f35', 'd1000000-0000-0000-0000-000000000084', 'VIP', 350.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('3a938fbc-a2c7-5c05-8963-a92dd399865e', 'd1000000-0000-0000-0000-000000000084', 'CANCELLABLE', '2026-09-27T15:20:00+05:30', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000085', 'a1000000-0000-0000-0000-000000000001', 'b1000000-0000-0000-0000-000000000005', 'c1000000-0000-0000-0000-000000000019', '2026-09-27T19:20:00+05:30', '2026-09-27T21:54:00+05:30', '2D', 'SCHEDULED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('608dc6b1-1e02-593d-b62f-b93bbb6ae85f', 'd1000000-0000-0000-0000-000000000085', 'REGULAR', 175.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('68de87da-6aef-58ad-84d5-0f13eeaf44d9', 'd1000000-0000-0000-0000-000000000085', 'PREMIUM', 250.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('6febab30-f2d7-573e-be8e-7068bc15c450', 'd1000000-0000-0000-0000-000000000085', 'VIP', 350.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('2d437b54-d5c0-51e9-9ce4-fadc7551acc4', 'd1000000-0000-0000-0000-000000000085', 'CANCELLABLE', '2026-09-27T17:20:00+05:30', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000086', 'a1000000-0000-0000-0000-000000000005', 'b1000000-0000-0000-0000-000000000005', 'c1000000-0000-0000-0000-000000000018', '2026-09-27T20:05:00+05:30', '2026-09-27T22:06:00+05:30', '2D', 'SCHEDULED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('cc093e5e-fd52-52fa-ae72-657bca4be42c', 'd1000000-0000-0000-0000-000000000086', 'REGULAR', 175.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('44adff62-e15f-5bd0-a164-f1340dd42069', 'd1000000-0000-0000-0000-000000000086', 'PREMIUM', 250.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('ad17afaf-f517-5755-95c9-04639cce1a3b', 'd1000000-0000-0000-0000-000000000086', 'VIP', 350.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('6b715d08-66a2-543b-ad38-b43d01c7e9e1', 'd1000000-0000-0000-0000-000000000086', 'CANCELLABLE', '2026-09-27T18:05:00+05:30', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000087', 'a1000000-0000-0000-0000-000000000001', 'b1000000-0000-0000-0000-000000000005', 'c1000000-0000-0000-0000-000000000018', '2026-09-27T22:30:00+05:30', '2026-09-28T01:04:00+05:30', '2D', 'SCHEDULED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('93d490b4-baec-5010-88fc-12601ce131f3', 'd1000000-0000-0000-0000-000000000087', 'REGULAR', 175.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('0892a130-c8f0-5335-8b2a-7b183babac4c', 'd1000000-0000-0000-0000-000000000087', 'PREMIUM', 250.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('c9811863-2232-5d2c-a3cd-ae968c15397c', 'd1000000-0000-0000-0000-000000000087', 'VIP', 350.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('2d84345e-96ab-5e6a-a8dc-1c1c68f55abd', 'd1000000-0000-0000-0000-000000000087', 'CANCELLABLE', '2026-09-27T20:30:00+05:30', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000088', 'a1000000-0000-0000-0000-000000000006', 'b1000000-0000-0000-0000-000000000005', 'c1000000-0000-0000-0000-000000000019', '2026-09-27T22:50:00+05:30', '2026-09-28T00:35:00+05:30', '2D', 'SCHEDULED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('0f7de3d5-a72b-561f-9e3d-ca6d91104d2e', 'd1000000-0000-0000-0000-000000000088', 'REGULAR', 175.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('94a6a436-0065-58a8-a4a3-91a4472e6845', 'd1000000-0000-0000-0000-000000000088', 'PREMIUM', 250.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('2809904c-219e-55f9-bf5c-f89652c216d8', 'd1000000-0000-0000-0000-000000000088', 'VIP', 350.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('6658dc69-7fde-50fe-b1e8-3b1a0eb3d368', 'd1000000-0000-0000-0000-000000000088', 'CANCELLABLE', '2026-09-27T20:50:00+05:30', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000089', 'a1000000-0000-0000-0000-000000000005', 'b1000000-0000-0000-0000-000000000004', 'c1000000-0000-0000-0000-000000000014', '2026-09-27T10:05:00+05:30', '2026-09-27T12:06:00+05:30', '2D', 'COMPLETED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('eeccd4aa-0e75-5987-8d8f-765060e133b2', 'd1000000-0000-0000-0000-000000000089', 'REGULAR', 175.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('97df5055-e6b9-54d6-b704-52de84876da0', 'd1000000-0000-0000-0000-000000000089', 'PREMIUM', 250.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('1855d79b-6681-5add-b7cb-c24e90180f3a', 'd1000000-0000-0000-0000-000000000089', 'VIP', 350.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('f04d3f36-d9b8-54e7-8b80-5d1ca328d69d', 'd1000000-0000-0000-0000-000000000089', 'CANCELLABLE', '2026-09-27T08:05:00+05:30', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000090', 'a1000000-0000-0000-0000-000000000008', 'b1000000-0000-0000-0000-000000000004', 'c1000000-0000-0000-0000-000000000014', '2026-09-27T12:55:00+05:30', '2026-09-27T14:53:00+05:30', '2D', 'COMPLETED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('b8d0e4aa-e49f-5bb6-806d-834e51946e95', 'd1000000-0000-0000-0000-000000000090', 'REGULAR', 175.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('61d3f40a-194a-57a9-9373-47b9104eebcd', 'd1000000-0000-0000-0000-000000000090', 'PREMIUM', 250.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('df56224d-7ecb-530a-a9bc-af52174c7fff', 'd1000000-0000-0000-0000-000000000090', 'VIP', 350.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('8141861f-0cad-51b6-9e42-44a84efe4145', 'd1000000-0000-0000-0000-000000000090', 'CANCELLABLE', '2026-09-27T10:55:00+05:30', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000091', 'a1000000-0000-0000-0000-000000000005', 'b1000000-0000-0000-0000-000000000004', 'c1000000-0000-0000-0000-000000000014', '2026-09-27T15:30:00+05:30', '2026-09-27T17:31:00+05:30', '2D', 'COMPLETED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('59484af9-461f-53fa-80ea-ce765c8b7509', 'd1000000-0000-0000-0000-000000000091', 'REGULAR', 175.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('9a9dbd6b-55fe-5fe6-af2f-df100f879436', 'd1000000-0000-0000-0000-000000000091', 'PREMIUM', 250.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('f4e0e14c-b14c-5afe-a470-9b3d9da0422d', 'd1000000-0000-0000-0000-000000000091', 'VIP', 350.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('84e399d4-f134-58b5-87e9-5bdd236c9485', 'd1000000-0000-0000-0000-000000000091', 'CANCELLABLE', '2026-09-27T13:30:00+05:30', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000092', 'a1000000-0000-0000-0000-000000000001', 'b1000000-0000-0000-0000-000000000004', 'c1000000-0000-0000-0000-000000000015', '2026-09-27T16:10:00+05:30', '2026-09-27T18:44:00+05:30', '2D', 'COMPLETED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('b9a01955-7206-51c9-9c94-4da5de61cc2e', 'd1000000-0000-0000-0000-000000000092', 'REGULAR', 175.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('a03c32ff-efc0-5d92-9e55-87deb021751b', 'd1000000-0000-0000-0000-000000000092', 'PREMIUM', 250.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('fde3062b-2b7e-5311-b725-8e0209514c9f', 'd1000000-0000-0000-0000-000000000092', 'VIP', 350.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('c1c28128-89fd-541f-ad16-16aa70613c43', 'd1000000-0000-0000-0000-000000000092', 'CANCELLABLE', '2026-09-27T14:10:00+05:30', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000093', 'a1000000-0000-0000-0000-000000000002', 'b1000000-0000-0000-0000-000000000004', 'c1000000-0000-0000-0000-000000000014', '2026-09-27T18:45:00+05:30', '2026-09-27T21:10:00+05:30', '2D', 'SCHEDULED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('ec6bfe33-80b8-5403-af70-ab5d53227e20', 'd1000000-0000-0000-0000-000000000093', 'REGULAR', 175.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('dc7d08b1-319d-53c3-9a0e-fc238db3271f', 'd1000000-0000-0000-0000-000000000093', 'PREMIUM', 250.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('b677774d-1b1e-5818-b25b-8926b18cc48f', 'd1000000-0000-0000-0000-000000000093', 'VIP', 350.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('caf743a3-1dae-5651-90e5-6e10650b3b96', 'd1000000-0000-0000-0000-000000000093', 'CANCELLABLE', '2026-09-27T16:45:00+05:30', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000094', 'a1000000-0000-0000-0000-000000000005', 'b1000000-0000-0000-0000-000000000004', 'c1000000-0000-0000-0000-000000000015', '2026-09-27T20:15:00+05:30', '2026-09-27T22:16:00+05:30', '2D', 'SCHEDULED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('3492202e-0f0f-5ed5-8f63-9a50dd1cb5ca', 'd1000000-0000-0000-0000-000000000094', 'REGULAR', 175.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('bbb55d22-4572-5ff6-9313-668bf198ad3c', 'd1000000-0000-0000-0000-000000000094', 'PREMIUM', 250.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('1071e3c6-cf19-534f-b0c1-894056e96e7b', 'd1000000-0000-0000-0000-000000000094', 'VIP', 350.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('f41c9e8e-4664-5dd5-8bbd-35aab5a901d9', 'd1000000-0000-0000-0000-000000000094', 'CANCELLABLE', '2026-09-27T18:15:00+05:30', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000095', 'a1000000-0000-0000-0000-000000000003', 'b1000000-0000-0000-0000-000000000004', 'c1000000-0000-0000-0000-000000000014', '2026-09-27T21:45:00+05:30', '2026-09-28T00:19:00+05:30', '2D', 'SCHEDULED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('69bdf64a-ef17-57b9-af4c-0deea4e04d0c', 'd1000000-0000-0000-0000-000000000095', 'REGULAR', 175.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('c01efbc6-b454-5651-bff4-f848af02575a', 'd1000000-0000-0000-0000-000000000095', 'PREMIUM', 250.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('af45e443-4af4-5558-93b3-5108635973d4', 'd1000000-0000-0000-0000-000000000095', 'VIP', 350.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('469dfd00-d17f-5380-837f-c9a2df560592', 'd1000000-0000-0000-0000-000000000095', 'CANCELLABLE', '2026-09-27T19:45:00+05:30', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000096', 'a1000000-0000-0000-0000-000000000001', 'b1000000-0000-0000-0000-000000000004', 'c1000000-0000-0000-0000-000000000016', '2026-09-27T22:15:00+05:30', '2026-09-28T00:49:00+05:30', '2D', 'SCHEDULED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('ebfca1c5-570b-5bf3-84c0-49ec80dd2926', 'd1000000-0000-0000-0000-000000000096', 'REGULAR', 175.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('c01535ed-01f8-54c7-bb8a-5d4b01c36c02', 'd1000000-0000-0000-0000-000000000096', 'PREMIUM', 250.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('3d41cc4e-fd16-596d-8262-360568fa9f05', 'd1000000-0000-0000-0000-000000000096', 'VIP', 350.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('12934add-dce6-5c32-ab66-1c3cc44b5e7a', 'd1000000-0000-0000-0000-000000000096', 'CANCELLABLE', '2026-09-27T20:15:00+05:30', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000097', 'a1000000-0000-0000-0000-000000000001', 'b1000000-0000-0000-0000-000000000007', 'c1000000-0000-0000-0000-000000000025', '2026-09-27T11:30:00+05:30', '2026-09-27T14:04:00+05:30', '2D', 'COMPLETED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('d48866c1-b8de-517b-906b-bb772e4e8b16', 'd1000000-0000-0000-0000-000000000097', 'REGULAR', 150.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('7927c46e-ca9a-5dd1-8a83-f2f02cc6f8ac', 'd1000000-0000-0000-0000-000000000097', 'PREMIUM', 200.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('e75bb251-2f2f-5ec3-a09f-86d0f191b900', 'd1000000-0000-0000-0000-000000000097', 'VIP', 300.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('09c17936-e21f-561e-939d-16c007e103e1', 'd1000000-0000-0000-0000-000000000097', 'NON_CANCELLABLE', NULL, 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000098', 'a1000000-0000-0000-0000-000000000001', 'b1000000-0000-0000-0000-000000000007', 'c1000000-0000-0000-0000-000000000025', '2026-09-27T14:45:00+05:30', '2026-09-27T17:19:00+05:30', '2D', 'COMPLETED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('2666723f-b26f-59c4-a119-9000fc4b8e44', 'd1000000-0000-0000-0000-000000000098', 'REGULAR', 150.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('d8aa2e20-c938-5a58-8f1a-7ac3cda1537f', 'd1000000-0000-0000-0000-000000000098', 'PREMIUM', 200.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('ea486f56-b90b-5b76-b2ba-09ccf55846ee', 'd1000000-0000-0000-0000-000000000098', 'VIP', 300.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('dd24552c-dc89-5a5d-8a33-b299c02d3e3f', 'd1000000-0000-0000-0000-000000000098', 'NON_CANCELLABLE', NULL, 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000099', 'a1000000-0000-0000-0000-000000000001', 'b1000000-0000-0000-0000-000000000007', 'c1000000-0000-0000-0000-000000000025', '2026-09-27T18:30:00+05:30', '2026-09-27T21:04:00+05:30', '2D', 'SCHEDULED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('1497123b-719a-5197-bafb-a14799a1dcd5', 'd1000000-0000-0000-0000-000000000099', 'REGULAR', 150.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('219f8b24-7c24-5b3a-b158-3a8be511f64d', 'd1000000-0000-0000-0000-000000000099', 'PREMIUM', 200.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('2f61dac3-1652-59bb-841c-f1fdb126afce', 'd1000000-0000-0000-0000-000000000099', 'VIP', 300.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('35028419-57be-5591-9eee-4296ee3c7395', 'd1000000-0000-0000-0000-000000000099', 'NON_CANCELLABLE', NULL, 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000100', 'a1000000-0000-0000-0000-000000000001', 'b1000000-0000-0000-0000-000000000007', 'c1000000-0000-0000-0000-000000000025', '2026-09-27T22:00:00+05:30', '2026-09-28T00:34:00+05:30', '2D', 'SCHEDULED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('61d501ed-575e-5ef6-99a8-bf796fafd405', 'd1000000-0000-0000-0000-000000000100', 'REGULAR', 150.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('f82bf51f-9288-5b46-b1ba-07c46f0059c5', 'd1000000-0000-0000-0000-000000000100', 'PREMIUM', 200.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('e7cc6e5b-1c04-55c7-8199-e48b251b015c', 'd1000000-0000-0000-0000-000000000100', 'VIP', 300.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('05f23050-20a8-539c-a138-3a32d45167ef', 'd1000000-0000-0000-0000-000000000100', 'NON_CANCELLABLE', NULL, 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000101', 'a1000000-0000-0000-0000-000000000003', 'b1000000-0000-0000-0000-000000000007', 'c1000000-0000-0000-0000-000000000026', '2026-09-27T11:30:00+05:30', '2026-09-27T14:04:00+05:30', '2D', 'COMPLETED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('2b1cd353-e200-5d57-ac7f-1e2f996fb16d', 'd1000000-0000-0000-0000-000000000101', 'REGULAR', 150.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('225df6ea-41b1-5d1d-89e5-bc5fb312a3d3', 'd1000000-0000-0000-0000-000000000101', 'PREMIUM', 200.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('60857483-dca3-5809-b9b9-1acc8f1e365d', 'd1000000-0000-0000-0000-000000000101', 'VIP', 300.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('d5484163-75c4-5f14-90ab-81de4bdd0b9a', 'd1000000-0000-0000-0000-000000000101', 'NON_CANCELLABLE', NULL, 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000102', 'a1000000-0000-0000-0000-000000000003', 'b1000000-0000-0000-0000-000000000007', 'c1000000-0000-0000-0000-000000000026', '2026-09-27T14:45:00+05:30', '2026-09-27T17:19:00+05:30', '2D', 'COMPLETED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('bfd33749-ba5f-54f0-b6af-79ddc7c3df30', 'd1000000-0000-0000-0000-000000000102', 'REGULAR', 150.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('f1f6d794-64c5-51a4-9404-3163b6396a36', 'd1000000-0000-0000-0000-000000000102', 'PREMIUM', 200.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('b3bf1712-5031-57ad-8ebb-5f866d788675', 'd1000000-0000-0000-0000-000000000102', 'VIP', 300.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('afac6690-cddf-5db4-a95a-138769ec462a', 'd1000000-0000-0000-0000-000000000102', 'NON_CANCELLABLE', NULL, 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000103', 'a1000000-0000-0000-0000-000000000003', 'b1000000-0000-0000-0000-000000000007', 'c1000000-0000-0000-0000-000000000026', '2026-09-27T18:30:00+05:30', '2026-09-27T21:04:00+05:30', '2D', 'SCHEDULED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('f9113d85-77be-591b-aff3-59998f55b331', 'd1000000-0000-0000-0000-000000000103', 'REGULAR', 150.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('7ebd1a68-4186-5401-94fa-502357c3aa54', 'd1000000-0000-0000-0000-000000000103', 'PREMIUM', 200.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('af02428f-1cde-5503-a338-bc0d8de0d19f', 'd1000000-0000-0000-0000-000000000103', 'VIP', 300.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('b67fc773-6095-5fd4-a2da-fd41bd0adfde', 'd1000000-0000-0000-0000-000000000103', 'NON_CANCELLABLE', NULL, 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000104', 'a1000000-0000-0000-0000-000000000003', 'b1000000-0000-0000-0000-000000000007', 'c1000000-0000-0000-0000-000000000026', '2026-09-27T22:00:00+05:30', '2026-09-28T00:34:00+05:30', '2D', 'SCHEDULED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('c938ba34-144c-524a-95f5-e8395bcd9967', 'd1000000-0000-0000-0000-000000000104', 'REGULAR', 150.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('ae803708-655f-5608-afce-692e40cca85d', 'd1000000-0000-0000-0000-000000000104', 'PREMIUM', 200.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('f9cab621-d3e0-5995-9cb0-46e95550d4e9', 'd1000000-0000-0000-0000-000000000104', 'VIP', 300.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('51b96f8a-94f5-5e5a-9316-1d0a6d446672', 'd1000000-0000-0000-0000-000000000104', 'NON_CANCELLABLE', NULL, 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000105', 'a1000000-0000-0000-0000-000000000005', 'b1000000-0000-0000-0000-000000000010', 'c1000000-0000-0000-0000-000000000034', '2026-09-27T14:15:00+05:30', '2026-09-27T16:16:00+05:30', '4K Dolby Atmos', 'COMPLETED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('e0398563-f99e-587f-8948-fb357bd86941', 'd1000000-0000-0000-0000-000000000105', 'REGULAR', 150.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('6dada417-7c45-5b29-9d7c-ef66a6ba6d7f', 'd1000000-0000-0000-0000-000000000105', 'PREMIUM', 200.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('fee65151-aa4b-5421-aebb-ffa0e58e5502', 'd1000000-0000-0000-0000-000000000105', 'VIP', 300.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('5e5ead84-7b32-5aa9-ae3a-96ce29b76345', 'd1000000-0000-0000-0000-000000000105', 'NON_CANCELLABLE', NULL, 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000106', 'a1000000-0000-0000-0000-000000000001', 'b1000000-0000-0000-0000-000000000010', 'c1000000-0000-0000-0000-000000000035', '2026-09-27T14:30:00+05:30', '2026-09-27T17:04:00+05:30', '2D Dolby 7.1', 'COMPLETED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('0d3a9ec4-c316-53b5-abe6-5d5f0c7c85d5', 'd1000000-0000-0000-0000-000000000106', 'REGULAR', 150.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('e3df775b-c0ec-5ca3-addc-e34a7a8de0ca', 'd1000000-0000-0000-0000-000000000106', 'PREMIUM', 200.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('8fb1c922-44f9-5413-9e62-e7263d53d22b', 'd1000000-0000-0000-0000-000000000106', 'VIP', 300.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('b4d1ebe2-081b-5fff-a200-44e78ea10457', 'd1000000-0000-0000-0000-000000000106', 'NON_CANCELLABLE', NULL, 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000107', 'a1000000-0000-0000-0000-000000000005', 'b1000000-0000-0000-0000-000000000010', 'c1000000-0000-0000-0000-000000000034', '2026-09-27T18:45:00+05:30', '2026-09-27T20:46:00+05:30', '4K Dolby Atmos', 'SCHEDULED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('58f7b7e2-f5f4-53c9-a495-088c77e3cfd6', 'd1000000-0000-0000-0000-000000000107', 'REGULAR', 150.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('ba50595f-5481-5ed4-9622-6f268b2945b7', 'd1000000-0000-0000-0000-000000000107', 'PREMIUM', 200.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('a7f54722-3cfc-54bf-8639-976847d7b239', 'd1000000-0000-0000-0000-000000000107', 'VIP', 300.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('42e82316-d37a-52f8-a19b-679456d67c4e', 'd1000000-0000-0000-0000-000000000107', 'NON_CANCELLABLE', NULL, 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000108', 'a1000000-0000-0000-0000-000000000001', 'b1000000-0000-0000-0000-000000000010', 'c1000000-0000-0000-0000-000000000034', '2026-09-27T21:30:00+05:30', '2026-09-28T00:04:00+05:30', '4K Dolby Atmos', 'SCHEDULED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('1cb0f1ba-25c7-5e0d-b34b-40fba16471a3', 'd1000000-0000-0000-0000-000000000108', 'REGULAR', 150.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('70c57b6a-c14b-5c4c-9e7a-49a1c6261ea4', 'd1000000-0000-0000-0000-000000000108', 'PREMIUM', 200.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('efd8e478-436e-5652-8967-3d784ec8d555', 'd1000000-0000-0000-0000-000000000108', 'VIP', 300.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('c6b40357-b8ee-55ff-b0ea-234967c631ea', 'd1000000-0000-0000-0000-000000000108', 'NON_CANCELLABLE', NULL, 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000109', 'a1000000-0000-0000-0000-000000000002', 'b1000000-0000-0000-0000-000000000010', 'c1000000-0000-0000-0000-000000000035', '2026-09-27T21:45:00+05:30', '2026-09-28T00:10:00+05:30', '2D Dolby 7.1', 'SCHEDULED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('ed43b07c-7336-529b-a819-ea69cadedc1e', 'd1000000-0000-0000-0000-000000000109', 'REGULAR', 150.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('5134d441-71ca-5cf8-838a-b11bfe153c3a', 'd1000000-0000-0000-0000-000000000109', 'PREMIUM', 200.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('e0de9ddb-30a7-5ef5-9f88-e3b391d7880e', 'd1000000-0000-0000-0000-000000000109', 'VIP', 300.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('2a6454d3-8c10-5b6e-afc3-87a6359c3eb1', 'd1000000-0000-0000-0000-000000000109', 'NON_CANCELLABLE', NULL, 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000110', 'a1000000-0000-0000-0000-000000000006', 'b1000000-0000-0000-0000-000000000009', 'c1000000-0000-0000-0000-000000000030', '2026-09-27T11:05:00+05:30', '2026-09-27T12:50:00+05:30', '4K Laser Dolby Atmos', 'COMPLETED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('3ef752f0-073e-5d57-90bd-00127efa6013', 'd1000000-0000-0000-0000-000000000110', 'REGULAR', 160.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('7f580089-b806-5d90-9c86-dae40283e601', 'd1000000-0000-0000-0000-000000000110', 'PREMIUM', 230.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('155c16a9-fb1a-5071-9072-97fc95e9fea8', 'd1000000-0000-0000-0000-000000000110', 'VIP', 350.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('94c97b56-3f85-5468-afe5-4b434ea01987', 'd1000000-0000-0000-0000-000000000110', 'NON_CANCELLABLE', NULL, 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000111', 'a1000000-0000-0000-0000-000000000001', 'b1000000-0000-0000-0000-000000000009', 'c1000000-0000-0000-0000-000000000031', '2026-09-27T13:25:00+05:30', '2026-09-27T15:59:00+05:30', '2D', 'COMPLETED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('77696114-a61f-535a-b598-8ddeb0e6834d', 'd1000000-0000-0000-0000-000000000111', 'REGULAR', 160.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('e9946091-1c6b-5f2f-8e7f-913e9358395b', 'd1000000-0000-0000-0000-000000000111', 'PREMIUM', 230.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('6703d036-c093-5076-a594-adb012d2f580', 'd1000000-0000-0000-0000-000000000111', 'VIP', 350.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('3e33a7d7-684c-562b-a377-f126a48c0a87', 'd1000000-0000-0000-0000-000000000111', 'NON_CANCELLABLE', NULL, 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000112', 'a1000000-0000-0000-0000-000000000006', 'b1000000-0000-0000-0000-000000000009', 'c1000000-0000-0000-0000-000000000030', '2026-09-27T16:25:00+05:30', '2026-09-27T18:10:00+05:30', '4K Laser Dolby Atmos', 'COMPLETED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('cd88718f-35ce-58b7-8cb0-a852d111ff9d', 'd1000000-0000-0000-0000-000000000112', 'REGULAR', 160.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('e8075e38-52c4-528c-9b03-dd63489629a6', 'd1000000-0000-0000-0000-000000000112', 'PREMIUM', 230.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('0e8b0c5f-8da5-5517-aa66-375c10c87f1c', 'd1000000-0000-0000-0000-000000000112', 'VIP', 350.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('8f49a868-fd66-554c-b830-26a9bff0d1fa', 'd1000000-0000-0000-0000-000000000112', 'NON_CANCELLABLE', NULL, 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000113', 'a1000000-0000-0000-0000-000000000001', 'b1000000-0000-0000-0000-000000000009', 'c1000000-0000-0000-0000-000000000031', '2026-09-27T16:45:00+05:30', '2026-09-27T19:19:00+05:30', '2D', 'COMPLETED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('73e64128-1ead-52cf-b142-14d6a1cd9e92', 'd1000000-0000-0000-0000-000000000113', 'REGULAR', 160.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('ae7ea385-2aa9-5784-999b-8d51b03d1e7c', 'd1000000-0000-0000-0000-000000000113', 'PREMIUM', 230.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('edcff0b8-f683-51e7-ae4b-d6ffc332af0f', 'd1000000-0000-0000-0000-000000000113', 'VIP', 350.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('e10c8565-13f4-539d-b04b-aa889999a275', 'd1000000-0000-0000-0000-000000000113', 'NON_CANCELLABLE', NULL, 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000114', 'a1000000-0000-0000-0000-000000000002', 'b1000000-0000-0000-0000-000000000009', 'c1000000-0000-0000-0000-000000000032', '2026-09-27T19:00:00+05:30', '2026-09-27T21:25:00+05:30', '2D', 'SCHEDULED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('1130da5b-b8cd-516e-8afc-7a2d930f5c03', 'd1000000-0000-0000-0000-000000000114', 'REGULAR', 160.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('8fcfd804-bfe3-5704-b81e-5205bf5b5edb', 'd1000000-0000-0000-0000-000000000114', 'PREMIUM', 230.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('a7988ea0-c622-5d9d-9d21-fcb6c9e90390', 'd1000000-0000-0000-0000-000000000114', 'VIP', 350.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('9af5a708-f70c-5f12-94eb-5ad329ba0490', 'd1000000-0000-0000-0000-000000000114', 'NON_CANCELLABLE', NULL, 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000115', 'a1000000-0000-0000-0000-000000000006', 'b1000000-0000-0000-0000-000000000009', 'c1000000-0000-0000-0000-000000000030', '2026-09-27T22:00:00+05:30', '2026-09-27T23:45:00+05:30', '4K Laser Dolby Atmos', 'SCHEDULED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('f49b494c-8da9-55ce-9aed-458a28a40f82', 'd1000000-0000-0000-0000-000000000115', 'REGULAR', 160.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('828f7e1e-5e83-59dd-98f1-3f5137a6d20f', 'd1000000-0000-0000-0000-000000000115', 'PREMIUM', 230.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('862d0ab2-5211-5762-8951-6a2c704e2407', 'd1000000-0000-0000-0000-000000000115', 'VIP', 350.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('0b3136a3-2979-5e2b-b026-0aa4aa93c4c7', 'd1000000-0000-0000-0000-000000000115', 'NON_CANCELLABLE', NULL, 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('d1000000-0000-0000-0000-000000000116', 'a1000000-0000-0000-0000-000000000001', 'b1000000-0000-0000-0000-000000000009', 'c1000000-0000-0000-0000-000000000031', '2026-09-27T22:45:00+05:30', '2026-09-28T01:19:00+05:30', '2D', 'SCHEDULED', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('e00e2411-0351-5863-9954-49d56718a559', 'd1000000-0000-0000-0000-000000000116', 'REGULAR', 160.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('f31a2af0-fc7c-545a-8847-d9b61dc6fa66', 'd1000000-0000-0000-0000-000000000116', 'PREMIUM', 230.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('48e02384-c7db-5f8e-acea-24395b5a9d72', 'd1000000-0000-0000-0000-000000000116', 'VIP', 350.00, 'INR', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('117c0dd4-c1a0-5f68-9f6a-715019d13937', 'd1000000-0000-0000-0000-000000000116', 'NON_CANCELLABLE', NULL, 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;

COMMIT;


