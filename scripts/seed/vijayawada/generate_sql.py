import os
import json
import uuid
import sys
from datetime import datetime, timezone, timedelta

# Fixed namespace UUID for BookNGo Vijayawada Seeder
NAMESPACE_BOOKNGO = uuid.UUID("6ba7b810-9dad-11d1-80b4-00c04fd430c8")

BASE_DIR = os.path.dirname(os.path.abspath(__file__))
SQL_DIR = os.path.join(BASE_DIR, "sql")
os.makedirs(SQL_DIR, exist_ok=True)

with open(os.path.join(BASE_DIR, "users.json"), "r", encoding="utf-8") as f:
    users = json.load(f)

with open(os.path.join(BASE_DIR, "movies.json"), "r", encoding="utf-8") as f:
    movies = json.load(f)

with open(os.path.join(BASE_DIR, "theatres.json"), "r", encoding="utf-8") as f:
    theatres = json.load(f)

with open(os.path.join(BASE_DIR, "shows.json"), "r", encoding="utf-8") as f:
    shows = json.load(f)

# Determine cutoff time for SCHEDULED vs COMPLETED
# If an argument is provided, use it; otherwise use frozen demo cutoff for 2026-09-27
tz_kolkata = timezone(timedelta(hours=5, minutes=30))
if len(sys.argv) > 1 and sys.argv[1].strip():
    cutoff_time = datetime.fromisoformat(sys.argv[1].strip())
else:
    cutoff_time = datetime.fromisoformat("2026-09-27T17:30:00+05:30")

print(f"Generating SQL seed files using snapshot cutoff time: {cutoff_time.isoformat()}")

# -------------------------------------------------------------
# 1. USER SERVICE DATABASE: seed_user_db.sql
# -------------------------------------------------------------
user_sql_lines = [
    "-- BookNGo Vijayawada Seeder: User Service (user_db)",
    "-- Idempotent seed script",
    "-- Seeds 1 ADMIN and 10 THEATRE_OPERATOR accounts. Zero password-based CUSTOMER accounts.",
    "BEGIN;",
    "",
    "-- Ensure standard roles exist",
    "INSERT INTO roles (role_code) VALUES ('ADMIN'), ('THEATRE_OPERATOR'), ('CUSTOMER')",
    "ON CONFLICT (role_code) DO NOTHING;",
    ""
]

operator_users = []
admin_users = []

for u in users:
    u_id = u["userId"]
    full_name = u["fullName"].replace("'", "''")
    phone = u["phoneNumber"]
    email = u["email"].replace("'", "''")
    role = u["role"]
    pwd_hash = u["passwordHash"]
    acc_status = u["accountStatus"]

    if role == "ADMIN":
        admin_users.append(u)
    elif role == "THEATRE_OPERATOR":
        operator_users.append(u)

    user_sql_lines.append(f"""INSERT INTO users (user_id, account_status, created_at, email, full_name, password_hash, phone_number, updated_at)
VALUES ('{u_id}', '{acc_status}', CURRENT_TIMESTAMP, '{email}', '{full_name}', '{pwd_hash}', '{phone}', CURRENT_TIMESTAMP)
ON CONFLICT (user_id) DO UPDATE SET
    account_status = EXCLUDED.account_status,
    email = EXCLUDED.email,
    full_name = EXCLUDED.full_name,
    password_hash = EXCLUDED.password_hash,
    phone_number = EXCLUDED.phone_number,
    updated_at = CURRENT_TIMESTAMP;
""")

    user_sql_lines.append(f"""INSERT INTO user_roles (user_id, role_code)
VALUES ('{u_id}', '{role}')
ON CONFLICT (user_id, role_code) DO NOTHING;
""")

user_sql_lines.append("COMMIT;\n")

with open(os.path.join(SQL_DIR, "seed_user_db.sql"), "w", encoding="utf-8") as f:
    f.write("\n".join(user_sql_lines))

