# Contributing

Thanks for helping. Small, focused pull requests are easiest to review.

## Set up

Requirements: Node.js 22, Rust (stable), and the Tauri v2 prerequisites for your system
(<https://tauri.app/start/prerequisites/>): Linux needs webkit2gtk 4.1 and GTK 3 development
packages, Windows needs the Microsoft C++ build tools and WebView2, macOS needs the Xcode command
line tools.

```bash
git clone https://github.com/stef-the/pkg-manager.git
cd pkg-manager
npm ci
npm run tauri:dev      # native window with hot reload
npm run dev            # browser only: the UI runs, but every call to the Rust side fails
```

## Before you open a pull request

```bash
npm run gate
```

This is the same set of checks CI runs (see [CONSTRAINTS.md](CONSTRAINTS.md) for the thresholds). If
the Tauri prerequisites are not installed the Rust steps are reported as skipped and CI runs them.

## Rules of the road

- Pick an issue first; the ones labelled `ready` need no further decision. Issues labelled
  `needs-owner` need the maintainer to decide something before work starts.
- Branch from `main`, one logical change per pull request, squash-merged.
- Add or update a test. Bug fixes start with a test that fails.
- Never test against your real packages: use fakes or read-only commands (`list`, `--version`).
  The app installs, removes and upgrades software.
- Do not lower a threshold or add a suppression to get a check to pass.
- Link the issue in the pull request (`Closes #N`).

## Project layout

See `README.md` and `CLAUDE.md` for the layout. The Rust backend (`src-tauri/src`) has one adapter per
package manager in `adapters/`; commands the UI can call are in `commands.rs`.

## Code of conduct

Be kind and assume good faith. Harassment is not tolerated.
