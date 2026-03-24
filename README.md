# backup-automation-script

A Bash backup wrapper that creates timestamped tar.gz archives from configured include paths and optionally announces configured remote or S3 targets.

## Key features

- Reads settings from an env file
- Creates timestamped archive names
- Supports dry runs
- Can surface configured remote sync or S3 destination values

## Project structure

- `backup.sh` — Main backup script
- `README.md` — Project documentation

## Requirements

- Bash
- tar
- Sufficient disk space in the backup directory

## Setup

```bash
git clone https://github.com/biprajit007/backup-automation-script.git
cd backup-automation-script
chmod +x backup.sh
```

## Usage

### backup.env

```ini
BACKUP_DIR=./backups
INCLUDE_PATHS="./data ./configs"
REMOTE_TARGET=
S3_ENDPOINT=
DRY_RUN=true
```

### Run a backup

```bash
./backup.sh backup.env
```

## Notes

- The current implementation creates local archives only.
- REMOTE_TARGET and S3_ENDPOINT are informational at the moment; no sync/upload is executed.

## Safety notes

- Test with DRY_RUN=true first, especially when backing up large trees or mounted volumes.

## Limitations / next improvements

- No exclude patterns, rotation policy, encryption, or upload implementation
- INCLUDE_PATHS is expanded by the shell, so quote carefully in your env file
