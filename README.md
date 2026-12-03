# Employee Management: Laravel + Flutter

![App screenshot](docs/screenshot.png)

Lists employees; **active employees with more than 5 years of service are highlighted green**.

- Spec: [`docs/SPEC.md`](docs/SPEC.md)
- AI process notes: [`docs/AI_NOTES.md`](docs/AI_NOTES.md)

## Structure
- `backend/`: Laravel REST API (SQLite)
- `flutter_app/`: Flutter app
- `docs/`: spec, AI notes, screenshot

## Run the backend (PHP 8.2+, Composer; SQLite is built into PHP)

Windows (PowerShell):
```powershell
cd backend
composer install
copy .env.example .env
php artisan key:generate
New-Item database\database.sqlite -ItemType File -Force
php artisan migrate:fresh --seed --force
php artisan serve --host=0.0.0.0 --port=8000
```

macOS / Linux:
```bash
cd backend
composer install
cp .env.example .env
php artisan key:generate
touch database/database.sqlite
php artisan migrate:fresh --seed --force
php artisan serve --host=0.0.0.0 --port=8000
```

Check it: open http://localhost:8000/api/employees (JSON for 8 employees).

Run the tests: `php artisan test`

## Run the Flutter app (Flutter 3.22+)

Keep the backend running, then in a second terminal:
```bash
cd flutter_app
flutter create . --platforms=android,ios,web   # generates platform folders if missing
flutter pub get
flutter run -d chrome --dart-define=API_BASE_URL=http://localhost:8000
```
- Android emulator: run `flutter run` with no define (it defaults to `http://10.0.2.2:8000`).
- Real device: use your computer's LAN IP in `API_BASE_URL`.

## Expected result (seed data)
Green: Asha Rao, Vikram Shah, Meera Iyer (5 years + 1 day).
Not green: Karan Patel (exactly 5 years), Divya and Rohit (under 5 years), Sanjay and Neha (inactive).

## Design notes
- The rule lives in `Employee::isHighlighted()` and is exposed as `is_highlighted`; the app only renders it.
- "More than 5 years" is strict (`joining_date < today - 5 years`).
- Seed dates are relative to today, so the demo never goes stale.
- Database: SQLite for zero setup; switching to MySQL/Postgres only needs `.env` changes.