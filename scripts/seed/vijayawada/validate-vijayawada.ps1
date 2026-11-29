<#
.SYNOPSIS
    BookNGo Vijayawada Dataset Read-Only Validation Script.
.DESCRIPTION
    Runs strictly read-only verification queries across bookngo_user_db,
    bookngo_theatre_db, bookngo_movie_db, bookngo_show_db, bookngo_booking_db,
    and bookngo_payment_db.
    Validates screen capacities, physical seats, non-overlapping scheduling,
    active pricing, domain cancellation constraints, booking inventory,
    user/operator assignments, zero old test data, and true database isolation.
#>

[CmdletBinding()]
param(
    [string]$DbHost = "localhost",
    [string]$DbPort = "5432",
    [string]$DbUser = "postgres",
    [string]$DbPassword = "postgres",
    [string]$PsqlPath = ""
)

$ErrorActionPreference = "Stop"

Write-Host "============================================================" -ForegroundColor Cyan
Write-Host " BookNGo -- Vijayawada Dataset Read-Only Validation" -ForegroundColor Cyan
Write-Host "============================================================" -ForegroundColor Cyan

# 1. Locate psql.exe
if (-not $PsqlPath) {
    $standardPaths = @(
        "C:\Program Files\PostgreSQL\18\bin\psql.exe",
        "C:\Program Files\PostgreSQL\17\bin\psql.exe",
        "C:\Program Files\PostgreSQL\16\bin\psql.exe",
        "C:\Program Files\PostgreSQL\15\bin\psql.exe",
        "C:\Program Files\PostgreSQL\14\bin\psql.exe"
    )
    foreach ($p in $standardPaths) {
        if (Test-Path $p) {
            $PsqlPath = $p
            break
        }
    }
    if (-not $PsqlPath) {
        $cmd = Get-Command psql -ErrorAction SilentlyContinue
        if ($cmd) { $PsqlPath = $cmd.Source }
    }
}

$env:PGPASSWORD = $DbPassword

function Invoke-Query {
    param([string]$DbName, [string]$Query)
    $res = & $PsqlPath -h $DbHost -p $DbPort -U $DbUser -d $DbName -t -A -c "$Query"
    return $res.Trim()
}

$allPassed = $true

function Assert-Condition {
    param([string]$TestName, [bool]$Condition, [string]$Details)
    if ($Condition) {
        Write-Host " [PASS] $TestName" -ForegroundColor Green
        if ($Details) { Write-Host "        $Details" -ForegroundColor DarkGray }
    } else {
        Write-Host " [FAIL] $TestName" -ForegroundColor Red
        if ($Details) { Write-Host "        $Details" -ForegroundColor Red }
        $script:allPassed = $false
    }
}

$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path

# -------------------------------------------------------------
# 1. USER SERVICE & OPERATORS VERIFICATION (STRICTLY READ-ONLY)
# -------------------------------------------------------------
Write-Host ""
Write-Host "--- 1. User Service & Operator Accounts Verification ---" -ForegroundColor Yellow

$adminCount = [int](Invoke-Query -DbName "bookngo_user_db" -Query "SELECT count(DISTINCT u.user_id) FROM users u JOIN user_roles ur ON u.user_id = ur.user_id WHERE ur.role_code = 'ADMIN' AND u.account_status = 'ACTIVE';")
Assert-Condition -TestName "Exactly 1 active ADMIN account exists" -Condition ($adminCount -eq 1) -Details "Found $adminCount active ADMIN account(s)"

$adminEmail = Invoke-Query -DbName "bookngo_user_db" -Query "SELECT u.email FROM users u JOIN user_roles ur ON u.user_id = ur.user_id WHERE ur.role_code = 'ADMIN';"
Assert-Condition -TestName "ADMIN has expected email admin@bookngo.local" -Condition ($adminEmail -eq "admin@bookngo.local") -Details "ADMIN email: $adminEmail"

