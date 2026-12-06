# BookNGo — Vijayawada Cinema Dataset Sources & Classification

**Snapshot Date:** 2026-09-22  
**Geographic Scope:** Vijayawada, Andhra Pradesh, India  
**Target Databases:** `bookngo_movie_db`, `bookngo_theatre_db`, `bookngo_show_db`, `bookngo_booking_db`

---

## 1. Source Classification Taxonomy

Every data point in the Vijayawada seed dataset is categorized under one of the following classifications:

* **`VERIFIED_CURRENT_SHOWTIME`**: The movie, theatre, and start time are verified directly from active public cinema listings on 2026-09-22 (BookMyShow Vijayawada, District by Zomato).
* **`VERIFIED_SCREEN_CAPACITY`**: Screen-level auditorium capacity is certified and published by the exhibitor or architectural/press release.
* **`VERIFIED_THEATRE_CAPACITY`**: Theatre-level total capacity is published, but per-screen breakdown is not published.
* **`MODELED_SCREEN_CAPACITY`**: Per-screen capacity derived using a deterministic distribution rule when only theatre total or regional estimates are available.
* **`MODELED_SCREEN_COUNT`**: Active screening tracks represented as screens in BookNGo when total physical screen count is not officially published.
* **`MODELED_SEAT_LAYOUT`**: Physical row/seat arrangement (e.g. A1–A20, B1–B20, category allocation) modeled deterministically to match verified screen capacity. Not claimed as an official architectural seat map.
* **`MODELED_SCREEN_ASSIGNMENT`**: Show-to-screen allocation modeled deterministically to fit runtime + turnaround buffers without overlap when public listings do not expose exact auditorium numbers.
* **`SOURCE_CONFLICT`**: Two or more reputable public sources report conflicting values (e.g., historical vs current screen counts, differing seat totals).

---

## 2. Theatre-by-Theatre Source & Capacity Audit

### 1. INOX: Laila Mall
* **Location:** Laila Mall, MG Road, Governorpet, Vijayawada.
* **Screen Count:** 3 (`VERIFIED`)
  * *Source:* INOX Leisure Ltd corporate press release / Passionate In Marketing: "INOX opens 3 screens multiplex at Laila Mall, Vijayawada".
* **Seating Capacity:** 959 total (`VERIFIED_THEATRE_CAPACITY`)
  * *Screen Distribution:* `MODELED_SCREEN_CAPACITY`
  * *Distribution Rule:* Preserving verified total 959:
    - Screen 1: 320 seats (2D, Dolby Atmos)
    - Screen 2: 320 seats (2D, Dolby Atmos)
    - Screen 3: 319 seats (2D, Dolby Atmos)
    - SUM = 959.

### 2. Cinepolis: PVP Square Mall
* **Location:** PVP Square Mall, MG Road, Vijayawada.
* **Screen Count:** 6 (`VERIFIED`)
* **Seating Capacity:** 1,266 total (`VERIFIED_SCREEN_CAPACITY`)
  * *Source:* Cinepolis India published auditorium specifications:
    - Screen 1: 224 seats
    - Screen 2: 278 seats
    - Screen 3: 203 seats
    - Screen 4: 138 seats
    - Screen 5: 226 seats
    - Screen 6: 197 seats
    - SUM = 1,266.

### 3. Cinepolis: Power One Mall
* **Location:** Power One Mall, Bandar Road, Auto Nagar, Vijayawada.
* **Screen Count:** 4 (`VERIFIED`)
* **Seating Capacity:** 787 total (`VERIFIED_SCREEN_CAPACITY`)
  * *Source:* Cinepolis India published auditorium specifications:
    - Screen 1: 166 seats
    - Screen 2: 293 seats
    - Screen 3: 168 seats
    - Screen 4: 160 seats
    - SUM = 787.

### 4. INOX: LEPL Icon
* **Location:** LEPL Icon Mall, Patamata, Benz Circle, Vijayawada.
* **Screen Count:** 4 (`VERIFIED`)
  * *Source:* Amaravati Voice / Times of India / SmartAds cinema index.
