# Cursor Update Instructions

## Quick Update (one-time)

```bash
sudo apt update && sudo apt install cursor
```

This will upgrade from 2.6.12 to 3.1.15 (the latest available in the repo).

## Enable Automatic Updates via unattended-upgrades

The Cursor apt repo is configured but not included in unattended-upgrades.
The Cursor repo has empty Origin/Archive metadata, so you need to use
`Origins-Pattern` with the site matcher instead of `Allowed-Origins`.

Add this to `/etc/apt/apt.conf.d/50unattended-upgrades`:

```bash
sudo tee -a /etc/apt/apt.conf.d/50unattended-upgrades > /dev/null << 'CONF'

Unattended-Upgrade::Origins-Pattern {
	"site=downloads.cursor.com";
};
CONF
```

Verify it works:

```bash
sudo unattended-upgrades --dry-run -v 2>&1 | grep -i cursor
```

You should see Cursor listed as an allowed package rather than "Marking not allowed".
