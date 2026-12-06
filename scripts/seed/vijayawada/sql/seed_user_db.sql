-- BookNGo Vijayawada Seeder: User Service (user_db)
-- Idempotent seed script
-- Seeds 1 ADMIN and 10 THEATRE_OPERATOR accounts. Zero password-based CUSTOMER accounts.
BEGIN;

-- Ensure standard roles exist
INSERT INTO roles (role_code) VALUES ('ADMIN'), ('THEATRE_OPERATOR'), ('CUSTOMER')
ON CONFLICT (role_code) DO NOTHING;

INSERT INTO users (user_id, account_status, created_at, email, full_name, password_hash, phone_number, updated_at)
VALUES ('e1000000-0000-0000-0000-000000000000', 'ACTIVE', CURRENT_TIMESTAMP, 'admin@bookngo.local', 'BookNGo Administrator', '$2a$10$ugd9.k/.L8Cu2frqFk5gcOYRE8YmXyQ9mhRtEXWz8NYHnjTdAuV2W', '+919800000000', CURRENT_TIMESTAMP)
ON CONFLICT (user_id) DO UPDATE SET
    account_status = EXCLUDED.account_status,
    email = EXCLUDED.email,
    full_name = EXCLUDED.full_name,
    password_hash = EXCLUDED.password_hash,
    phone_number = EXCLUDED.phone_number,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO user_roles (user_id, role_code)
VALUES ('e1000000-0000-0000-0000-000000000000', 'ADMIN')
ON CONFLICT (user_id, role_code) DO NOTHING;

INSERT INTO users (user_id, account_status, created_at, email, full_name, password_hash, phone_number, updated_at)
VALUES ('e1000000-0000-0000-0000-000000000001', 'ACTIVE', CURRENT_TIMESTAMP, 'operator.laila@bookngo.local', 'INOX Laila Operator', '$2a$10$HdFQA2W3u.tqKpammo7iIu3mTBkSVS2zAwe9QnnBCtxVh3zQ9E3r.', '+919800000001', CURRENT_TIMESTAMP)
ON CONFLICT (user_id) DO UPDATE SET
    account_status = EXCLUDED.account_status,
    email = EXCLUDED.email,
    full_name = EXCLUDED.full_name,
    password_hash = EXCLUDED.password_hash,
    phone_number = EXCLUDED.phone_number,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO user_roles (user_id, role_code)
VALUES ('e1000000-0000-0000-0000-000000000001', 'THEATRE_OPERATOR')
ON CONFLICT (user_id, role_code) DO NOTHING;

INSERT INTO users (user_id, account_status, created_at, email, full_name, password_hash, phone_number, updated_at)
VALUES ('e1000000-0000-0000-0000-000000000002', 'ACTIVE', CURRENT_TIMESTAMP, 'operator.pvp@bookngo.local', 'Cinepolis PVP Operator', '$2a$10$HdFQA2W3u.tqKpammo7iIu3mTBkSVS2zAwe9QnnBCtxVh3zQ9E3r.', '+919800000002', CURRENT_TIMESTAMP)
ON CONFLICT (user_id) DO UPDATE SET
    account_status = EXCLUDED.account_status,
    email = EXCLUDED.email,
    full_name = EXCLUDED.full_name,
    password_hash = EXCLUDED.password_hash,
    phone_number = EXCLUDED.phone_number,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO user_roles (user_id, role_code)
VALUES ('e1000000-0000-0000-0000-000000000002', 'THEATRE_OPERATOR')
ON CONFLICT (user_id, role_code) DO NOTHING;