$operatorCount = [int](Invoke-Query -DbName "bookngo_user_db" -Query "SELECT count(DISTINCT u.user_id) FROM users u JOIN user_roles ur ON u.user_id = ur.user_id WHERE ur.role_code = 'THEATRE_OPERATOR' AND u.account_status = 'ACTIVE';")
Assert-Condition -TestName "Exactly 10 active THEATRE_OPERATOR accounts exist" -Condition ($operatorCount -eq 10) -Details "Found $operatorCount active THEATRE_OPERATOR account(s)"

$customerCount = [int](Invoke-Query -DbName "bookngo_user_db" -Query "SELECT count(DISTINCT u.user_id) FROM users u JOIN user_roles ur ON u.user_id = ur.user_id WHERE ur.role_code = 'CUSTOMER';")
Assert-Condition -TestName "Zero password-based CUSTOMER accounts pre-seeded" -Condition ($customerCount -eq 0) -Details "Pre-seeded CUSTOMER count: $customerCount (Customer auth reserved for POST /api/v1/auth/otp/request and POST /api/v1/auth/otp/verify)"

# Verify no dirty/sample users remain
$dirtyUsersCount = [int](Invoke-Query -DbName "bookngo_user_db" -Query "SELECT count(*) FROM users WHERE email LIKE '%@bookngo.com' OR email LIKE 'customer%';")
Assert-Condition -TestName "No obsolete sample test users remain in user_db" -Condition ($dirtyUsersCount -eq 0) -Details "Found $dirtyUsersCount obsolete test users"

# -------------------------------------------------------------
# 2. THEATRE OPERATOR ASSIGNMENTS VERIFICATION (STRICTLY READ-ONLY)
# -------------------------------------------------------------
Write-Host ""
Write-Host "--- 2. Theatre Operator Assignments Verification ---" -ForegroundColor Yellow

$assignmentCount = [int](Invoke-Query -DbName "bookngo_theatre_db" -Query "SELECT count(*) FROM theatre_operator_assignments WHERE status = 'ACTIVE';")
Assert-Condition -TestName "Exactly 10 active theatre operator assignments exist" -Condition ($assignmentCount -eq 10) -Details "Found $assignmentCount active assignment(s)"

# Every operator has exactly one assigned theatre
$multiTheatresPerOp = [int](Invoke-Query -DbName "bookngo_theatre_db" -Query "SELECT count(*) FROM (SELECT user_id, count(DISTINCT theatre_id) FROM theatre_operator_assignments WHERE status = 'ACTIVE' GROUP BY user_id HAVING count(DISTINCT theatre_id) > 1) sub;")
Assert-Condition -TestName "Every operator has exactly one assigned theatre (no multi-assignment)" -Condition ($multiTheatresPerOp -eq 0) -Details "Operators assigned to >1 theatre: $multiTheatresPerOp"

# Every theatre has exactly one active operator
$multiOpsPerTheatre = [int](Invoke-Query -DbName "bookngo_theatre_db" -Query "SELECT count(*) FROM (SELECT theatre_id, count(DISTINCT user_id) FROM theatre_operator_assignments WHERE status = 'ACTIVE' GROUP BY theatre_id HAVING count(DISTINCT user_id) > 1) sub;")
Assert-Condition -TestName "Every theatre has exactly one active operator" -Condition ($multiOpsPerTheatre -eq 0) -Details "Theatres with >1 operator: $multiOpsPerTheatre"

# Verify 1:1 mapping against users.json
$usersJson = Get-Content (Join-Path $ScriptDir "users.json") | ConvertFrom-Json
$opMappingMismatch = $false
foreach ($u in $usersJson) {
    if ($u.role -eq "THEATRE_OPERATOR") {
        $uId = $u.userId
        $expectedTheatreId = $u.theatreId
        $actualTheatreId = Invoke-Query -DbName "bookngo_theatre_db" -Query "SELECT theatre_id FROM theatre_operator_assignments WHERE user_id = '$uId' AND status = 'ACTIVE';"
        if ($actualTheatreId -ne $expectedTheatreId) {
            $opMappingMismatch = $true
            Write-Host "        Mismatch for $($u.email): expected $expectedTheatreId, got $actualTheatreId" -ForegroundColor Red
        }
    }
}
Assert-Condition -TestName "All 10 operators map to their intended theatres" -Condition (-not $opMappingMismatch) -Details "Verified exact 1:1 operator-to-theatre mappings"

