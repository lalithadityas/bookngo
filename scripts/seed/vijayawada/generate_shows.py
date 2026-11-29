import json
import uuid
from datetime import datetime, timedelta, timezone

with open("e:/SOAMS PROJECT RESOURCES/BookNGo/bookngo/scripts/seed/vijayawada/movies.json", "r") as f:
    movies = json.load(f)

with open("e:/SOAMS PROJECT RESOURCES/BookNGo/bookngo/scripts/seed/vijayawada/theatres.json", "r") as f:
    theatres = json.load(f)

movies_by_title = {m["title"]: m for m in movies}
theatres_by_name = {t["name"]: t for t in theatres}

theatre_shows = {
    "INOX: Laila Mall": [
        ("Resident Evil", "10:00", "2D"),
        ("Hanuman Ansh", "10:05", "2D"),
        ("Mirzapur: The Movie", "10:25", "2D"),
        ("Kaagitham Padavalu", "12:05", "2D"),
        ("Mandaadi", "13:10", "2D"),
        ("Secret Soldier", "14:20", "2D"),
        ("Happy Journey", "15:00", "2D"),
        ("Mahendragiri Varahi", "16:20", "2D"),
        ("Bethlehem Kudumba Unit", "19:05", "2D"),
        ("Mandaadi", "19:30", "2D"),
        ("Irumudi", "22:20", "2D"),
        ("Mandaadi", "22:40", "2D"),
        ("Happy Journey", "22:50", "2D"),
    ],
    "Cinepolis: PVP Square Mall": [
        ("Epic - First Semester", "10:25", "2D"),
        ("Mandaadi", "10:45", "2D"),
        ("Mahendragiri Varahi", "10:55", "2D"),
        ("Resident Evil", "11:00", "2D"),
        ("Resident Evil", "12:55", "2D"),
        ("Mandaadi", "13:20", "2D"),
        ("Epic - First Semester", "13:30", "2D"),
        ("Bethlehem Kudumba Unit", "13:45", "2D"),
        ("Happy Journey", "14:05", "2D"),
        ("Irumudi", "15:05", "2D"),
        ("Bethlehem Kudumba Unit", "16:30", "2D"),
        ("Mahendragiri Varahi", "16:40", "2D"),
        ("Mandaadi", "16:55", "2D"),
        ("Resident Evil", "18:05", "2D"),
        ("Bethlehem Kudumba Unit", "19:35", "2D"),
        ("Mandaadi", "19:40", "2D"),
        ("Epic - First Semester", "19:50", "2D"),
        ("Mahendragiri Varahi", "20:05", "2D"),
        ("Irumudi", "20:15", "2D"),
        ("Mahendragiri Varahi", "22:45", "2D"),
        ("Bethlehem Kudumba Unit", "22:50", "2D"),
        ("Epic - First Semester", "22:55", "2D"),
        ("Mandaadi", "23:15", "2D"),
    ],
    "Cinepolis: Power One Mall": [
        ("Bethlehem Kudumba Unit", "10:30", "2D"),
        ("Mandaadi", "10:30", "2D"),
        ("Resident Evil", "11:00", "2D"),
        ("Mandaadi", "13:00", "2D"),
        ("Resident Evil", "13:10", "2D"),
        ("Bethlehem Kudumba Unit", "13:40", "2D"),
        ("Happy Journey", "13:40", "2D"),
        ("Irumudi", "15:20", "2D"),
        ("Epic - First Semester", "16:15", "2D"),
        ("Mahendragiri Varahi", "16:15", "2D"),
        ("Mandaadi", "16:55", "2D"),
        ("Resident Evil", "18:20", "2D"),
        ("Mandaadi", "19:20", "2D"),
        ("Happy Journey", "19:25", "2D"),
        ("Bethlehem Kudumba Unit", "20:10", "2D"),
        ("Irumudi", "20:30", "2D"),
        ("Mandaadi", "22:30", "2D"),
        ("Resident Evil", "23:30", "2D"),
    ],
    "INOX: Urvasi Complex": [
        ("Happy Journey", "11:55", "2D"),
        ("Resident Evil", "12:35", "2D"),
        ("Mandaadi", "12:50", "2D"),
        ("Secret Soldier", "14:30", "2D"),
        ("Pithapuramlo Ala Modalaindi", "14:45", "2D"),
        ("Mandaadi", "16:00", "2D"),
        ("Irumudi", "17:05", "2D"),
        ("Resident Evil", "17:20", "2D"),
        ("Mandaadi", "19:10", "2D"),
        ("Resident Evil", "19:50", "2D"),
        ("Happy Journey", "20:15", "2D"),
        ("Mahendragiri Varahi", "22:00", "2D"),
        ("Mandaadi", "22:20", "2D"),
        ("Okka Chuputho", "22:50", "2D"),
    ],
    "Swarna Multiplex": [
        ("Irumudi", "11:30", "2D"),
        ("Irumudi", "14:45", "2D"),
        ("Irumudi", "18:30", "2D"),
        ("Irumudi", "22:00", "2D"),
        ("Mahendragiri Varahi", "11:30", "2D"),
        ("Mahendragiri Varahi", "14:45", "2D"),
        ("Mahendragiri Varahi", "18:30", "2D"),
        ("Mahendragiri Varahi", "22:00", "2D"),
        ("Mandaadi", "11:30", "2D"),
        ("Mandaadi", "14:45", "2D"),
        ("Mandaadi", "18:30", "2D"),
        ("Mandaadi", "22:00", "2D"),
    ],
    "PVR Ripples": [
        ("Happy Journey", "14:25", "2D"),
        ("Bethlehem Kudumba Unit", "16:05", "2D"),
        ("Irumudi", "17:00", "2D"),
        ("Resident Evil", "17:20", "2D"),
        ("Mandaadi", "19:20", "2D"),
        ("Happy Journey", "20:05", "2D"),
        ("Mandaadi", "22:30", "2D"),
        ("Resident Evil", "22:50", "2D"),
    ],
    "INOX: LEPL Icon": [
        ("Happy Journey", "10:05", "2D"),
        ("Secret Soldier", "12:55", "2D"),
        ("Happy Journey", "15:30", "2D"),
        ("Mandaadi", "16:10", "2D"),
        ("Irumudi", "18:45", "2D"),
        ("Happy Journey", "20:15", "2D"),
        ("Mahendragiri Varahi", "21:45", "2D"),
        ("Mandaadi", "22:15", "2D"),
    ],
    "G3 Raj Yuvraj": [
        ("Mandaadi", "11:30", "2D"),
        ("Mandaadi", "14:45", "2D"),
        ("Mandaadi", "18:30", "2D"),
        ("Mandaadi", "22:00", "2D"),
        ("Mahendragiri Varahi", "11:30", "2D"),
        ("Mahendragiri Varahi", "14:45", "2D"),
        ("Mahendragiri Varahi", "18:30", "2D"),
        ("Mahendragiri Varahi", "22:00", "2D"),
    ],
    "Ram Cinemas, Gunadala": [
        ("Happy Journey", "14:15", "4K Dolby Atmos"),
        ("Mandaadi", "14:30", "2D Dolby 7.1"),
        ("Happy Journey", "18:45", "4K Dolby Atmos"),
        ("Mandaadi", "21:30", "4K Dolby Atmos"),
        ("Irumudi", "21:45", "2D Dolby 7.1"),
    ],
    "ABR Cinemas Neo Screen X": [
        ("Resident Evil", "11:05", "4K Laser Dolby Atmos"),
        ("Mandaadi", "13:25", "2D"),
        ("Resident Evil", "16:25", "4K Laser Dolby Atmos"),
        ("Mandaadi", "16:45", "2D"),
        ("Irumudi", "19:00", "2D"),
        ("Resident Evil", "22:00", "4K Laser Dolby Atmos"),
        ("Mandaadi", "22:45", "2D"),
    ]
}

