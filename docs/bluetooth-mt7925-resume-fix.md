# Bluetooth MT7925 — Resume / Re-Pair Fix Runbook

Operational runbook for the suite of fixes applied to pcLinuxLaptop to make
Bluetooth mice (Logitech MX Master 4, Razer ProClick) survive `s2idle` resume
without forcing a manual re-pair every wake.

Authoritative status, history, and decisions live in Vikunja project 64
"Bluetooth Mouse Re-Pairing After Suspend (MT7925)". This file is a self-
contained recovery runbook so a fresh clone of `pcLinuxLaptop` carries
everything needed to reapply the fixes if the machine is rebuilt or the
upstream KDE patch (MR !84) is rejected.

## Background

| Item | Value |
|------|-------|
| Affected hardware | MediaTek MT7925 BT controller (`0e8d:0717`) |
| Kernel | Linux 6.17.x (Ubuntu 25.10) |
| Driver modules | `btusb`, `btmtk` |
| Symptom | After `s2idle` resume, paired BLE mice produce a fresh randomized BLE address and require a full re-pair (not just a reconnect) |
| Root cause | `btmtk` does not restore the LE long-term-key (LTK) tables across `s2idle` resume |

Two visible second-order effects fall out of the root cause:

1. `/var/lib/bluetooth/<adapter>/` accumulates one new bond directory per
   resume cycle for each affected mouse.
2. Across `bluetoothd` restarts, KDE Plasma's Bluetooth UI duplicates
   already-bonded device rows because `bluez-qt`'s `DevicesModel` does not
   defensively dedup `Manager::deviceAdded` re-emissions.

## Fixes applied to pcLinuxLaptop

### 1. systemd-sleep hook — restart `bluetooth.service` on resume

**Vikunja task:** #191 (closed, done).

The script `bluetooth-restart-on-resume` calls `systemctl try-restart
bluetooth.service` after every successful suspend / hibernate cycle. That
re-loads the BlueZ key tables cleanly and stops the mice from rotating to
fresh BLE addresses.

**Important:** on Ubuntu 25.10, `systemd-sleep` only scans
`/usr/lib/systemd/system-sleep/`, **not** `/etc/systemd/system-sleep/`. An
earlier draft installed the hook under `/etc/...` and silently never fired.

**Reference copy of the script** is committed at
`docs/system-sleep/bluetooth-restart-on-resume`.

#### Install

```bash
sudo install -m 0755 -o root -g root \
    docs/system-sleep/bluetooth-restart-on-resume \
    /usr/lib/systemd/system-sleep/bluetooth-restart-on-resume
```

No `daemon-reload` is needed; `systemd-sleep` re-scans the directory on
every suspend.

#### Verify

```bash
ls -l /usr/lib/systemd/system-sleep/bluetooth-restart-on-resume
journalctl -u bluetooth.service --since '1h ago' | grep -E 'Started|Stopped'
journalctl -k -b 0 | grep -ciE 'unexpected SMP command|No matching connection|PIN/Key Missing'
```

After each suspend / resume, expect one Stop+Start pair on
`bluetooth.service` and zero SMP / key-missing kernel errors.

#### Rollback

```bash
sudo rm /usr/lib/systemd/system-sleep/bluetooth-restart-on-resume
```

Reverts to the broken behaviour of forced manual re-pair on every wake.

### 2. BlueZ stale bond cleanup

**Vikunja task:** #188 (closed, done).

The MT7925 bug rotated each mouse through several BLE addresses before the
hook from fix #1 was deployed, leaving seven stale bond directories in
`/var/lib/bluetooth/F4:28:9D:05:22:04/`.

#### Bonds removed (one-time, already done)

- Logitech MX Master 4: `D3:C2:13:60:86:4D`, `:4E`, `:4F`, `:50`
- Razer ProClick: `CA:23:37:47:38:29`, `:2A`, `:2B`

The live bonds retained are MX Master `D3:C2:13:60:86:51` and ProClick
`CA:23:37:47:38:2C`.

#### Backup taken before cleanup

- Tarball: `~/backups/bluetooth/var-lib-bluetooth-20260514T090605Z.tar.gz`
- Source: `/var/lib/bluetooth/F4:28:9D:05:22:04/`
- Contents: every bond directory at the time of cleanup, owner `root:root`