# Orphan check: Ensure all assignment user_ids exist in user_db
$opUserIds = & $PsqlPath -h $DbHost -p $DbPort -U $DbUser -d "bookngo_theatre_db" -t -A -c "SELECT user_id FROM theatre_operator_assignments WHERE status = 'ACTIVE';"
$orphanedOpCount = 0
foreach ($ouid in ($opUserIds -split "`r?`n")) {
    if ($ouid.Trim()) {
        $uExists = [int](Invoke-Query -DbName "bookngo_user_db" -Query "SELECT count(*) FROM users WHERE user_id = '$($ouid.Trim())';")
        if ($uExists -eq 0) { $orphanedOpCount++ }
    }
}
Assert-Condition -TestName "Zero orphaned theatre_operator_assignments" -Condition ($orphanedOpCount -eq 0) -Details "Orphaned operator assignments: $orphanedOpCount"

# -------------------------------------------------------------
# 3. THEATRES, SCREENS & SEATS VERIFICATION (STRICTLY READ-ONLY)
# -------------------------------------------------------------
Write-Host ""
Write-Host "--- 3. Theatres, Screens & Physical Seats Verification ---" -ForegroundColor Yellow
$theatreCount = [int](Invoke-Query -DbName "bookngo_theatre_db" -Query "SELECT COUNT(*) FROM theatres WHERE city = 'Vijayawada' AND status = 'ACTIVE';")
Assert-Condition -TestName "10 Vijayawada theatres exist" -Condition ($theatreCount -eq 10) -Details "Found $theatreCount active Vijayawada theatres (expected 10)"

$screenCount = [int](Invoke-Query -DbName "bookngo_theatre_db" -Query "SELECT COUNT(*) FROM screens s JOIN theatres t ON s.theatre_id = t.theatre_id WHERE t.city = 'Vijayawada' AND s.status = 'ACTIVE';")
Assert-Condition -TestName "Expected 35 screens exist across theatres" -Condition ($screenCount -eq 35) -Details "Found $screenCount active screens (expected 35)"

$totalSeats = [int](Invoke-Query -DbName "bookngo_theatre_db" -Query "SELECT COUNT(*) FROM physical_seats ps JOIN screens s ON ps.screen_id = s.screen_id JOIN theatres t ON s.theatre_id = t.theatre_id WHERE t.city = 'Vijayawada';")
Assert-Condition -TestName "Physical seats count matches total screen capacities" -Condition ($totalSeats -eq 9635) -Details "Found $totalSeats total physical seats (expected 9635)"

# Check that every screen has physical seats matching its expected capacity
$theatresJson = Get-Content (Join-Path $ScriptDir "theatres.json") | ConvertFrom-Json
$screenMismatch = $false
$rawScreenSeats = & $PsqlPath -h $DbHost -p $DbPort -U $DbUser -d "bookngo_theatre_db" -t -A -c "SELECT screen_id, COUNT(*) FROM physical_seats GROUP BY screen_id;"
$screenSeatMap = @{}
foreach ($line in ($rawScreenSeats -split "`r?`n")) {
    if ($line.Trim()) {
        $parts = $line -split "\|"
        $screenSeatMap[$parts[0].Trim()] = [int]$parts[1].Trim()
    }
}
foreach ($t in $theatresJson) {
    foreach ($scr in $t.screens) {
        $scrId = $scr.screenId
        $expSeats = $scr.totalSeats
        $actSeats = if ($screenSeatMap.ContainsKey($scrId)) { $screenSeatMap[$scrId] } else { 0 }
        if ($actSeats -ne $expSeats) {
            $screenMismatch = $true
            Write-Host "        Mismatch on $($t.name) - $($scr.name): actual=$actSeats, expected=$expSeats" -ForegroundColor Red
        }
    }
}
Assert-Condition -TestName "All 35 screens have exact physical seats == screen capacity" -Condition (-not $screenMismatch) -Details "Verified physical seat rows for every screen"