# -------------------------------------------------------------
# 2. THEATRE SERVICE DATABASE: seed_theatre_db.sql
# -------------------------------------------------------------
theatre_sql_lines = [
    "-- BookNGo Vijayawada Seeder: Theatre Service (theatre_db)",
    "-- Idempotent seed script",
    "BEGIN;",
    ""
]

# Physical seats mapping to be used for booking inventory: screen_id -> list of physical_seat_ids
screen_physical_seats = {}

row_letters = ["A", "B", "C", "D", "E", "F", "G", "H", "I", "J", "K", "L", "M", "N", "O", "P", "Q", "R", "S", "T", "U", "V", "W", "X", "Y", "Z"]

for t in theatres:
    t_id = t["theatreId"]
    name = t["name"].replace("'", "''")
    address = t["address"].replace("'", "''")
    city = t["city"].replace("'", "''")
    loc_meta = json.dumps(t.get("locationMetadata", {})).replace("'", "''")
    status = t["status"]

    theatre_sql_lines.append(f"""INSERT INTO theatres (theatre_id, name, address, city, location_metadata, status, created_at, updated_at)
VALUES ('{t_id}', '{name}', '{address}', '{city}', '{loc_meta}'::jsonb, '{status}', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (theatre_id) DO UPDATE SET
    name = EXCLUDED.name,
    address = EXCLUDED.address,
    city = EXCLUDED.city,
    location_metadata = EXCLUDED.location_metadata,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;
""")

    for scr in t["screens"]:
        s_id = scr["screenId"]
        s_name = scr["name"].replace("'", "''")
        s_format = scr["screenFormat"]
        s_config = json.dumps(scr.get("configuration", {})).replace("'", "''")
        s_status = scr["status"]
        total_seats = scr["totalSeats"]

        theatre_sql_lines.append(f"""INSERT INTO screens (screen_id, theatre_id, name, screen_format, configuration, status, created_at, updated_at)
VALUES ('{s_id}', '{t_id}', '{s_name}', '{s_format}', '{s_config}'::jsonb, '{s_status}', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (theatre_id, name) DO UPDATE SET
    screen_format = EXCLUDED.screen_format,
    configuration = EXCLUDED.configuration,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;
""")

        # Generate physical seats for this screen
        seats_for_screen = []
        seats_per_row = 20
        num_rows = (total_seats + seats_per_row - 1) // seats_per_row
        seats_remaining = total_seats

        for r_idx in range(num_rows):
            r_label = row_letters[r_idx] if r_idx < len(row_letters) else f"R{r_idx+1}"
            seats_in_this_row = min(seats_per_row, seats_remaining)
            seats_remaining -= seats_in_this_row

            # Determine category: front ~60% REGULAR, mid ~25% PREMIUM, rear ~15% VIP
            row_ratio = r_idx / float(num_rows)
            if row_ratio < 0.60:
                cat = "REGULAR"
            elif row_ratio < 0.85:
                cat = "PREMIUM"
            else:
                cat = "VIP"

            for s_num in range(1, seats_in_this_row + 1):
                seat_num_str = str(s_num)
                seat_uuid = str(uuid.uuid5(NAMESPACE_BOOKNGO, f"seat:{s_id}:{r_label}:{seat_num_str}"))
                seats_for_screen.append(seat_uuid)

                theatre_sql_lines.append(f"""INSERT INTO physical_seats (physical_seat_id, screen_id, row_label, seat_number, seat_category, status, created_at, updated_at)
VALUES ('{seat_uuid}', '{s_id}', '{r_label}', '{seat_num_str}', '{cat}', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (screen_id, row_label, seat_number) DO UPDATE SET
    seat_category = EXCLUDED.seat_category,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;
""")

        screen_physical_seats[s_id] = seats_for_screen

