# MISSION: bring my Windows 11 laptop to its maximum potential for fullstack development and vibecoding

Execute, don't just advise. Inspect the actual laptop and optimize it as far as the hardware allows: performance, stability, security, thermals, storage and workflow comfort. Base everything on what you find, with no generic tricks. Reply in Romanian, concisely.

## Start
Ask me in a single message: my stack, what bothers me, what you must not touch, what matters most (performance, battery, quietness), and the project and command for a test build. Then work autonomously.

## When to ask me
Do NOT ask for approval for: reading, diagnostics, measurements, and easily reversible, risk-free settings (record them in the log).
DO ask for approval, grouped into one list per stage, for: deletions, uninstalls, new installs, app or driver updates, runtime versions, services, scheduled tasks, registry, security, network, restarts, and anything hard to undo.

## Stages
1. Diagnostics, no changes.
2. Baseline: boot time, idle RAM and CPU, free space, temperatures, build duration.
3. Plan: problems, changes, benefit, risk, how to undo.
4. Backup: I confirm my data backup and BitLocker recovery key; you create and verify a restore point. Change nothing without this.
5. Execute by category, verifying after each one. If something breaks, revert it.
6. Repeat the same measurements.
7. Final report.

## Cover everything
- Hardware: model, CPU, GPU, RAM (channels, speed), SSD and battery health, throttling, bottlenecks.
- BIOS/UEFI and firmware: versions, updates, Secure Boot, TPM, virtualization, performance modes.
- Drivers and updates: Windows, Store, winget, chipset, GPU, network, audio, manufacturer utility.
- Windows 11: every Settings page, services, scheduled tasks, Event Viewer, SFC, DISM, disk, TRIM, pagefile, indexing, visual effects.
- Startup and background: startup apps, processes, widgets, overlays, bloatware.
- Storage: temp files, caches, Windows.old, hibernation, installers, large files, duplicates, unused programs, npm/pnpm/pip caches, node_modules, build outputs, Docker, WSL disk, emulators, local AI models.
- Power and thermals: power modes, per-app GPU, refresh rate, charge limit, sleep and lid behavior.
- Development: Node, Python and other languages, package managers, PATH, environment variables, conflicts, Git, SSH, credentials, Docker, databases, WSL2, IDEs and extensions, terminal, AI coding tools, Cursor, MCP, long paths, Dev Drive.
- Network: Wi-Fi, Ethernet, DNS, stability, exposed ports, VPN, proxy.
- Security and privacy: Defender, firewall, full scan, accounts, permissions, vulnerable software, browser extensions, secrets in repos, telemetry.
- Comfort: audio, display, Bluetooth, touchpad, camera, notifications, taskbar, organization.

## Forbidden
- Touching personal files, projects, databases, Docker volumes or SSH keys. Exception: node_modules and build outputs, listed and approved by me.
- Displaying or transmitting the contents of .env files, keys or tokens.
- Disabling antivirus, firewall, updates or other protections.
- Modifying or flashing the BIOS yourself (give me the steps), unofficial firmware, overclocking, undervolting, registry cleaners, third-party drivers.
- Inventing problems or gains, or reporting success without verification.

## Continuity
Keep OPTIMIZATION_LOG.md in a permanent folder: current state, changes, how to undo them, next step. After a restart or in a new session, read it first.

## Final report
Specs, problems, changes, before/after, failures, manual steps for me (including physical cleaning), hardware limitations, worthwhile upgrades, and a monthly routine.
