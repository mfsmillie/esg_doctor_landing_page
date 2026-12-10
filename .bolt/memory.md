# Project memory

## Product intent & audience

- Healthcare/surgical site (Nitinote Surgical) with a "request a consultation" flow; consultation form data persisted to the project's database.
- Practices have personalization pages; the physician's email is entered during setup and should receive consultation request notifications.
- Emails go to the physician as primary recipient, with mfsmillie@gmail.com and info@nitinotesurgical.com as BCC copies.

## Brand personality & voice

- Not yet inferred beyond global design instructions in `.bolt/prompt`.

## Visual design & UX direction

- Form validation should reject blank or whitespace-only inputs for required fields (City, Country required).
- Email recipients must not be changeable by visitors via the form; privacy notice should explain who receives submitted info.

## Decisions, constraints & rationale

- Planned: keep DB persistence as the reliable record, add email delivery (physician + hidden BCC to mfsmillie@gmail.com and info@nitinotesurgical.com), replies route to the requester.
- Requirements: prevent duplicate submissions/emails, spam protection, handle delivery failures (store request even if email fails, track for retry), flag invalid/missing physician emails without discarding requests.
- Stack: Vite + React (JSX), Tailwind CSS, lucide-react icons; avoid extra UI/icon packages unless necessary (per `.bolt/prompt`).

## Open questions & assumptions

- Location of the personalization page / where the physician email is saved — not found in current project; connection must be identified.
- Sending email address and whether an email delivery service already exists — unconfirmed.
- Authorization for BCC recipients to receive full consultation details, including possible health information — needs confirmation.
- No email/notification delivery currently configured; this is the next implementation step.