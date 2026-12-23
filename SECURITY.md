# Security policy

Pkg Manager runs package-manager commands on your computer, so we treat security reports seriously.

## Reporting a vulnerability

Please do not open a public issue with the details.

Use GitHub's private reporting: on the repository page choose **Security** then **Report a vulnerability**.
If that option is not shown, open an issue that says only "I have a security report" (no details) and a
maintainer will arrange a private channel.

We aim to acknowledge a report within 7 days. This is a small, volunteer-maintained project, so fixes
may take longer; we will tell you where it stands.

## Supported versions

Only the latest release receives fixes.

## What the app does and does not do

- It runs the package managers already installed on your computer (`brew`, `npm`, `winget`, ...) with
  the arguments you ask for. It does not ask for administrator rights itself.
- It does not collect analytics.
- Releases are currently **not code-signed** and have no published checksums. Verify what you download
  by building from source if that matters to you. Tracking issues are in the backlog.