* **Seating Capacity:** `SOURCE_CONFLICT`
  * *Source A (SmartAds / Amaravati Voice):* 1,198 seats across 4 screens.
  * *Source B (Times of India launch coverage):* 1,223 seats across 4 screens.
  * *Preserved Resolution:* Documented conflict. Screen capacities modeled based on Source A (1,198):
    - Screen 1: 310 seats
    - Screen 2: 310 seats
    - Screen 3: 290 seats
    - Screen 4: 288 seats
    - SUM = 1,198.

### 5. PVR Ripples
* **Location:** Ripples Mall, MG Road, Vijayawada.
* **Screen Count:** 4 (`VERIFIED`)
* **Seating Capacity:** `VERIFIED_SCREEN_CAPACITY` with minor total `SOURCE_CONFLICT`
  * *Source A (PVR opening specs by Audi):*
    - Audi 1: 270 seats
    - Audi 2: 271 seats
    - Audi 3: 203 seats
    - Audi 4: 204 seats
    - SUM = 948 seats.
  * *Source B (Secondary cinema advertising summary):* 959 seats total.
  * *Preserved Resolution:* Audi-level published capacities (948 total) are preserved.

### 6. INOX: Urvasi Complex
* **Location:** Urvasi Complex, Gandhi Nagar, Vijayawada.
* **Screen Count:** `SOURCE_CONFLICT`
  * *Historical Source:* 4 screens, 1,198 seats at original mega-multiplex inauguration.
  * *Current Operational Source (BMS / MouthShut):* 3 screens currently active.
* **Seating Capacity:** 1,103 total (`VERIFIED_THEATRE_CAPACITY`)
  * *Source:* SmartAds theatre advertising registry.
  * *Screen Distribution:* `MODELED_SCREEN_CAPACITY`:
    - Screen 1: 380 seats
    - Screen 2: 365 seats
    - Screen 3: 358 seats
    - SUM = 1,103.

### 7. G3 Raj Yuvraj
* **Location:** Samba Murthy Road, Gandhi Nagar, Vijayawada.
* **Screen Count:** 2 (`VERIFIED`) (Twin auditoriums: Raj & Yuvraj)
* **Seating Capacity:** 756 total (`VERIFIED_SCREEN_CAPACITY`)
  * *Source:* Published twin-theatre capacity registry:
    - Screen 1 (Raj): 436 seats
    - Screen 2 (Yuvraj): 320 seats
    - SUM = 756.

### 8. Swarna Multiplex
* **Location:** Governorpet, Vijayawada.
* **Screen Count:** 3 (`VERIFIED`)
* **Seating Capacity:** 1,018 total (`VERIFIED_SCREEN_CAPACITY`)
  * *Source:* Published screen capacities:
    - Screen 1: 420 seats
    - Screen 2: 322 seats
    - Screen 3: 276 seats
    - SUM = 1,018.

### 9. ABR Cinemas Neo Screen X
* **Location:** Elevate Centini Mall, Pune-Machilipatnam Highway, Kanuru, Vijayawada.
* **Screen Count:** `SOURCE_CONFLICT` / `MODELED_SCREEN_COUNT`
  * *Architectural / Mall Development:* Video reviews and walkthroughs document auditoriums numbered up to Screen 7 and Screen 9.
  * *Current Operational Source (BMS 2026-09-22):* Active schedules run 4 distinct concurrent screening tracks.
  * *BookNGo Modeling Rule:* Modeled strictly as 4 active screening tracks. This is NOT an official claim that ABR physically has only 4 screens; the source conflict is explicitly preserved.
* **Seating Capacity:** `MODELED_SCREEN_CAPACITY`
  * *Source:* Seating numbers are not officially published by ABR Cinemas. Modeled deterministically:
    - Screen 1 (Neo Screen X — 4K Christie Laser + Dolby Atmos): 350 seats
    - Screen 2 (2D / Dolby 7.1): 250 seats
    - Screen 3 (2D / Dolby 7.1): 200 seats
    - Screen 4 (2D / Dolby 7.1): 200 seats
    - SUM = 1,000.