# -------------------------------------------------------------
# 4. MOVIES VERIFICATION (STRICTLY READ-ONLY)
# -------------------------------------------------------------
Write-Host ""
Write-Host "--- 4. Movies Verification ---" -ForegroundColor Yellow
$movieCount = [int](Invoke-Query -DbName "bookngo_movie_db" -Query "SELECT COUNT(*) FROM movies WHERE status = 'ACTIVE';")
Assert-Condition -TestName "14 required Vijayawada releases exist" -Condition ($movieCount -eq 14) -Details "Found $movieCount active movies (expected 14)"

$requiredTitles = @("Mandaadi", "Irumudi", "Mahendragiri Varahi", "Bethlehem Kudumba Unit", "Happy Journey", "Resident Evil", "Epic - First Semester", "Secret Soldier", "Kaagitham Padavalu", "Pithapuramlo Ala Modalaindi", "Immortal", "Mirzapur: The Movie")
$missingMovies = @()
foreach ($title in $requiredTitles) {
    $exists = [int](Invoke-Query -DbName "bookngo_movie_db" -Query "SELECT COUNT(*) FROM movies WHERE title = '$title' AND status = 'ACTIVE';")
    if ($exists -eq 0) { $missingMovies += $title }
}
Assert-Condition -TestName "All mandatory Telugu titles present" -Condition ($missingMovies.Count -eq 0) -Details "Missing: $($missingMovies -join ', ')"

# -------------------------------------------------------------
# 5. SHOWS & SCHEDULING VERIFICATION (STRICTLY READ-ONLY)
# -------------------------------------------------------------
Write-Host ""
Write-Host "--- 5. Shows & Scheduling Non-Overlap Verification ---" -ForegroundColor Yellow
$showsCount = [int](Invoke-Query -DbName "bookngo_show_db" -Query "SELECT COUNT(*) FROM shows WHERE starts_at >= '2026-09-27 00:00:00+05:30' AND starts_at < '2026-09-28 04:00:00+05:30';")
Assert-Condition -TestName "All 116 verified showtimes exist" -Condition ($showsCount -eq 116) -Details "Found $showsCount shows for 2026-09-27 (expected 116)"

$overlapQuery = "SELECT count(*) FROM shows s1 JOIN shows s2 ON s1.screen_id = s2.screen_id AND s1.show_id != s2.show_id WHERE s1.starts_at < s2.ends_at AND s1.ends_at > s2.starts_at;"
$overlapCount = [int](Invoke-Query -DbName "bookngo_show_db" -Query $overlapQuery)
Assert-Condition -TestName "Zero overlapping shows on any screen" -Condition ($overlapCount -eq 0) -Details "Found $overlapCount overlapping show pairs"

# -------------------------------------------------------------
# 6. PRICING & CANCELLATION POLICIES (STRICTLY READ-ONLY)
# -------------------------------------------------------------
Write-Host ""
Write-Host "--- 6. Pricing & Cancellation Policies Verification ---" -ForegroundColor Yellow

$showsWithoutActivePricing = [int](Invoke-Query -DbName "bookngo_show_db" -Query "SELECT count(DISTINCT s.show_id) FROM shows s LEFT JOIN show_pricing p ON s.show_id = p.show_id AND p.status = 'ACTIVE' WHERE p.show_pricing_id IS NULL AND s.starts_at >= '2026-09-27 00:00:00+05:30' AND s.starts_at < '2026-09-28 04:00:00+05:30';")
Assert-Condition -TestName "Every show has active pricing records (status = ACTIVE)" -Condition ($showsWithoutActivePricing -eq 0) -Details "Shows missing active pricing: $showsWithoutActivePricing"

