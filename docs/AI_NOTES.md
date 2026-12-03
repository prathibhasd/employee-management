# AI-assisted development notes
1. Wrote `SPEC.md` first (data model, rule, API contract, acceptance criteria) and used it as the context for the coding agent.
2. The agent generated backend and Flutter code from the spec; I reviewed every file.
3. Decisions I made and verified myself:
   - Rule computed server-side only (one source of truth).
   - Strict "more than 5 years", with a boundary test.
   - Relative seed dates so tests and demo stay valid.
4. Worth checking in review: `Employee::yearsOfService()`, Carbon `lt(today()->subYears(5))`, the FutureBuilder retry flow.
