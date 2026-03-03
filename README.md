# ZFS Snapshot Pull-Replikation von Open-E JovianDSS

Scripts zur Replikation von ZFS Snapshots von **Open-E JovianDSS** auf ein beliebiges Linux-System mit ZFS (z. B. TrueNAS SCALE, Debian, Ubuntu) per [zfs-autobackup](https://github.com/psy0rz/zfs_autobackup) im Pull-Modus.

## Architektur

```
┌─────────────────────┐         SSH (Port 9922)          ┌──────────────────────┐
│   Backup-System     │ ◄─────────────────────────────── │  Open-E JovianDSS    │
│   (Linux mit ZFS)   │        zfs send/receive          │  (open-e cluster)    │
│                     │                                  │                      │
│  zfs-autobackup     │    ┌──────────────────────┐      │  Rootconsole (LXC)   │
│  (Pull-Modus)       │───►│  Rootconsole (SSH)   │─────►│  /usr/local/sbin/zfs │
│                     │    │  Port 9922           │      │  → xcadmin@host      │
│  pool/BACKUP        │    └──────────────────────┘      │  → sudo zfs ...      │
└─────────────────────┘                                  └──────────────────────┘
```

## Enthaltene Scripts

| Script | Beschreibung | Installationsort |
|--------|-------------|-----------------|
| `rootconsole/zfs-wrapper.sh` | ZFS-Wrapper für die Open-E Rootconsole | `/usr/local/sbin/zfs` auf der Rootconsole |
| `rootconsole/zpool-wrapper.sh` | ZPool-Wrapper für die Open-E Rootconsole | `/usr/local/sbin/zpool` auf der Rootconsole |
| `rootconsole/zfs-zpool-security-wrapper.sh` | SSH `authorized_keys` Command-Wrapper – erlaubt nur lesende ZFS/ZPool-Befehle | `/root/.ssh/zfs-zpool-wrapper.sh` auf der Rootconsole |
| `backup-system/pull-opene.sh` | Pull-Script mit zfs-autobackup (Template) | `/root/pull-opene.sh` auf dem Backup-System |
| `backup-system/ssh-config.example` | SSH-Konfiguration für Open-E Hosts | `~/.ssh/config` auf dem Backup-System |

## Voraussetzungen

- **Open-E JovianDSS** mit installierter Rootconsole (ab UP33 standardmäßig enthalten)
- **Backup-System**: Linux mit ZFS und installiertem [zfs-autobackup](https://github.com/psy0rz/zfs_autobackup)
- SSH-Verbindung zwischen beiden Systemen

## Schnellstart

1. **Rootconsole**: SSH-Server installieren und Wrapper-Scripts deployen
2. **Backup-System**: SSH-Key erstellen, auf Rootconsole hinterlegen
3. **Open-E**: Datasets mit `zfs set autobackup:backup-NAME=true pool/dataset` markieren
4. **Backup-System**: Pull-Script anpassen und per Cron automatisieren

Die vollständige Schritt-für-Schritt-Anleitung findest du im Blog-Artikel.

## Blog-Artikel

**[ZFS Snapshots von Open-E JovianDSS per Pull replizieren](https://blog.stylite.de/blog/zfs-snapshot-pull-open-e/)**

## Lizenz

MIT License – siehe [LICENSE](LICENSE)