def parse_time(date_str, time_str):
    h, m = map(int, time_str.split(":"))
    return datetime.fromisoformat(f"{date_str}T{h:02d}:{m:02d}:00+05:30")

def assign_shows_to_screens(theatre_name, shows_list):
    theatre = theatres_by_name[theatre_name]
    screens = theatre["screens"]
    
    shows_with_details = []
    for title, start_time_str, fmt in shows_list:
        m = movies_by_title[title]
        start_dt = parse_time("2026-09-27", start_time_str)
        end_dt = start_dt + timedelta(minutes=m["durationMinutes"])
        shows_with_details.append({
            "title": title,
            "movieId": m["movieId"],
            "startsAt": start_dt,
            "endsAt": end_dt,
            "duration": m["durationMinutes"],
            "format": fmt,
            "startTimeStr": start_time_str
        })
    
    if theatre_name == "Swarna Multiplex":
        screen_map = {
            "Irumudi": screens[0],
            "Mahendragiri Varahi": screens[1],
            "Mandaadi": screens[2]
        }
        for s in shows_with_details:
            s["screen"] = screen_map[s["title"]]
        return shows_with_details

    if theatre_name == "G3 Raj Yuvraj":
        for s in shows_with_details:
            if s["title"] == "Mandaadi":
                s["screen"] = screens[0]
            else:
                s["screen"] = screens[1]
        return shows_with_details

    if theatre_name == "Ram Cinemas, Gunadala":
        for s in shows_with_details:
            if "Atmos" in s["format"] or s["title"] == "Happy Journey" or s["startTimeStr"] == "21:30":
                s["screen"] = screens[0]
            else:
                s["screen"] = screens[1]
        return shows_with_details

    if theatre_name == "ABR Cinemas Neo Screen X":
        for s in shows_with_details:
            if s["title"] == "Resident Evil":
                s["screen"] = screens[0]
            elif s["title"] == "Mandaadi":
                s["screen"] = screens[1]
            else:
                s["screen"] = screens[2]
        return shows_with_details

    screen_assignments = {s["screenId"]: [] for s in screens}
    sorted_shows = sorted(shows_with_details, key=lambda x: x["startsAt"])

    def solve(idx):
        if idx == len(sorted_shows):
            return True
        show = sorted_shows[idx]
        for scr in screens:
            scr_id = scr["screenId"]
            prev_shows = screen_assignments[scr_id]
            conflict = False
            for p in prev_shows:
                if not (show["startsAt"] >= p["endsAt"] + timedelta(minutes=10) or show["endsAt"] + timedelta(minutes=10) <= p["startsAt"]):
                    conflict = True
                    break
            if not conflict:
                prev_shows.append(show)
                show["screen"] = scr
                if solve(idx + 1):
                    return True
                prev_shows.pop()
        return False

    if not solve(0):
        raise ValueError(f"Could not schedule shows for {theatre_name} without conflict!")

    return sorted_shows