INSERT INTO users (user_id, account_status, created_at, email, full_name, password_hash, phone_number, updated_at)
VALUES ('e1000000-0000-0000-0000-000000000003', 'ACTIVE', CURRENT_TIMESTAMP, 'operator.powerone@bookngo.local', 'Cinepolis Power One Operator', '$2a$10$HdFQA2W3u.tqKpammo7iIu3mTBkSVS2zAwe9QnnBCtxVh3zQ9E3r.', '+919800000003', CURRENT_TIMESTAMP)
ON CONFLICT (user_id) DO UPDATE SET
    account_status = EXCLUDED.account_status,
    email = EXCLUDED.email,
    full_name = EXCLUDED.full_name,
    password_hash = EXCLUDED.password_hash,
    phone_number = EXCLUDED.phone_number,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO user_roles (user_id, role_code)
VALUES ('e1000000-0000-0000-0000-000000000003', 'THEATRE_OPERATOR')
ON CONFLICT (user_id, role_code) DO NOTHING;

INSERT INTO users (user_id, account_status, created_at, email, full_name, password_hash, phone_number, updated_at)
VALUES ('e1000000-0000-0000-0000-000000000004', 'ACTIVE', CURRENT_TIMESTAMP, 'operator.leplicon@bookngo.local', 'INOX LEPL Icon Operator', '$2a$10$HdFQA2W3u.tqKpammo7iIu3mTBkSVS2zAwe9QnnBCtxVh3zQ9E3r.', '+919800000004', CURRENT_TIMESTAMP)
ON CONFLICT (user_id) DO UPDATE SET
    account_status = EXCLUDED.account_status,
    email = EXCLUDED.email,
    full_name = EXCLUDED.full_name,
    password_hash = EXCLUDED.password_hash,
    phone_number = EXCLUDED.phone_number,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO user_roles (user_id, role_code)
VALUES ('e1000000-0000-0000-0000-000000000004', 'THEATRE_OPERATOR')
ON CONFLICT (user_id, role_code) DO NOTHING;

INSERT INTO users (user_id, account_status, created_at, email, full_name, password_hash, phone_number, updated_at)
VALUES ('e1000000-0000-0000-0000-000000000005', 'ACTIVE', CURRENT_TIMESTAMP, 'operator.ripples@bookngo.local', 'PVR Ripples Operator', '$2a$10$HdFQA2W3u.tqKpammo7iIu3mTBkSVS2zAwe9QnnBCtxVh3zQ9E3r.', '+919800000005', CURRENT_TIMESTAMP)
ON CONFLICT (user_id) DO UPDATE SET
    account_status = EXCLUDED.account_status,
    email = EXCLUDED.email,
    full_name = EXCLUDED.full_name,
    password_hash = EXCLUDED.password_hash,
    phone_number = EXCLUDED.phone_number,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO user_roles (user_id, role_code)
VALUES ('e1000000-0000-0000-0000-000000000005', 'THEATRE_OPERATOR')
ON CONFLICT (user_id, role_code) DO NOTHING;

INSERT INTO users (user_id, account_status, created_at, email, full_name, password_hash, phone_number, updated_at)
VALUES ('e1000000-0000-0000-0000-000000000006', 'ACTIVE', CURRENT_TIMESTAMP, 'operator.urvasi@bookngo.local', 'INOX Urvasi Operator', '$2a$10$HdFQA2W3u.tqKpammo7iIu3mTBkSVS2zAwe9QnnBCtxVh3zQ9E3r.', '+919800000006', CURRENT_TIMESTAMP)
ON CONFLICT (user_id) DO UPDATE SET
    account_status = EXCLUDED.account_status,
    email = EXCLUDED.email,
    full_name = EXCLUDED.full_name,
    password_hash = EXCLUDED.password_hash,
    phone_number = EXCLUDED.phone_number,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO user_roles (user_id, role_code)
VALUES ('e1000000-0000-0000-0000-000000000006', 'THEATRE_OPERATOR')
ON CONFLICT (user_id, role_code) DO NOTHING;

