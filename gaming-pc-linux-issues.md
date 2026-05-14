# gaming-pc-linux Cleanup Issues

Issues discovered while debugging slow SSH connections from pcLinuxLaptop (192.168.8.201) to gaming-pc-linux (192.168.8.3).

## 1. NSSwitch still references SSSD (inactive)

`/etc/nsswitch.conf` has `sss` in several entries even though SSSD is inactive (`systemctl is-active sssd` → `inactive`). This can cause minor lookup delays whenever NSS queries fall through to the SSSD module and it times out.

**Affected lines:**
```
passwd:         files systemd sss
group:          files systemd sss
shadow:         files systemd sss
services:       db files sss
netgroup:       nis sss
automount:  sss
```

**Fix — remove `sss` from each line:**
```bash
sudo sed -i \
  -e '/^passwd:/s/ sss//' \
  -e '/^group:/s/ sss//' \
  -e '/^shadow:/s/ sss//' \
  -e '/^services:/s/ sss//' \
  -e '/^netgroup:/s/ sss//' \
  -e '/^automount:/s/sss/files/' \
  /etc/nsswitch.conf
```

## 2. SSSD packages still installed

Since SSSD is not in use, you may want to remove the packages entirely to prevent `pam-auth-update` from re-adding `pam_sss` in the future:

```bash
sudo apt remove --purge sssd sssd-common libpam-sss libnss-sss
sudo apt autoremove
```

## 3. Broken CIFS automount commented out (not removed)

The `/etc/fstab` entry for `//osmc/seagate` mounting at `/mnt/seagate` was commented out because the target IP (`100.108.112.74`) is unreachable. This was causing a 20-second SSH delay on every connection (the automount was triggered by a `stat` call during session setup).

The line is currently commented out:
```
#//osmc/seagate /mnt/seagate cifs noauto,x-systemd.automount,_netdev,credentials=/etc/samba-credentials,vers=2.1,...
```

**When ready**, either:
- Delete the line if the share is permanently gone
- Update the IP/hostname if the share moved
- Add `x-systemd.automount-idle-timeout=5` to reduce the timeout impact if the share is intermittently available

## 4. Two failed systemd units

`systemctl --user status` reported `State: degraded` with 2 failed units. Worth investigating:

```bash
systemctl --failed
systemctl --user --failed
```
