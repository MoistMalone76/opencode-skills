# Security reference

Walk this during a deep audit, or whenever a `[security]` finding appears.
Report each item as finding + evidence + severity + fix, and say which
tools were missing.

## Secrets

- Scan the tree and the history: `gitleaks detect` when installed;
  otherwise grep for key/token/password patterns.
- `.env` only as `.env.example` with placeholders; real files gitignored.
- No secrets in logs, error messages, fixtures or docs.

## Dependencies

- `pip-audit`, `npm audit`, `cargo audit` - include the advisory and the
  fixed version.
- Lock files committed; no wildcard versions.

## Input handling

- Every external input bounded: size, type, range, encoding (HTTP, files,
  CLI, DB).
- No `eval`/`exec`/`pickle`/`yaml.load` on untrusted data; parameterized
  SQL; subprocess without `shell=True` on user input.
- Paths resolved and contained: reject `..` escapes outside the allowed
  root.
- HTML escaped by default; `innerHTML` or raw output only through a
  sanitizer.
- User-supplied regex bounded (ReDoS).

## Exposure

- Bind localhost by default; auth required for anything else.
- Error pages do not leak stack traces or paths; CORS explicit, not `*`
  with credentials.
- Uploads validated (type, size, name) and stored outside the web root.

## Data and privacy

- Least privilege on files; nothing world-writable.
- Logs free of PII and secrets; retention stated.
- Third-party data used per its licence, with attribution.

## Report

One line per finding: `<title> - <file:line> - <severity> - <fix>`.
