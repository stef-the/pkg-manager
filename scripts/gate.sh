#!/usr/bin/env bash
# One-command local gate: `npm run gate` (or `bash scripts/gate.sh`).
# Runs the same checks as CI (.github/workflows/ci.yml). Exits non-zero on the first failure.
#
# Rust steps need the Tauri build prerequisites (Linux: webkit2gtk-4.1 + gtk3 dev packages;
# Windows: MSVC build tools; macOS: Xcode command line tools). If they are missing the
# Rust steps are reported as SKIPPED, loudly, and CI is then the only place they run.
# Set GATE_REQUIRE_RUST=1 (CI does) to turn a skip into a failure.
set -euo pipefail
cd "$(dirname "$0")/.."

step() { printf '\n==> %s\n' "$*"; }
SKIPPED=()

step "svelte-check (0 errors allowed)"
npm run check

step "eslint (0 errors, warnings must not exceed the count in package.json)"
npm run lint

step "unit tests + coverage floor"
npm run test:coverage

step "frontend production build"
npm run build

step "npm audit (production dependencies, high or above)"
npm audit --omit=dev --audit-level=high

CLIPPY_MAX=${CLIPPY_MAX:-30} # warning lines on 2026-12-23: 22 macOS, 25 Linux, 30 Windows; may only go down
CLIPPY_LOG=$(mktemp)
trap 'rm -f "$CLIPPY_LOG"' EXIT

rust_ready() {
  command -v cargo >/dev/null 2>&1 || return 1
  case "$(uname -s)" in
    Linux*) pkg-config --exists webkit2gtk-4.1 gtk+-3.0 2>/dev/null ;;
    MINGW*|MSYS*|CYGWIN*) command -v cl.exe >/dev/null 2>&1 || [ -n "${VCINSTALLDIR:-}" ] ;;
    *) return 0 ;;
  esac
}

if rust_ready; then
  step "cargo fmt --check (measured, not enforced: see CONSTRAINTS.md)"
  (cd src-tauri && cargo fmt --check >/dev/null 2>&1 && echo "fmt clean" || echo "fmt: differences present (tracked, not failing)")
  step "cargo clippy (warnings must not exceed CLIPPY_MAX in scripts/gate.sh)"
  (cd src-tauri && cargo clippy --locked --all-targets 2>&1 | tee "$CLIPPY_LOG" | tail -3 || true)
  n=$(grep -c '^warning' "$CLIPPY_LOG" || true)
  echo "clippy warnings: $n (max $CLIPPY_MAX)"
  if grep -q '^error' "$CLIPPY_LOG"; then echo 'clippy errors'; exit 1; fi
  if [ "$n" -gt "$CLIPPY_MAX" ]; then echo "clippy warnings above the floor"; exit 1; fi
  step "cargo test"
  (cd src-tauri && cargo test --locked)
else
  if [ "${GATE_REQUIRE_RUST:-0}" = 1 ]; then echo "Rust toolchain prerequisites missing and GATE_REQUIRE_RUST=1"; exit 1; fi
  SKIPPED+=("cargo clippy" "cargo test (Tauri build prerequisites not found)")
fi

if [ ${#SKIPPED[@]} -gt 0 ]; then
  printf '\nGATE PASSED WITH SKIPPED STEPS (CI will still run them): %s\n' "${SKIPPED[*]}"
else
  printf '\nGATE PASSED\n'
fi