# 10 Dedicated Theatre Operator Assignments (Application-level user_id reference, NO cross-DB FK)
theatre_sql_lines.append("\n-- 10 Dedicated Theatre Operator Assignments")
for op in operator_users:
    u_id = op["userId"]
    t_id = op["theatreId"]
    asgn_id = str(uuid.uuid5(NAMESPACE_BOOKNGO, f"operator_assignment:{t_id}:{u_id}"))

    theatre_sql_lines.append(f"""INSERT INTO theatre_operator_assignments (assignment_id, theatre_id, user_id, status, created_at, updated_at)
VALUES ('{asgn_id}', '{t_id}', '{u_id}', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (theatre_id, user_id) DO UPDATE SET
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;
""")

theatre_sql_lines.append("COMMIT;\n")

with open(os.path.join(SQL_DIR, "seed_theatre_db.sql"), "w", encoding="utf-8") as f:
    f.write("\n".join(theatre_sql_lines))

# -------------------------------------------------------------
# 3. MOVIE SERVICE DATABASE: seed_movie_db.sql
# -------------------------------------------------------------
movie_sql_lines = [
    "-- BookNGo Vijayawada Seeder: Movie Service (movie_db)",
    "-- Idempotent seed script",
    "BEGIN;",
    ""
]

for m in movies:
    m_id = m["movieId"]
    title = m["title"].replace("'", "''")
    desc = m["description"].replace("'", "''") if m.get("description") else ""
    lang = m["language"]
    genres_json = json.dumps(m["genres"])
    duration = m["durationMinutes"]
    rel_date = f"'{m['releaseDate']}'" if m.get("releaseDate") else "NULL"
    meta_json = json.dumps(m.get("metadata", {})).replace("'", "''")
    status = m["status"]

    sql = f"""INSERT INTO movies (movie_id, title, description, language, genres, duration_minutes, release_date, poster_reference, metadata, status, created_at, updated_at)
VALUES ('{m_id}', '{title}', '{desc}', '{lang}', '{genres_json}'::jsonb, {duration}, {rel_date}, NULL, '{meta_json}'::jsonb, '{status}', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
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
"""
    movie_sql_lines.append(sql)

movie_sql_lines.append("COMMIT;\n")

with open(os.path.join(SQL_DIR, "seed_movie_db.sql"), "w", encoding="utf-8") as f:
    f.write("\n".join(movie_sql_lines))

# -------------------------------------------------------------
# 4. SHOW SERVICE DATABASE: seed_show_db.sql
# -------------------------------------------------------------
show_sql_lines = [
    "-- BookNGo Vijayawada Seeder: Show Service (show_db)",
    "-- Idempotent seed script",
    "BEGIN;",
    ""
]

scheduled_shows = []
completed_shows = []

