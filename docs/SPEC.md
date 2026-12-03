# Spec: Employee Management (v1)

## 1. Goal
Show all employees in a Flutter app backed by a Laravel API. Active employees with more than 5 years of service are highlighted green.

## 2. Scope
In: list employees (read-only), highlight rule, seed data, tests.
Out (v1): auth, create/edit/delete, pagination, search.

## 3. Data model: `employees`
| column | type | notes |
|---|---|---|
| id | bigint PK | |
| name | string | required |
| email | string | required, unique |
| department | string | required |
| designation | string | required |
| joining_date | date | required |
| status | string (`active`/`inactive`) | default `active` |
| timestamps | | |

## 4. Business rule (single source of truth: backend)
`is_highlighted = status == 'active' AND joining_date < (today - 5 years)`

- "More than 5 years" = **strictly** greater. Joined exactly 5 years ago today => NOT highlighted; joined 5 years and 1 day ago => highlighted.
- `years_of_service` = whole completed years (informational).
- The client never recomputes the rule; it only renders `is_highlighted`. This avoids drift and clock/timezone mismatch between app and server.

## 5. API
`GET /api/employees` -> `200`
```json
{ "data": [ { "id":1, "name":"Asha Rao", "email":"asha.rao@zylu.test", "department":"Engineering",
  "designation":"Lead Engineer", "joining_date":"2018-03-12", "status":"active",
  "years_of_service":8, "is_highlighted":true } ] }
```
Ordered by `joining_date` ascending (longest-serving first).

## 6. Flutter UI
- Single screen "Employees": list of cards (name, designation, department, joined date, years, status chip).
- Highlighted rows: green background + green border.
- States: loading spinner, error with Retry, empty message, pull-to-refresh.
- Base URL configurable: `--dart-define=API_BASE_URL=...` (default `http://10.0.2.2:8000` for Android emulator).

## 7. Acceptance criteria
1. Seeder creates a mix: active >5y, active <5y, active exactly 5y (boundary), inactive >5y.
2. Only "active >5y" rows are green; boundary and inactive rows are not.
3. Feature tests cover all four cases and pass.
4. App shows loading / error / empty states.

## 8. Decisions
- SQLite for zero setup. Eloquent API Resource for response shaping. Plain `StatefulWidget` + `http` package to keep the code easy to read and explain.
