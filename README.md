# Backup Automation Script

Creates compressed backups of configured paths and supports remote/S3 sync stubs.

## Features
- Cron-friendly command line usage
- Timestamped archives
- Remote target and S3-compatible config placeholders
- Dry-run by default

## Usage
```bash
cp backup.env.example backup.env
./backup.sh ./backup.env
```

## Disclaimer
Backups can consume disk space and may include sensitive data. Review include paths and storage targets.
