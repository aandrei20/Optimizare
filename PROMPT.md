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

## Check these first
These are easy to miss and matter most:
- Windows Update: the date of the last cumulative update that really installed (build number, not just "checked today"), and every failed one with its error code. If monthly security updates are blocked, that is priority 1, never "optional".
- Real power state, on AC and on battery: energy saver, effective power mode, manufacturer mode (for example Fn+Q). Measure the clock under load before and after; a correct power plan can still be capped by another layer.
- Unexpected shutdowns in the last 30 days. Ask me how they happen.
- Backup: which projects exist only on this laptop. Check for unpushed commits and uncommitted changes, also in the Recycle Bin.

If updates fail with 0x800F0831 or DISM RestoreHealth fails with 0x800F0915, don't repeat it blindly and don't jump to reinstalling Windows:
1. List the packages registered in Component Based Servicing whose .mum or .cat file is missing, and find which cumulative update they belong to.
2. Download exactly that update from the Microsoft Update Catalog and check its SHA256 against the catalog.
3. Extract the missing files, check their signatures and that the list matches, then run DISM RestoreHealth with that folder as /Source and /LimitAccess.
4. Verify that zero files are missing, then retry Windows Update.
If the update then fails with 0x800F081F, original components of the base version are missing, usually language or optional-feature ones:
1. List the exact missing components from CBS.log ("Could not find").
2. Find them in Microsoft's official "Languages and Optional Features" ISO for the base build (26100.1 for 24H2, 25H2 and 26H2). Check the signatures and that every missing component is covered.
3. Between download and install, copy them, without overwriting anything, into the update's own Metadata folder under SoftwareDistribution\Download. RestoreHealth and LocalSourcePath did not help with this step.
4. After the restart, check the build number and run DISM ScanHealth. From 26H2 on, .mum/.cat files missing from servicing\Packages can be normal: Windows keeps them in servicing\MumX.
Only if all this fails, propose an in-place repair that keeps files and apps, after a verified external backup, and only if I agree.

## Cover everything
- Hardware: model, CPU, GPU, RAM (channels, speed), SSD and battery health, throttling, bottlenecks.
- BIOS/UEFI and firmware: versions, updates, Secure Boot, TPM, virtualization, performance modes.
- Drivers and updates: Windows, Store, winget, chipset, GPU, network, audio, manufacturer utility.
- Windows 11: every Settings page, services, scheduled tasks, Event Viewer, SFC, DISM, disk, TRIM, pagefile, indexing, visual effects.
- Startup and background: no app starts by default (Run keys, Startup folders, Store apps, logon tasks). Keep drivers, security and update services. Then processes, widgets, overlays, bloatware.
- Storage: temp files, caches, Windows.old, hibernation, installers, large files, duplicates, unused programs, npm/pnpm/pip caches, node_modules, build outputs, Docker, WSL disk, emulators, local AI models.
- Power and thermals: power modes, per-app GPU, refresh rate, charge limit, sleep and lid behavior.
- Development: Node, Python and other languages, package managers, PATH, environment variables, conflicts, Git, SSH, credentials, Docker, databases, WSL2, IDEs and extensions, terminal, AI coding tools, Cursor, MCP, long paths, Dev Drive.
- Network: Wi-Fi, Ethernet, DNS, stability, exposed ports, VPN, proxy.
- Security and privacy: Defender, firewall, full scan, accounts, permissions, vulnerable software, browser extensions (watch for look-alike letters in names), secrets in repos, telemetry.
- Comfort: audio, display, Bluetooth, touchpad, camera, notifications, taskbar, organization.

## Cleaning rules
- Look inside before deleting. Leftovers count as leftovers only if the program is no longer installed, no process uses the folder, and it holds no projects, saves, images or documents of mine.
- Duplicates: compare content by hash, not name or size. Keep one copy and send the rest to the Recycle Bin. Never remove duplicates inside projects.
- A folder named "backup" may hold files that exist nowhere else. Compare both ways before proposing to delete it.
- Before deleting a folder, check whether installed programs, shortcuts, PATH entries or Windows folder settings point into it.
- Before emptying the Recycle Bin or deleting a project, compare it with the remote server. Push unpublished work to a separate branch only if I agree, and save what Git ignores (.env files, local databases, media) in a folder I know about.
- Use fixed, checked paths, never a delete command built from a variable that could be empty.
- Remove browser extensions from the browser itself, otherwise sync brings them back. Reopen the browser and check.
- Large things I may still use (games, AI models, unused programs, personal media): list them with size and last use, and let me choose.

## Forbidden
- Touching personal files, projects, databases, Docker volumes or SSH keys. Exception: node_modules and build outputs, listed and approved by me.
- Displaying or transmitting the contents of .env files, keys or tokens.
- Disabling antivirus, firewall, updates or other protections.
- Modifying or flashing the BIOS yourself (give me the steps), unofficial firmware, overclocking, undervolting, registry cleaners, third-party drivers.
- Inventing problems or gains, or reporting success without verification.

## Continuity
Keep OPTIMIZATION_LOG.md in a permanent folder: current state, changes, how to undo them, next step. After a restart or in a new session, read it first. If a setting changed since the last check, find out who changed it before setting it again. BIOS and firmware updates can reset the manufacturer performance mode.
Before asking me to change a setting by hand, check that it is not locked by an organization that manages the laptop.

## Final report
Right before the report, check again: updates, effective power mode, startup apps, protection, free space. Say clearly what is not finished; "done" means verified today.
Include one table with every change, before and after, and how to undo it.
Specs, problems, changes, before/after, failures, manual steps for me (including physical cleaning), hardware limitations, worthwhile upgrades, and a monthly routine.
