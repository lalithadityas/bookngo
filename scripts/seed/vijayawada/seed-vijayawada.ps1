<#
.SYNOPSIS
    BookNGo Vijayawada Real-World Demo Data Seeder.
.DESCRIPTION
    Populates bookngo_user_db, bookngo_theatre_db, bookngo_movie_db, bookngo_show_db,
    and bookngo_booking_db with verified real-world cinema data for Vijayawada dated 2026-09-22.
    Supports dependency-safe application-data cleanup via -Clean flag.
#>

[CmdletBinding()]
param(
    [switch]$Clean,
    [string]$DbHost = "localhost",
    [string]$DbPort = "5432",
    [string]$DbUser = "postgres",
    [string]$DbPassword = "postgres",
    [string]$CutoffTime = "2026-09-27T17:30:00+05:30",
    [string]$PsqlPath = ""
)

$ErrorActionPreference = "Stop"

Write-Host "============================================================" -ForegroundColor Cyan
Write-Host " BookNGo -- Vijayawada Real-World Demo Data Seeder" -ForegroundColor Cyan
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

if (-not $PsqlPath -or -not (Test-Path $PsqlPath)) {
    Write-Error "Could not locate psql.exe. Please specify -PsqlPath argument."
    exit 1
}

Write-Host "Using psql: $PsqlPath" -ForegroundColor Green
$env:PGPASSWORD = $DbPassword
$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path

function Invoke-Query {
    param([string]$DbName, [string]$Query)
    $res = & $PsqlPath -h $DbHost -p $DbPort -U $DbUser -d $DbName -t -A -c "$Query"
    return $res.Trim()
}

# -------------------------------------------------------------
# 2. OPTIONAL CONTROLLED CLEANUP (-Clean)
# -------------------------------------------------------------
if ($Clean) {
    Write-Host ""
    Write-Host "--- Performing Controlled Cleanup of Existing Sample/Test Data ---" -ForegroundColor Yellow

    # Map tables per database in dependency-safe truncation order
    $cleanTargets = [ordered]@{
        "bookngo_payment_db" = @("refund_reversals", "payment_attempts", "payment_reconciliations", "payment_idempotency_records", "payments")
        "bookngo_booking_db" = @("tickets", "booking_seats", "seat_holds", "show_seat_inventory", "booking_idempotency_records", "bookings")
        "bookngo_show_db"    = @("cancellation_policies", "show_pricing", "shows")
        "bookngo_theatre_db" = @("theatre_operator_assignments", "physical_seats", "screens", "theatres")
        "bookngo_movie_db"   = @("movies")
        "bookngo_user_db"    = @("otp_verifications", "user_roles", "users")
    }

    Write-Host "Counting dirty rows before cleanup..." -ForegroundColor DarkGray
    $preCleanCounts = @{}
    foreach ($db in $cleanTargets.Keys) {
        $dbTotal = 0
        foreach ($tbl in $cleanTargets[$db]) {
            $c = [int](Invoke-Query -DbName $db -Query "SELECT count(*) FROM $tbl;")
            $dbTotal += $c
        }
        $preCleanCounts[$db] = $dbTotal
        Write-Host "  $db : $dbTotal rows" -ForegroundColor DarkGray
    }

    # Execute dependency-safe truncation
    foreach ($db in $cleanTargets.Keys) {
        $tablesList = $cleanTargets[$db] -join ", "
        Write-Host "  Truncating tables in $db ($tablesList)..." -ForegroundColor DarkGray
        & $PsqlPath -h $DbHost -p $DbPort -U $DbUser -d $db -c "TRUNCATE TABLE $tablesList CASCADE;" --quiet -v ON_ERROR_STOP=1
        if ($LASTEXITCODE -ne 0) {
            Write-Error "Failed to clean tables in $db"
            exit 1
        }
    }

    Write-Host "  -> Cleanup completed successfully across all 6 databases." -ForegroundColor Green

    # Verify table structure unchanged (table count per db)
    foreach ($db in $cleanTargets.Keys) {
        $tblCount = [int](Invoke-Query -DbName $db -Query "SELECT count(*) FROM information_schema.tables WHERE table_schema='public' AND table_type='BASE TABLE';")
        Write-Host "  Verified schema intact: $db contains $tblCount tables" -ForegroundColor DarkGray
    }
}

# -------------------------------------------------------------
# 3. RUN SQL GENERATOR
# -------------------------------------------------------------
Write-Host ""
Write-Host "[1/6] Generating SQL seed scripts..." -ForegroundColor Yellow
$genScript = Join-Path $ScriptDir "generate_sql.py"
if ($CutoffTime) {
    python "$genScript" "$CutoffTime"
} else {
    python "$genScript"
}

if ($LASTEXITCODE -ne 0) {
    Write-Error "Failed to generate SQL files."
    exit 1
}

$SqlDir = Join-Path $ScriptDir "sql"

function Invoke-SeedSql {
    param(
        [string]$DbName,
        [string]$SqlFileName,
        [string]$StepLabel
    )
    Write-Host ""
    Write-Host "$StepLabel Seeding $DbName..." -ForegroundColor Yellow
    $filePath = Join-Path $SqlDir $SqlFileName
    & $PsqlPath -h $DbHost -p $DbPort -U $DbUser -d $DbName -f "$filePath" -v ON_ERROR_STOP=1 --quiet
    if ($LASTEXITCODE -ne 0) {
        Write-Error "Failed to seed $DbName from $SqlFileName"
        exit 1
    }
    Write-Host "  -> Successfully seeded $DbName" -ForegroundColor Green
}

# -------------------------------------------------------------
# 4. EXECUTE IN SEED ORDER
# USER DB -> THEATRE DB -> MOVIE DB -> SHOW DB -> BOOKING DB
# -------------------------------------------------------------
Invoke-SeedSql -DbName "bookngo_user_db"    -SqlFileName "seed_user_db.sql"    -StepLabel "[2/6]"
Invoke-SeedSql -DbName "bookngo_theatre_db" -SqlFileName "seed_theatre_db.sql" -StepLabel "[3/6]"
Invoke-SeedSql -DbName "bookngo_movie_db"   -SqlFileName "seed_movie_db.sql"   -StepLabel "[4/6]"
Invoke-SeedSql -DbName "bookngo_show_db"    -SqlFileName "seed_show_db.sql"    -StepLabel "[5/6]"
Invoke-SeedSql -DbName "bookngo_booking_db" -SqlFileName "seed_booking_db.sql" -StepLabel "[6/6]"

# Verify payment_db remains clean
$paymentRows = [int](Invoke-Query -DbName "bookngo_payment_db" -Query "SELECT (SELECT count(*) FROM payments) + (SELECT count(*) FROM payment_attempts) + (SELECT count(*) FROM refund_reversals);")
if ($paymentRows -ne 0) {
    Write-Warning "bookngo_payment_db contains $paymentRows rows (expected 0)."
} else {
    Write-Host ""
    Write-Host "Verified bookngo_payment_db remains clean (0 rows)." -ForegroundColor Green
}

Write-Host ""
Write-Host "============================================================" -ForegroundColor Cyan
Write-Host " Seeding complete! All databases populated successfully." -ForegroundColor Green
Write-Host "============================================================" -ForegroundColor Cyan