#### How to repeat the cleanup on a future re-occurrence

```bash
# Snapshot first.
sudo tar -C / -czf "$HOME/backups/bluetooth/var-lib-bluetooth-$(date -u +%Y%m%dT%H%M%SZ).tar.gz" \
    var/lib/bluetooth/F4:28:9D:05:22:04

# Identify duplicates: one MAC family per device, keep the most recent.
sudo ls /var/lib/bluetooth/F4:28:9D:05:22:04/

# Remove a stale bond (this also wipes /var/lib/bluetooth/<adapter>/<mac>/).
bluetoothctl remove AA:BB:CC:DD:EE:FF
```

Verify with `bluetoothctl devices Paired` — it should list each physical
device exactly once.

#### Restore from the backup

```bash
sudo systemctl stop bluetooth
sudo tar -C / -xzf ~/backups/bluetooth/var-lib-bluetooth-20260514T090605Z.tar.gz
sudo systemctl start bluetooth
```

### 3. `bluez-qt` defensive dedup patch (upstream KDE)

**Vikunja task:** #238 (in review, awaiting upstream).

KDE Plasma's Bluetooth UI is backed by `bluez-qt`'s `DevicesModel`. Across
`bluetoothd` service restarts, Manager re-emits `deviceAdded` for already-
tracked DevicePtrs, which the model used to append unconditionally. The
result was phantom duplicate rows in the System Settings KCM and applet,
plus an `Q_ASSERT` failure on duplicate `deviceRemoved`.

**Patch:** ~15 line change in `src/devicesmodel.cpp` plus a new
`autotests/devicesmodeltest.{cpp,h}` regression test (212 + 26 lines) and a
one-line `autotests/CMakeLists.txt` registration.

**Status:** submitted upstream as
<https://invent.kde.org/frameworks/bluez-qt/-/merge_requests/84>.

The full unified diff is archived in Vikunja task #238 (comment 53) so the
patch can be re-applied even if the MR is closed without merge.

#### Sideload locally on Ubuntu 25.10 if upstream stalls

```bash
sudo apt source bluez-qt
cd kf6-bluez-qt-*
quilt new dedup-deviceadded.patch
quilt add src/devicesmodel.cpp
# apply the src/devicesmodel.cpp portion of the patch from
# Vikunja task #238 comment "Archival - full local artifacts ..."
quilt refresh
debuild -us -uc
sudo dpkg -i ../libkf6bluezqt-data_*.deb ../libkf6bluezqt6_*.deb
```

The `src/devicesmodel.cpp` change alone is sufficient to apply the dedup
behaviour at runtime; the autotests are not required for the fix to work.

## Quick verification: end-to-end smoke

After all three fixes are in place, run:

```bash
# 1. Confirm the systemd-sleep hook is installed and executable.
ls -l /usr/lib/systemd/system-sleep/bluetooth-restart-on-resume

# 2. Suspend and resume.
systemctl suspend
# (resume the laptop)

# 3. Confirm Bluetooth restarted exactly once and no SMP errors fired.
journalctl -u bluetooth.service --since '5 min ago' | grep -E 'Started|Stopped'
journalctl -k --since '5 min ago' | grep -iE 'unexpected SMP|No matching connection|PIN/Key Missing'

# 4. Confirm no new bond directories were created.
sudo ls -la /var/lib/bluetooth/F4:28:9D:05:22:04/
# (count should match pre-suspend list, no new MAC entries)

# 5. Confirm KDE Bluetooth System Settings shows each device exactly once.
qdbus org.kde.kded6 /kded reloadModule bluedevil
systemsettings kcm_bluetooth
```

Across 5+ resume cycles including an overnight, the hook + cleanup combo
holds: zero new bonds created, zero SMP errors, no duplicates re-appearing
in KDE.

## Cross-references

| Topic | Where |
|-------|-------|
| Investigation, history, decisions | Vikunja project 64, parent task #187 |
| Workaround #1 deploy artifact | Vikunja task #191 (comment archives full script) |
| Bond cleanup record | Vikunja task #188 (comment archives MAC list and backup path) |
| Upstream KDE patch | Vikunja task #238, MR <https://invent.kde.org/frameworks/bluez-qt/-/merge_requests/84> |
| Reference copy of hook script | `docs/system-sleep/bluetooth-restart-on-resume` |
