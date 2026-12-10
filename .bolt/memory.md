# Project memory

## Product intent & audience

- Website includes a "request a consultation" flow (likely a healthcare/practice site, given "care team" wording).
- Consultation form data is persisted to the project's database (consultation requests table); no email/notification delivery is configured yet — requests must be reviewed in the DB.

## Brand personality & voice

- Not yet inferred beyond global design instructions in `.bolt/prompt`.

## Visual design & UX direction

- Form validation should reject blank or whitespace-only inputs for required fields (City, Country added as required).

## Decisions, constraints & rationale

- Added required City and Country fields to the consultation form; values saved with each request.
- Existing saved requests left unchanged when the form schema changed.
- Stack: Vite + React (JSX), Tailwind CSS, lucide-react icons; avoid installing extra UI/icon packages unless necessary (per `.bolt/prompt`).

## Open questions & assumptions

- Assumed the site is healthcare-related ("care team" reference) — confirm.
- Automatic email or notification on new consultation requests is not configured; user may want this next.
- Exact database/backend mechanism for saving requests not yet detailed in memory.