$missingCategoryPricingCount = [int](Invoke-Query -DbName "bookngo_show_db" -Query "SELECT count(*) FROM (SELECT s.show_id, c.cat FROM shows s CROSS JOIN (VALUES ('REGULAR'), ('PREMIUM'), ('VIP')) AS c(cat) WHERE s.starts_at >= '2026-09-27 00:00:00+05:30' AND s.starts_at < '2026-09-28 04:00:00+05:30' EXCEPT SELECT p.show_id, p.seat_category FROM show_pricing p WHERE p.status = 'ACTIVE') AS missing;")
Assert-Condition -TestName "Every show has active pricing for REGULAR, PREMIUM, and VIP" -Condition ($missingCategoryPricingCount -eq 0) -Details "Missing category pricing tuples: $missingCategoryPricingCount"

$totalPricingCount = [int](Invoke-Query -DbName "bookngo_show_db" -Query "SELECT count(*) FROM show_pricing WHERE status = 'ACTIVE';")
Assert-Condition -TestName "Total active pricing records match shows * 3 tiers (348)" -Condition ($totalPricingCount -eq 348) -Details "Found $totalPricingCount active pricing records (116 * 3 = 348)"

$showsWithoutPolicy = [int](Invoke-Query -DbName "bookngo_show_db" -Query "SELECT count(DISTINCT s.show_id) FROM shows s LEFT JOIN cancellation_policies cp ON s.show_id = cp.show_id AND cp.status = 'ACTIVE' WHERE cp.cancellation_policy_id IS NULL AND s.starts_at >= '2026-09-27 00:00:00+05:30' AND s.starts_at < '2026-09-28 04:00:00+05:30';")
Assert-Condition -TestName "Every show has an active cancellation policy (116)" -Condition ($showsWithoutPolicy -eq 0) -Details "Shows missing active policy: $showsWithoutPolicy"

$invalidPolicyCount = [int](Invoke-Query -DbName "bookngo_show_db" -Query "SELECT count(*) FROM cancellation_policies cp JOIN shows s ON cp.show_id = s.show_id WHERE (cp.policy_type = 'CANCELLABLE' AND (cp.cancellation_deadline IS NULL OR cp.cancellation_deadline >= s.starts_at)) OR (cp.policy_type = 'NON_CANCELLABLE' AND cp.cancellation_deadline IS NOT NULL);")
Assert-Condition -TestName "All cancellation policies satisfy domain constraints" -Condition ($invalidPolicyCount -eq 0) -Details "Invalid policy count: $invalidPolicyCount"

# -------------------------------------------------------------
# 7. BOOKING INVENTORY VERIFICATION (STRICTLY READ-ONLY)
# -------------------------------------------------------------
Write-Host ""
Write-Host "--- 7. Booking Service Inventory Verification ---" -ForegroundColor Yellow
$scheduledShowCount = [int](Invoke-Query -DbName "bookngo_show_db" -Query "SELECT count(*) FROM shows WHERE status = 'SCHEDULED' AND starts_at >= '2026-09-27 00:00:00+05:30' AND starts_at < '2026-09-28 04:00:00+05:30';")
$completedShowCount = [int](Invoke-Query -DbName "bookngo_show_db" -Query "SELECT count(*) FROM shows WHERE status = 'COMPLETED' AND starts_at >= '2026-09-27 00:00:00+05:30' AND starts_at < '2026-09-28 04:00:00+05:30';")
Write-Host "        Shows by status: $scheduledShowCount SCHEDULED, $completedShowCount COMPLETED" -ForegroundColor DarkGray

$inventoryShowsCount = [int](Invoke-Query -DbName "bookngo_booking_db" -Query "SELECT count(DISTINCT show_id) FROM show_seat_inventory;")
Assert-Condition -TestName "Inventory initialized exclusively for SCHEDULED shows" -Condition ($inventoryShowsCount -eq $scheduledShowCount) -Details "Shows with inventory: $inventoryShowsCount (matching $scheduledShowCount SCHEDULED shows)"

$showsJson = Get-Content (Join-Path $ScriptDir "shows.json") | ConvertFrom-Json
$invMismatch = $false
$rawScheduledShows = & $PsqlPath -h $DbHost -p $DbPort -U $DbUser -d "bookngo_show_db" -t -A -c "SELECT show_id FROM shows WHERE status = 'SCHEDULED';"
$scheduledShowSet = [System.Collections.Generic.HashSet[string]]::new()
foreach ($sid in ($rawScheduledShows -split "`r?`n")) {
    if ($sid.Trim()) { [void]$scheduledShowSet.Add($sid.Trim()) }
}