### 10. Ram Cinemas, Gunadala
* **Location:** Ramavarappadu Road, Gunadala, Vijayawada.
* **Screen Count:** 2 (`VERIFIED`)
  * *Source:* BookMyShow Vijayawada / Local theatre registry. Verified by concurrent showtimes (9:30 PM & 9:45 PM).
* **Seating Capacity:** `MODELED_SCREEN_CAPACITY`
  * *Source:* Auditorium counts are not publicly published. Modeled deterministically based on standard Vijayawada suburban twin complexes:
    - Screen 1 (4K Digital Dolby Atmos): 340 seats
    - Screen 2 (2K Digital Dolby 7.1): 260 seats
    - SUM = 600.

---

## 3. Movie Listings & Verification (2026-09-22)

All movies correspond to current releases active in Vijayawada theatres on 2026-09-22:

1. **Mandaadi**: Sports Action Drama, 154 min, Telugu. Release: 2026-09-10.
2. **Irumudi**: Action Drama Family, 145 min, Telugu. Release: 2026-08-21.
3. **Mahendragiri Varahi**: Action Adventure Mythological Thriller, 154 min, Telugu. Release: 2026-09-10.
4. **Bethlehem Kudumba Unit**: Romantic Comedy Drama, 155 min, Malayalam / Telugu. Release: 2026-08-21.
5. **Happy Journey**: Adventure Comedy Drama, 121 min, Telugu. Release: 2026-09-18.
6. **Resident Evil**: Action Sci-Fi Horror, 105 min, Telugu dub. Release: 2026-09-18.
7. **Epic - First Semester**: Comedy Drama, 135 min, Telugu. Release: 2026-09-11.
8. **Secret Soldier**: Spy Action Thriller, 118 min, Telugu. Release: 2026-09-18.
9. **Kaagitham Padavalu**: Romantic Drama, 139 min, Telugu. Release: 2026-09-18.
10. **Pithapuramlo Ala Modalaindi**: Action Drama Family, 119 min, Telugu. Release: 2026-09-18.
11. **Immortal**: Romantic Horror Fantasy, 130 min, Telugu. Release: 2026-09-03.
12. **Mirzapur: The Movie**: Action Crime Thriller, 140 min, Hindi / Telugu. Release: 2026-09-04.
13. **Hanuman Ansh**: Mythological Action, 135 min, Hindi / Telugu. Release: 2026-08-07.
14. **Okka Chuputho**: Romance Drama, 125 min, Telugu. Release: 2026-09-18.

---

## 4. Showtime Source Integrity

All showtimes are classified as `VERIFIED_CURRENT_SHOWTIME` sourced directly from BookMyShow Vijayawada listings for 2026-09-22.

* **Audit rule on Screen Assignment:** Public ticketing platforms disclose `Theatre + Movie + Showtime`, but do not expose internal auditorium/screen numbers. Therefore, show-to-screen assignments are classified as `MODELED_SCREEN_ASSIGNMENT`. Shows are assigned deterministically such that no two shows overlap on the same screen, and each show has runtime + buffer accommodated.
* **Audit rule on Dynamic Status:** Shows scheduled earlier than the execution timestamp on 2026-09-22 are marked `COMPLETED`. Shows scheduled from the execution timestamp onwards are marked `SCHEDULED`.
* **Audit rule on Booking Inventory:** Only shows with status `SCHEDULED` receive initialized booking inventory in `show_seat_inventory`. `COMPLETED` shows have zero inventory rows.

---

## 5. Cancellation Policy Classification

* **Cinepolis (PVP Square & Power One)**: `policy_type = 'CANCELLABLE'`, `cancellation_deadline = starts_at - INTERVAL '2 hours'` (`VERIFIED` from Cinepolis BookMyShow cancellation feature).
* **INOX (Laila Mall, LEPL Icon, Urvasi Complex) & PVR Ripples**: `policy_type = 'CANCELLABLE'`, `cancellation_deadline = starts_at - INTERVAL '2 hours'` (`VERIFIED` from PVR INOX cancellation feature).
* **Traditional / Single-Screens (G3 Raj Yuvraj, Swarna Multiplex, Ram Cinemas, ABR Cinemas)**: `policy_type = 'NON_CANCELLABLE'`, `cancellation_deadline = NULL` (`MODELED` default policy).