# Generate final shows JSON structure
show_counter = 1
final_shows = []

cancellable_theatres = {
    "Cinepolis: PVP Square Mall",
    "Cinepolis: Power One Mall",
    "INOX: Laila Mall",
    "INOX: LEPL Icon",
    "INOX: Urvasi Complex",
    "PVR Ripples"
}

for t_name, shows in theatre_shows.items():
    theatre = theatres_by_name[t_name]
    t_id = theatre["theatreId"]
    assigned = assign_shows_to_screens(t_name, shows)
    
    # Pricing policy for theatre
    if "Cinepolis" in t_name or "INOX" in t_name or "PVR" in t_name:
        reg_price = 175.00
        prem_price = 250.00
        vip_price = 350.00
    elif "ABR" in t_name:
        reg_price = 160.00
        prem_price = 230.00
        vip_price = 350.00
    else: # Traditional/Single-Screen: G3 Raj, Swarna, Ram Cinemas
        reg_price = 150.00
        prem_price = 200.00
        vip_price = 300.00

    is_cancellable = t_name in cancellable_theatres

    for s in assigned:
        show_id = f"d1000000-0000-0000-0000-{show_counter:012d}"
        show_counter += 1
        
        starts_iso = s["startsAt"].isoformat()
        ends_iso = s["endsAt"].isoformat()

        # Cancellation policy
        if is_cancellable:
            deadline_dt = s["startsAt"] - timedelta(hours=2)
            policy = {
                "policyType": "CANCELLABLE",
                "cancellationDeadline": deadline_dt.isoformat(),
                "sourceClassification": "VERIFIED"
            }
        else:
            policy = {
                "policyType": "NON_CANCELLABLE",
                "cancellationDeadline": None,
                "sourceClassification": "MODELED"
            }

        pricing = [
            {"seatCategory": "REGULAR", "amount": reg_price, "currency": "INR"},
            {"seatCategory": "PREMIUM", "amount": prem_price, "currency": "INR"},
            {"seatCategory": "VIP", "amount": vip_price, "currency": "INR"}
        ]

        final_shows.append({
            "showId": show_id,
            "movieId": s["movieId"],
            "theatreId": t_id,
            "screenId": s["screen"]["screenId"],
            "startsAt": starts_iso,
            "endsAt": ends_iso,
            "showFormat": s["format"],
            "status": "SCHEDULED", # Will be adjusted to COMPLETED dynamically if startsAt < now
            "pricing": pricing,
            "cancellationPolicy": policy,
            "metadata": {
                "movieTitle": s["title"],
                "theatreName": t_name,
                "screenName": s["screen"]["name"],
                "sourceClassification": "VERIFIED_CURRENT_SHOWTIME",
                "screenAssignmentClassification": "MODELED_SCREEN_ASSIGNMENT"
            }
        })

output_path = "e:/SOAMS PROJECT RESOURCES/BookNGo/bookngo/scripts/seed/vijayawada/shows.json"
with open(output_path, "w") as f:
    json.dump(final_shows, f, indent=2)

print(f"Successfully generated {len(final_shows)} shows in {output_path}")