$rawInvCounts = & $PsqlPath -h $DbHost -p $DbPort -U $DbUser -d "bookngo_booking_db" -t -A -c "SELECT show_id, count(*) FROM show_seat_inventory GROUP BY show_id;"
$invCountMap = @{}
foreach ($line in ($rawInvCounts -split "`r?`n")) {
    if ($line.Trim()) {
        $parts = $line -split "\|"
        $invCountMap[$parts[0].Trim()] = [int]$parts[1].Trim()
    }
}

foreach ($s in $showsJson) {
    $sId = $s.showId
    if ($scheduledShowSet.Contains($sId)) {
        $scrId = $s.screenId
        $pSeatCount = if ($screenSeatMap.ContainsKey($scrId)) { $screenSeatMap[$scrId] } else { 0 }
        $invCount = if ($invCountMap.ContainsKey($sId)) { $invCountMap[$sId] } else { 0 }
        if ($pSeatCount -ne $invCount) {
            $invMismatch = $true
            Write-Host "        Inventory mismatch for show $($sId): physical=$pSeatCount, inventory=$invCount" -ForegroundColor Red
        }
    }
}
Assert-Condition -TestName "Every SCHEDULED show has COUNT(inventory) == COUNT(physical_seats)" -Condition (-not $invMismatch) -Details "Verified inventory counts against screen capacities"

# -------------------------------------------------------------
# 8. PAYMENT DB CLEANLINESS (STRICTLY READ-ONLY)
# -------------------------------------------------------------
Write-Host ""
Write-Host "--- 8. Payment Database Cleanliness Verification ---" -ForegroundColor Yellow
$paymentCount = [int](Invoke-Query -DbName "bookngo_payment_db" -Query "SELECT count(*) FROM payments;")
$attemptCount = [int](Invoke-Query -DbName "bookngo_payment_db" -Query "SELECT count(*) FROM payment_attempts;")
$refundCount = [int](Invoke-Query -DbName "bookngo_payment_db" -Query "SELECT count(*) FROM refund_reversals;")
$paymentTotal = $paymentCount + $attemptCount + $refundCount
Assert-Condition -TestName "Payment database remains clean (0 rows)" -Condition ($paymentTotal -eq 0) -Details "Found $paymentTotal records in payment_db (expected 0)"

# -------------------------------------------------------------
# 9. DATABASE ISOLATION VERIFICATION (STRICTLY READ-ONLY)
# -------------------------------------------------------------
Write-Host ""
Write-Host "--- 9. Database Isolation Verification ---" -ForegroundColor Yellow

# Inspect theatre_operator_assignments.user_id: ensure no FK constraint exists
$opUserFkCount = [int](Invoke-Query -DbName "bookngo_theatre_db" -Query "SELECT count(*) FROM information_schema.key_column_usage WHERE table_name = 'theatre_operator_assignments' AND column_name = 'user_id' AND constraint_name IN (SELECT constraint_name FROM information_schema.table_constraints WHERE constraint_type = 'FOREIGN KEY');")
Assert-Condition -TestName "theatre_db.theatre_operator_assignments.user_id has NO foreign key constraint" -Condition ($opUserFkCount -eq 0) -Details "user_id is application-level UUID reference (no cross-DB FK)"

$showCrossFk = [int](Invoke-Query -DbName "bookngo_show_db" -Query "SELECT count(*) FROM information_schema.constraint_column_usage WHERE table_schema = 'public' AND table_name IN ('movies', 'theatres', 'screens');")
Assert-Condition -TestName "Show DB has zero FK constraints to movie_db or theatre_db" -Condition ($showCrossFk -eq 0) -Details "No external table references in Show DB constraints"