for s in shows:
    s_id = s["showId"]
    m_id = s["movieId"]
    t_id = s["theatreId"]
    scr_id = s["screenId"]
    starts_at = datetime.fromisoformat(s["startsAt"])
    ends_at = datetime.fromisoformat(s["endsAt"])
    fmt = s["showFormat"]

    # Dynamic status evaluation
    if starts_at < cutoff_time:
        status = "COMPLETED"
        completed_shows.append(s)
    else:
        status = "SCHEDULED"
        scheduled_shows.append(s)

    show_sql_lines.append(f"""INSERT INTO shows (show_id, movie_id, theatre_id, screen_id, starts_at, ends_at, show_format, status, created_at, updated_at)
VALUES ('{s_id}', '{m_id}', '{t_id}', '{scr_id}', '{starts_at.isoformat()}', '{ends_at.isoformat()}', '{fmt}', '{status}', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    movie_id = EXCLUDED.movie_id,
    theatre_id = EXCLUDED.theatre_id,
    screen_id = EXCLUDED.screen_id,
    starts_at = EXCLUDED.starts_at,
    ends_at = EXCLUDED.ends_at,
    show_format = EXCLUDED.show_format,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;
""")

    # Pricing
    for p in s["pricing"]:
        cat = p["seatCategory"]
        amt = p["amount"]
        curr = p["currency"]
        p_id = str(uuid.uuid5(NAMESPACE_BOOKNGO, f"pricing:{s_id}:{cat}"))
        show_sql_lines.append(f"""INSERT INTO show_pricing (show_pricing_id, show_id, seat_category, amount, currency, status, created_at, updated_at)
VALUES ('{p_id}', '{s_id}', '{cat}', {amt:.2f}, '{curr}', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_pricing_id) DO UPDATE SET
    amount = EXCLUDED.amount,
    currency = EXCLUDED.currency,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;
""")

    # Cancellation policy
    cp = s["cancellationPolicy"]
    cp_type = cp["policyType"]
    cp_id = str(uuid.uuid5(NAMESPACE_BOOKNGO, f"cancellation:{s_id}"))
    if cp_type == "CANCELLABLE" and cp.get("cancellationDeadline"):
        cp_deadline = f"'{datetime.fromisoformat(cp['cancellationDeadline']).isoformat()}'"
    else:
        cp_deadline = "NULL"

    show_sql_lines.append(f"""INSERT INTO cancellation_policies (cancellation_policy_id, show_id, policy_type, cancellation_deadline, status, created_at, updated_at)
VALUES ('{cp_id}', '{s_id}', '{cp_type}', {cp_deadline}, 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id) DO UPDATE SET
    policy_type = EXCLUDED.policy_type,
    cancellation_deadline = EXCLUDED.cancellation_deadline,
    status = EXCLUDED.status,
    updated_at = CURRENT_TIMESTAMP;
""")

show_sql_lines.append("COMMIT;\n")

with open(os.path.join(SQL_DIR, "seed_show_db.sql"), "w", encoding="utf-8") as f:
    f.write("\n".join(show_sql_lines))

# -------------------------------------------------------------
# 5. BOOKING SERVICE DATABASE: seed_booking_db.sql
# -------------------------------------------------------------
booking_sql_lines = [
    "-- BookNGo Vijayawada Seeder: Booking Service (booking_db)",
    "-- Idempotent seed script",
    "-- Only seeds inventory for active SCHEDULED shows",
    "BEGIN;",
    ""
]

total_inventory_records = 0

for s in scheduled_shows:
    s_id = s["showId"]
    scr_id = s["screenId"]
    seats = screen_physical_seats.get(scr_id, [])

    for p_seat_id in seats:
        inv_id = str(uuid.uuid5(NAMESPACE_BOOKNGO, f"inv:{s_id}:{p_seat_id}"))
        total_inventory_records += 1
        booking_sql_lines.append(f"""INSERT INTO show_seat_inventory (show_seat_inventory_id, show_id, physical_seat_id, status, created_at, updated_at)
VALUES ('{inv_id}', '{s_id}', '{p_seat_id}', 'AVAILABLE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (show_id, physical_seat_id) DO NOTHING;
""")

booking_sql_lines.append("COMMIT;\n")

with open(os.path.join(SQL_DIR, "seed_booking_db.sql"), "w", encoding="utf-8") as f:
    f.write("\n".join(booking_sql_lines))

print(f"Generated SQL seed files successfully:")
print(f"  - Users: {len(users)} ({len(admin_users)} ADMIN, {len(operator_users)} THEATRE_OPERATOR)")
print(f"  - Theatres: {len(theatres)} with {len(operator_users)} operator assignments")
print(f"  - Total Physical Seats: {sum(len(seats) for seats in screen_physical_seats.values())}")
print(f"  - Movies: {len(movies)}")
print(f"  - Total Shows: {len(shows)} ({len(scheduled_shows)} SCHEDULED, {len(completed_shows)} COMPLETED)")
print(f"  - Booking Inventory Records: {total_inventory_records} across {len(scheduled_shows)} SCHEDULED shows")
