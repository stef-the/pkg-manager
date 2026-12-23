# Pkg Manager

A cross-platform package manager GUI built with SvelteKit, Tailwind CSS v4, and Tauri v2.

<!-- screenshot -->

## Install

Download the latest release from the [Releases page](https://github.com/stef-the/pkg-manager/releases/latest).

### One-line Install

#### macOS (Apple Silicon)

```bash
V=$(curl -s https://api.github.com/repos/stef-the/pkg-manager/releases/latest | grep tag_name | cut -d'"' -f4) && curl -L "https://github.com/stef-the/pkg-manager/releases/download/$V/Pkg.Manager_${V#v}_aarch64.dmg" -o /tmp/PkgManager.dmg && hdiutil attach /tmp/PkgManager.dmg && cp -R "/Volumes/Pkg Manager/Pkg Manager.app" /Applications/ && hdiutil detach "/Volumes/Pkg Manager" && xattr -cr "/Applications/Pkg Manager.app" && open "/Applications/Pkg Manager.app"
```

#### macOS (Intel)

```bash
V=$(curl -s https://api.github.com/repos/stef-the/pkg-manager/releases/latest | grep tag_name | cut -d'"' -f4) && curl -L "https://github.com/stef-the/pkg-manager/releases/download/$V/Pkg.Manager_${V#v}_x64.dmg" -o /tmp/PkgManager.dmg && hdiutil attach /tmp/PkgManager.dmg && cp -R "/Volumes/Pkg Manager/Pkg Manager.app" /Applications/ && hdiutil detach "/Volumes/Pkg Manager" && xattr -cr "/Applications/Pkg Manager.app" && open "/Applications/Pkg Manager.app"
```

#### Linux (Debian / Ubuntu)

```bash
V=$(curl -s https://api.github.com/repos/stef-the/pkg-manager/releases/latest | grep tag_name | cut -d'"' -f4) && curl -L "https://github.com/stef-the/pkg-manager/releases/download/$V/Pkg.Manager_${V#v}_amd64.deb" -o /tmp/pkg-manager.deb && sudo dpkg -i /tmp/pkg-manager.deb && pkg-manager
```

#### Linux (AppImage)

```bash
V=$(curl -s https://api.github.com/repos/stef-the/pkg-manager/releases/latest | grep tag_name | cut -d'"' -f4) && curl -L "https://github.com/stef-the/pkg-manager/releases/download/$V/Pkg.Manager_${V#v}_amd64.AppImage" -o ~/.local/bin/pkg-manager && chmod +x ~/.local/bin/pkg-manager && ~/.local/bin/pkg-manager
```

#### Windows (PowerShell)

```powershell
$v = (Invoke-RestMethod https://api.github.com/repos/stef-the/pkg-manager/releases/latest).tag_name; $vn = $v -replace '^v',''; Invoke-WebRequest -Uri "https://github.com/stef-the/pkg-manager/releases/download/$v/Pkg.Manager_${vn}_x64-setup.exe" -OutFile "$env:TEMP\PkgManagerSetup.exe"; Start-Process "$env:TEMP\PkgManagerSetup.exe" -Wait
```

## Features

### Package Managers

Detects and lists 15 package managers from a single interface (support varies by system; see
[docs/SUPPORT_MATRIX.md](docs/SUPPORT_MATRIX.md)):

- **brew** -- macOS (Homebrew)
- **npm** -- Node.js (global packages)
- **mas** -- Mac App Store
- **pip** -- Python
- **cargo** -- Rust
- **winget** -- Windows
- **apt** -- Debian / Ubuntu / WSL
- **flatpak** -- Linux
- **snap** -- Linux
- **nix**, **scoop**, **choco** (Chocolatey), **dnf**, **pacman**, **conda**

Each adapter aims to support list, search, install, uninstall, update, and outdated operations.
Some do not yet work on every system; the support matrix says which.

### Interface

- **Nord theme** with dark, light, and system modes
- **System tray** -- minimize to tray, launch on startup (configurable)
- **Keyboard shortcuts** -- `Cmd+K` command palette, `Cmd+1`-`6` view switching, `Cmd+R` refresh
- **Package pinning** -- pin packages to prevent accidental updates
- **History log** -- track every install, uninstall, and update
- **Task runner** -- batch operations with pause and cancel support
- **Debloat tool** -- identify and remove unused packages
- **Export / Import** -- save and restore your package lists
- **Terminal** -- embedded terminal for manual commands
- **Cleanup / Doctor** -- free disk space and diagnose issues

## Quick Start

### Prerequisites

- [Node.js](https://nodejs.org/) 22.x or later
- [Rust](https://www.rust-lang.org/tools/install) (stable toolchain)
- [Tauri CLI](https://tauri.app/) (`npm install -g @tauri-apps/cli`)

### Install and Run

```bash
git clone https://github.com/stef-the/pkg-manager.git
cd pkg-manager
npm install
npm run tauri:dev
```

## Build

```bash
npm run tauri:build
```

The compiled application will be in `src-tauri/target/release/bundle/`.

## Project Structure

```
src/
  routes/             SvelteKit pages
  lib/
    assets/           Static assets (icons, images)
    components/       Svelte components
    stores/           Svelte stores (reactive state)
    types/            TypeScript type definitions
    utils/            Utility functions
  app.css             Tailwind CSS entry point
  app.html            HTML template
src-tauri/
  src/
    adapters/         Package manager adapters (brew, npm, apt, etc.)
    commands.rs       Tauri command handlers
    error.rs          Error types
    models.rs         Shared data models
    lib.rs            Tauri plugin setup
    main.rs           Entry point
  Cargo.toml          Rust dependencies
  tauri.conf.json     Tauri configuration
```

## Development Commands

| Command                | Description                              |
| ---------------------- | ---------------------------------------- |
| `npm run dev`          | SvelteKit dev server (browser only)      |
| `npm run tauri:dev`    | Tauri dev mode (native window + HMR)     |
| `npm run tauri:build`  | Build native application                 |
| `npm run check`        | Svelte / TypeScript type checking        |
| `npm run test`         | Run Vitest unit tests                    |
| `npm run test:watch`   | Run Vitest in watch mode                 |
| `npm run test:e2e`     | Run Playwright end-to-end tests          |
| `npm run lint`         | ESLint                                   |
| `npm run test:coverage`| Unit tests with the coverage floor       |
| `npm run gate`         | Everything CI runs, in one command       |
| `npm run format`       | Prettier                                 |

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md). The quality bar is in [CONSTRAINTS.md](CONSTRAINTS.md) and the
open work is in the issue tracker. Security reports: [SECURITY.md](SECURITY.md).

## License

No licence has been chosen yet, so by default all rights are reserved. This is tracked in the issue tracker.