$bookingCrossFk = [int](Invoke-Query -DbName "bookngo_booking_db" -Query "SELECT count(*) FROM information_schema.constraint_column_usage WHERE table_schema = 'public' AND table_name IN ('physical_seats', 'shows', 'movies', 'theatres');")
Assert-Condition -TestName "Booking DB has zero FK constraints to other databases" -Condition ($bookingCrossFk -eq 0) -Details "No external table references in Booking DB constraints"

$movieFkCount = [int](Invoke-Query -DbName "bookngo_movie_db" -Query "SELECT count(*) FROM information_schema.table_constraints WHERE constraint_type = 'FOREIGN KEY' AND table_schema = 'public';")
Assert-Condition -TestName "Movie DB has zero external FKs" -Condition ($movieFkCount -eq 0) -Details "Movie DB completely decoupled"

# -------------------------------------------------------------
# 10. STRUCTURED SEPARATE REPORTS
# -------------------------------------------------------------
Write-Host ""
Write-Host "============================================================" -ForegroundColor Cyan
Write-Host "                   STRUCTURED REPORTS                       " -ForegroundColor Cyan
Write-Host "============================================================" -ForegroundColor Cyan

# Report A: Users
Write-Host ""
Write-Host "--- A. USERS REPORT ---" -ForegroundColor Yellow
$userReportLines = & $PsqlPath -h $DbHost -p $DbPort -U $DbUser -d "bookngo_user_db" -c "SELECT ur.role_code, count(DISTINCT u.user_id) AS user_count FROM user_roles ur JOIN users u ON ur.user_id = u.user_id GROUP BY ur.role_code;"
Write-Host "$userReportLines"
Write-Host "Note: CUSTOMER account count is 0 as customer authentication is exclusively OTP-driven (POST /api/v1/auth/otp/request and POST /api/v1/auth/otp/verify)." -ForegroundColor DarkGray

# Report B: Operators
Write-Host ""
Write-Host "--- B. OPERATORS REPORT (Operator -> Theatre Mapping) ---" -ForegroundColor Yellow
$mappingQuery = @"
SELECT 
    toa.assignment_id,
    u.email AS operator_email,
    t.name AS assigned_theatre,
    toa.theatre_id,
    toa.status AS assignment_status
FROM theatre_operator_assignments toa
JOIN theatres t ON toa.theatre_id = t.theatre_id
JOIN dblink('dbname=bookngo_user_db user=postgres password=$DbPassword', 'SELECT user_id, email FROM users') AS u(user_id uuid, email varchar)
  ON toa.user_id = u.user_id
ORDER BY t.name;
"@
# In case dblink is not enabled, use application query join
$opDataQuery = "SELECT toa.assignment_id, toa.user_id, t.name, toa.theatre_id, toa.status FROM theatre_operator_assignments toa JOIN theatres t ON toa.theatre_id = t.theatre_id ORDER BY t.name;"
$rawOpData = & $PsqlPath -h $DbHost -p $DbPort -U $DbUser -d "bookngo_theatre_db" -t -A -c "$opDataQuery"
Write-Host ("{0,-32} -> {1,-30} ({2})" -f "Operator Email", "Assigned Theatre", "Status") -ForegroundColor Cyan
Write-Host ("-" * 75) -ForegroundColor DarkGray
foreach ($row in ($rawOpData -split "`r?`n")) {
    if ($row.Trim()) {
        $parts = $row -split "\|"
        $asgnId = $parts[0]
        $uId = $parts[1]
        $tName = $parts[2]
        $tId = $parts[3]
        $status = $parts[4]
        $uEmail = Invoke-Query -DbName "bookngo_user_db" -Query "SELECT email FROM users WHERE user_id = '$uId';"
        Write-Host ("{0,-32} -> {1,-30} [{2}]" -f $uEmail, $tName, $status) -ForegroundColor Green
    }
}

Write-Host ""
Write-Host "============================================================" -ForegroundColor Cyan
if ($allPassed) {
    Write-Host " ALL VALIDATIONS PASSED SUCCESSFULLY!" -ForegroundColor Green
} else {
    Write-Host " VALIDATION FAILED -- CHECK ERRORS ABOVE." -ForegroundColor Red
}
Write-Host "============================================================" -ForegroundColor Cyan
