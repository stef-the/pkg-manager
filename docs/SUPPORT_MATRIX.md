# Support matrix

What works where, as of v0.3.0 (checked 2026-12-23). Be sceptical of anything marked "code only":
it means the code was read, not run.

Legend: **verified** = run on a real system and observed; **code only** = read, not run;
**broken (verified)** = observed failing; **broken (inferred)** = the code cannot work as written.

| Manager | Windows | macOS | Linux |
|---|---|---|---|
| brew | code only | code only | code only (Linuxbrew) |
| npm | **broken (verified)**: the version probe fails with "program not found" because `npm` is `npm.cmd` | code only | code only |
| mas | n/a | code only | n/a |
| pip | detected (verified); other operations code only | code only | code only |
| cargo | detected (verified); other operations code only | code only | code only |
| winget | detected (verified); list/search output parsing is fragile and keys on the display name, not the package id (inferred) | n/a | n/a |
| apt | through WSL: detected (verified); install, remove and upgrade need root and the app never elevates, so they fail for a normal user (inferred) | n/a | same as Windows |
| flatpak, snap | n/a | n/a | code only; snap needs root (inferred) |
| dnf, pacman | n/a | n/a | code only; both need root (inferred) |
| nix, conda | code only | code only | code only |
| scoop | **broken (verified)**: same cause as npm (scoop is a script shim) | n/a | n/a |
| choco | detected (verified); install, remove and upgrade need an elevated process (inferred) | n/a | n/a |

Other features:

| Feature | Status |
|---|---|
| Tray menu actions, notifications, "launch at startup" setting, in-app update check | **broken (verified from the code and Tauri's config schema)**: they are guarded by `'__TAURI__' in window`, which Tauri v2 does not set unless `withGlobalTauri` is enabled |
| Installed apps list, remove an app | Windows and Linux removal cannot work as written (inferred); macOS code only |
| Disk usage on the dashboard | uses `df`, so it reports zeros where `df` is missing (Windows) (inferred) |
| Console windows flashing on start (Windows) | observed; fix is open as pull request #1 |

If you can confirm or correct a cell on your system, please open an issue.
