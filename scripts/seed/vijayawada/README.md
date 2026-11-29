# BookNGo — Step 1A: Vijayawada Real-World Demo Data Seeder

## Overview

This directory contains the automated, idempotent real-world demo data seeding pipeline for BookNGo, capturing an authentic operational snapshot of cinema operations in **Vijayawada, Andhra Pradesh, India** dated **2026-09-22**.

The pipeline populates the core business service databases while strictly adhering to service boundaries, database isolation, and frozen schemas:
1. **User Service** (`bookngo_user_db`) — 1 ADMIN and 10 THEATRE_OPERATOR accounts
2. **Theatre Service** (`bookngo_theatre_db`) — 10 theatres, 35 screens, 9,635 physical seats, and 10 operator assignments
3. **Movie Service** (`bookngo_movie_db`) — 14 active movies with metadata
4. **Show Service** (`bookngo_show_db`) — 116 non-overlapping shows, 348 pricing records, and 116 cancellation policies
5. **Booking Service** (`bookngo_booking_db`) — Seat inventory initialized exclusively for SCHEDULED shows
6. **Payment Service** (`bookngo_payment_db`) — Cleaned and verified at 0 records

---

## Demo Credentials (DEMO / LOCAL ONLY)

> [!WARNING]
> **DEMO / LOCAL ONLY CREDENTIALS**:
> The following credentials are strictly for local Review-1 demo and automated verification. They must NOT be used in production or checked into production configuration.

* **Administrator**:
  - Email: `admin@bookngo.local`
  - Demo Password: `Admin@123`
  - Role: `ADMIN`
  - User ID: `e1000000-0000-0000-0000-000000000000`

* **Theatre Operators** (Password for all operators: `Operator@123`):
  | Operator Email | User ID | Assigned Theatre |
  |---|---|---|
  | `operator.laila@bookngo.local` | `e1000000-0000-0000-0000-000000000001` | INOX: Laila Mall |
  | `operator.pvp@bookngo.local` | `e1000000-0000-0000-0000-000000000002` | Cinepolis: PVP Square Mall |
  | `operator.powerone@bookngo.local` | `e1000000-0000-0000-0000-000000000003` | Cinepolis: Power One Mall |
  | `operator.leplicon@bookngo.local` | `e1000000-0000-0000-0000-000000000004` | INOX: LEPL Icon |
  | `operator.ripples@bookngo.local` | `e1000000-0000-0000-0000-000000000005` | PVR Ripples |
  | `operator.urvasi@bookngo.local` | `e1000000-0000-0000-0000-000000000006` | INOX: Urvasi Complex |
  | `operator.g3@bookngo.local` | `e1000000-0000-0000-0000-000000000007` | G3 Raj Yuvraj |
  | `operator.swarna@bookngo.local` | `e1000000-0000-0000-0000-000000000008` | Swarna Multiplex |
  | `operator.abr@bookngo.local` | `e1000000-0000-0000-0000-000000000009` | ABR Cinemas Neo Screen X |
  | `operator.ram@bookngo.local` | `e1000000-0000-0000-0000-000000000010` | Ram Cinemas, Gunadala |

* **Customer Authentication**:
  - No password-based customer accounts are pre-seeded.
  - Customer authentication is exclusively OTP-driven via:
    - `POST /api/v1/auth/otp/request`
    - `POST /api/v1/auth/otp/verify`
  - The User Service auto-registers `Role.CUSTOMER` on successful OTP verification.

---

## Directory Structure

```
scripts/seed/vijayawada/
├── README.md               # Pipeline documentation and usage instructions
├── SOURCES.md              # Research sources, capacities, classifications, and conflicts
├── users.json              # 1 ADMIN and 10 THEATRE_OPERATOR definitions
├── movies.json             # 14 verified current Vijayawada movie releases
├── theatres.json           # 10 theatres, 35 screens, and screen capacities
├── shows.json              # 116 verified showtimes, screen assignments, pricing, policies
├── generate_shows.py       # Deterministic interval scheduling solver generating shows.json
├── generate_sql.py         # Deterministic SQL generator producing idempotent SQL scripts
├── seed-vijayawada.ps1     # Master PowerShell orchestrator to clean and seed the databases
├── validate-vijayawada.ps1 # Read-only verification checking all domain and isolation invariants
└── sql/                    # Generated SQL scripts executed against target databases
    ├── seed_user_db.sql
    ├── seed_theatre_db.sql
    ├── seed_movie_db.sql
    ├── seed_show_db.sql
    └── seed_booking_db.sql
```

---

## Usage Instructions

### 1. Execute Seed with Controlled Cleanup

From PowerShell:

```powershell
.\scripts\seed\vijayawada\seed-vijayawada.ps1 -Clean
```

This will:
1. Count and report dirty rows across all 6 databases.
2. Execute dependency-safe `TRUNCATE TABLE ... CASCADE` on application rows (preserving schema, tables, sequences, constraints, and the `roles` table).
3. Generate idempotent SQL scripts using deterministic UUIDs.
4. Execute seeding in strict order:
   `USER DB` -> `THEATRE DB` -> `MOVIE DB` -> `SHOW DB` -> `BOOKING DB`.
5. Verify `bookngo_payment_db` remains completely clean (0 rows).

### 2. Run Validation

Verify all integrity and isolation invariants:

```powershell
.\scripts\seed\vijayawada\validate-vijayawada.ps1
```

### 3. Verify Idempotency

Re-run the seeder without cleanup and validate again:

```powershell
.\scripts\seed\vijayawada\seed-vijayawada.ps1
.\scripts\seed\vijayawada\validate-vijayawada.ps1
```
All assertions will PASS with zero duplicate records created.

---

## Key Invariants & Rules

1. **Database Isolation**: No cross-database foreign keys. `theatre_operator_assignments.user_id` is an application-level UUID reference to User Service.
2. **Deterministic IDs**: All UUIDs are generated using fixed namespaces. Re-running the script updates records in-place without producing duplicate rows.
3. **Capacity Matching**: For every screen, `COUNT(physical_seats)` matches `totalSeats` defined in `theatres.json`.
4. **Conflict-Free Scheduling**: Every screen has zero overlapping shows, accommodating full movie runtimes and turnaround buffers.
5. **Booking Inventory Rule**: Only shows with status `SCHEDULED` receive initialized booking inventory in `show_seat_inventory`. Shows marked `COMPLETED` receive 0 inventory records.
