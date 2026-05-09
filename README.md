# CINEMA BOOKING WEB APPLICATION

An ASP.NET Core MVC cinema booking system with dynamic seat selection, per-seat pricing, transaction-safe reservation logic, and Chapa payment integration.

## Current Status

This repository currently includes:

- Movie browsing/search and showtime selection.
- Dynamic seat map rendering per showtime/screen.
- Screen and seat management (admin).
- Front-row VIP seat rule during seat generation.
- Seat-level pricing:
  - `VIP` = `150 ETB`
  - `Standard` = `100 ETB`
- Checkout and ticket totals based on selected seat types.
- Chapa payment initialization, callback handling, and verification.
- Transaction-based booking finalization to reduce double-booking risk.

## Tech Stack

- ASP.NET Core MVC (.NET 6)
- Entity Framework Core + SQL Server
- ASP.NET Core Identity
- Vanilla JavaScript + Razor Views
- Chapa API (test mode)

## Payment Gateway

Stripe has been replaced with **Chapa**.

Configured keys are read from:

- `ChapaSettings:SecretKey`
- `ChapaSettings:BaseUrl`

The default API base URL is:

- `https://api.chapa.co/v1/`

## Important Security Note

Do **not** commit real payment keys.

Recommended local setup:

1. Keep `TriangleCinema/appsettings.json` with a placeholder/empty secret.
2. Store your real key in user-secrets:

```powershell
cd TriangleCinema
dotnet user-secrets set "ChapaSettings:SecretKey" "YOUR_CHAPA_TEST_SECRET"
dotnet user-secrets list
```

If a key was ever committed, rotate it immediately in Chapa dashboard.

## Local Setup

1. Clone the repository.
2. Configure SQL Server connection string in `TriangleCinema/appsettings.json`.
3. Initialize the database using the transferable SQL script:
   - File: `database/TriangleCinema_Setup.sql`
   - Run it in SQL Server Management Studio (SSMS) against your SQL Server instance.
   - The script will:
     - create `TriangleCinema_Dev` if it does not exist
     - apply all EF Core migrations idempotently
  - seed starter movie records from `TriangleCinema.sql` when `Movies` is empty
4. (Optional alternative) Apply migrations from code with `dotnet ef database update`.
5. Configure Chapa secret key using user-secrets.
6. Run the app:

```powershell
cd TriangleCinema
dotnet run
```

The app listens on:

- `http://localhost:5000`
- `https://localhost:5001`

## Transferable SQL File

For teammate onboarding or fresh-machine setup, use:

- `database/TriangleCinema_Setup.sql`

This script is generated from the current EF Core migration history and is safe to re-run.

Starter movie seed behavior:

- The setup script includes a `STARTER_MOVIES_SEED_BLOCK`.
- Seed data is inserted only if `[dbo].[Movies]` exists and has no rows.

## Running Notes (Windows App Control)

On some machines, Windows Application Control may block generated apphost executables.

This project is configured with:

- `<UseAppHost>false</UseAppHost>`

in `TriangleCinema/TriangleCinema.csproj` to avoid launching the blocked `.exe` path.

If you get a build copy-lock error (`TriangleCinema.dll` in use), stop any running app instance first (Ctrl+C), then rerun build/run.

## Seat Management and VIP Rule

Seat generation is available in the admin screens module.

- Endpoint/action: `ScreensController.GenerateSeats`
- Rule implemented: first generated row is marked `VIP`; all other rows are `Standard`.

Note: existing screens keep existing seat types until seats are regenerated.

## Booking and Ticket Flow

1. User selects seats from interactive map.
2. UI shows dynamic total based on actual selected seats.
3. Server computes final amount from seat types before payment initialization.
4. Chapa checkout redirects user back via callback URL.
5. Server verifies transaction and finalizes booking in a DB transaction.
6. Ticket view displays dynamic details:
   - Movie
   - Date/time
   - Selected seat labels
   - Final paid total

## Chapa Callback Testing (ngrok)

For local callback testing, expose localhost using ngrok and start booking from ngrok URL (not localhost):

```powershell
ngrok http https://localhost:5001
```

Why: session and callback domain must stay consistent.

## Known Warnings

You may see warnings such as:

- `NETSDK1138` (.NET 6 out of support)
- nullable reference warnings (`CS8618`)

These do not necessarily block runtime, but should be cleaned up incrementally.

## License

This project is licensed under the [MIT License](LICENSE).
