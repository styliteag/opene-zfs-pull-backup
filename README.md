# ZFS Snapshot Pull-Replikation von Open-E JovianDSS

Scripts zur Replikation von ZFS Snapshots von **Open-E JovianDSS** auf ein beliebiges Linux-System mit ZFS (z. B. TrueNAS SCALE, Debian, Ubuntu) per [zfs-autobackup](https://github.com/psy0rz/zfs_autobackup) im Pull-Modus.

> [!IMPORTANT]
> Der bisherige SSH-Command-Wrapper ist ein Legacy-Beispiel und keine verlässliche Zugriffsbeschränkung. Nicht für neue Installationen verwenden und den Backup-Schlüssel nicht als Nur-Lese-Zugang behandeln. Die nachfolgenden Schritte setzen einen separat geprüften SSH-Zugang voraus.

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
| `rootconsole/zfs-zpool-security-wrapper.sh` | Legacy-Beispiel, nicht zur Installation empfohlen | – |
| `backup-system/pull-opene.sh` | Pull-Script mit zfs-autobackup (Template) | `/root/pull-opene.sh` auf dem Backup-System |
| `backup-system/ssh-config.example` | SSH-Konfiguration für Open-E Hosts | `~/.ssh/config` auf dem Backup-System |

## Voraussetzungen

- **Open-E JovianDSS** mit installierter Rootconsole (ab UP33 standardmäßig enthalten)
- **Backup-System**: Linux mit ZFS und installiertem [zfs-autobackup](https://github.com/psy0rz/zfs_autobackup)
- Separat geprüfter, auf den vorgesehenen Backup-Host begrenzter SSH-Zugang über das Managementnetz

## Schnellstart

1. **Rootconsole**: Die ZFS- und ZPool-Kompatibilitätsskripte (`zfs-wrapper.sh` und `zpool-wrapper.sh`) für die geprüfte Umgebung installieren. Sie ersetzen keine Zugriffskontrolle.
2. **Backup-System**: Einen eigenen Schlüssel nur für den bereits geprüften Backup-Zugang verwenden. Den Legacy-Wrapper nicht installieren.
3. **Open-E**: Datasets mit `zfs set autobackup:backup-NAME=true pool/dataset` markieren
4. **Backup-System**: Pull-Script anpassen und per Cron automatisieren

### Bestehende Installationen

Wenn der Legacy-Wrapper bereits eingesetzt wird, den SSH-Zugang auf den vorgesehenen Backup-Host begrenzen. Vor der Umstellung einen Restore aus einer unabhängigen Kopie prüfen, den neuen Zugang separat testen und anschließend den alten Schlüssel entfernen. Wenn dies der einzige funktionierende Backup-Pfad ist, vor dem Abschalten einen Ersatz sicherstellen.

Der Blog-Artikel beschreibt den ursprünglichen Aufbau. Die dortige Installation des Legacy-Wrappers nicht übernehmen.

## Blog-Artikel

**[ZFS Snapshots von Open-E JovianDSS per Pull replizieren](https://blog.stylite.de/blog/zfs-snapshot-pull-open-e/)**

## Lizenz

MIT License – siehe [LICENSE](LICENSE)
