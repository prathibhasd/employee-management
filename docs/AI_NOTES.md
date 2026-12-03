# AI-assisted development notes

**Tool used:** Claude code  for the specification, code generation and troubleshooting.

**Process**
1. Wrote `docs/SPEC.md` first (data model, highlight rule, API contract, UI states, acceptance criteria).
2. Used the spec as context to generate the Laravel API, tests and Flutter app.
3. Installed PHP and Composer, fixed my own environment issues (missing PHP extensions), ran `php artisan test` (all pass) and verified the API and Flutter UI myself.

**Decisions I reviewed**
- The highlight rule is computed on the server only (`Employee::isHighlighted()`); Flutter just renders `is_highlighted`.
- "More than 5 years" is strict, with a boundary test (exactly 5 years is not highlighted).
- SQLite is used for zero-setup; MySQL/Postgres only needs `.env` changes.
- Seed dates are relative to today so the demo stays valid.