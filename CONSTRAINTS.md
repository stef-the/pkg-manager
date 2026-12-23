# Constraints (the quality bar)

Last reviewed: 2026-12-23

This is the bar every change has to meet, for human and automated contributors alike. Do not
weaken it to make a change pass: fix the change, or open an issue to discuss the bar. The
numbers below are what the code measured on the review date, not aspirations. They may only
move in the right direction.

## How it is checked

`npm run gate` runs everything below that can run on your machine, and CI
(`.github/workflows/ci.yml`) runs all of it on every pull request.

| Dimension | Rule today | Checked by | Where |
|---|---|---|---|
| Types | 0 errors from svelte-check | `npm run check` | gate, CI |
| Lint | 0 errors; warnings at most 118 (`--max-warnings` in `package.json`) | `npm run lint` | gate, CI |
| Unit tests | All pass | `npm test` | gate, CI |
| Coverage (TypeScript) | At least 17% statements, 9% branches, 19% functions, 17% lines (`vite.config.ts`) | `npm run test:coverage` | gate, CI |
| Build | Production frontend build succeeds | `npm run build` | gate, CI |
| Dependencies (shipped) | `npm audit --omit=dev` finds nothing at high or above | `npm audit` | gate, CI |
| Rust compile and tests | `cargo check` and `cargo test` pass with `--locked` on Linux, Windows and macOS | cargo | CI (gate when the Tauri prerequisites are installed) |
| Rust lint | `cargo clippy` warning lines at most 30 | cargo clippy | CI, gate |

## Floor (always, no exceptions)

- No new lint or type suppression comments (`@ts-ignore`, `eslint-disable`, `#[allow(...)]`) without a
  comment naming the issue that tracks removing it.
- No empty `catch {}` or `let _ =` that hides an error the user could act on.
- No skipped or deleted tests without the reason in the pull request.
- No secrets in source. Use GitHub secret scanning; never commit tokens or keys.
- Input that reaches a command line (package names, search text, URLs, paths) is validated, and
  passed as separate arguments, never through a shell string.
- A change that adds a dependency that ships in the app, a new Tauri permission, or a new network
  request needs the maintainer's approval in the issue first.

## Definition of done

- Tested: a test fails if the behaviour breaks. Bug fixes start with a failing test.
- Documented: someone who did not write it can run and change it from the repository alone.
- No hidden dependencies on one person's machine, account or token.
- Honest about limits: known gaps are written down, not smoothed over.

## Measured, not yet enforced (ratchets: must not get worse)

| Metric | Measured 2026-12-23 | Direction |
|---|---|---|
| Rust unit tests | 0 | up |
| rustfmt differences | 1802 diff lines | down to 0, then enforce |
| Prettier | `npm run format` cannot format `.svelte` files (no Svelte plugin); 21 files differ | fix, then enforce |
| svelte-check warnings | 4 | down |
| Release installer size | Windows setup 2.2 MB, MSI 3.8 MB, deb 3.6 MB, AppImage 81 MB (v0.3.0) | down / budget |
| Windows executable | 11.0 MB (v0.3.0) | down |
| Time to window | about 0.6 s on one Windows 11 PC (v0.3.0) | down |
| Memory after start | about 350 to 500 MB working set across the app and its 6 WebView2 processes, one PC | down |

## Exceptions

None.