INSERT INTO users (user_id, account_status, created_at, email, full_name, password_hash, phone_number, updated_at)
VALUES ('e1000000-0000-0000-0000-000000000007', 'ACTIVE', CURRENT_TIMESTAMP, 'operator.g3@bookngo.local', 'G3 Raj Yuvraj Operator', '$2a$10$HdFQA2W3u.tqKpammo7iIu3mTBkSVS2zAwe9QnnBCtxVh3zQ9E3r.', '+919800000007', CURRENT_TIMESTAMP)
ON CONFLICT (user_id) DO UPDATE SET
    account_status = EXCLUDED.account_status,
    email = EXCLUDED.email,
    full_name = EXCLUDED.full_name,
    password_hash = EXCLUDED.password_hash,
    phone_number = EXCLUDED.phone_number,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO user_roles (user_id, role_code)
VALUES ('e1000000-0000-0000-0000-000000000007', 'THEATRE_OPERATOR')
ON CONFLICT (user_id, role_code) DO NOTHING;

INSERT INTO users (user_id, account_status, created_at, email, full_name, password_hash, phone_number, updated_at)
VALUES ('e1000000-0000-0000-0000-000000000008', 'ACTIVE', CURRENT_TIMESTAMP, 'operator.swarna@bookngo.local', 'Swarna Multiplex Operator', '$2a$10$HdFQA2W3u.tqKpammo7iIu3mTBkSVS2zAwe9QnnBCtxVh3zQ9E3r.', '+919800000008', CURRENT_TIMESTAMP)
ON CONFLICT (user_id) DO UPDATE SET
    account_status = EXCLUDED.account_status,
    email = EXCLUDED.email,
    full_name = EXCLUDED.full_name,
    password_hash = EXCLUDED.password_hash,
    phone_number = EXCLUDED.phone_number,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO user_roles (user_id, role_code)
VALUES ('e1000000-0000-0000-0000-000000000008', 'THEATRE_OPERATOR')
ON CONFLICT (user_id, role_code) DO NOTHING;

INSERT INTO users (user_id, account_status, created_at, email, full_name, password_hash, phone_number, updated_at)
VALUES ('e1000000-0000-0000-0000-000000000009', 'ACTIVE', CURRENT_TIMESTAMP, 'operator.abr@bookngo.local', 'ABR Cinemas Operator', '$2a$10$HdFQA2W3u.tqKpammo7iIu3mTBkSVS2zAwe9QnnBCtxVh3zQ9E3r.', '+919800000009', CURRENT_TIMESTAMP)
ON CONFLICT (user_id) DO UPDATE SET
    account_status = EXCLUDED.account_status,
    email = EXCLUDED.email,
    full_name = EXCLUDED.full_name,
    password_hash = EXCLUDED.password_hash,
    phone_number = EXCLUDED.phone_number,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO user_roles (user_id, role_code)
VALUES ('e1000000-0000-0000-0000-000000000009', 'THEATRE_OPERATOR')
ON CONFLICT (user_id, role_code) DO NOTHING;

INSERT INTO users (user_id, account_status, created_at, email, full_name, password_hash, phone_number, updated_at)
VALUES ('e1000000-0000-0000-0000-000000000010', 'ACTIVE', CURRENT_TIMESTAMP, 'operator.ram@bookngo.local', 'Ram Cinemas Operator', '$2a$10$HdFQA2W3u.tqKpammo7iIu3mTBkSVS2zAwe9QnnBCtxVh3zQ9E3r.', '+919800000010', CURRENT_TIMESTAMP)
ON CONFLICT (user_id) DO UPDATE SET
    account_status = EXCLUDED.account_status,
    email = EXCLUDED.email,
    full_name = EXCLUDED.full_name,
    password_hash = EXCLUDED.password_hash,
    phone_number = EXCLUDED.phone_number,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO user_roles (user_id, role_code)
VALUES ('e1000000-0000-0000-0000-000000000010', 'THEATRE_OPERATOR')
ON CONFLICT (user_id, role_code) DO NOTHING;

COMMIT;
