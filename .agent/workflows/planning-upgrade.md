---
description: Upgrade framework to a new version
skills_required:
  - upgrade-procedures
  - backup-management
  - configuration-management
  - migration-strategies
  - rarv-cycle
---

# Framework Upgrade

// turbo-all

---

## Lens / Skills / Model
**Lens**: `[Architecture]` | **Model**: Claude Sonnet 4
> Apply RARV cycle, session protocol per council-planning.md

## Trigger
- `/planning-upgrade` - Start upgrade process
- `/planning-upgrade --dry-run` - Preview upgrade without changes

## Purpose

Safely upgrade the framework while:
- Preserving project-specific configuration
- Backing up customizations
- Migrating settings to new version

## Upgrade Process

### Step 1: Pre-Upgrade Check

Run upgrade script in dry-run mode:

```bash
./upgrade.sh --dry-run
```

### Step 2: Backup Current State

```bash
./upgrade.sh --source /path/to/new/version
```

### Step 4: Post-Upgrade Tasks

1. **Validate configuration**:
   ```
   /planning-config validate
   ```

2. **Merge project customizations** from backup

3. **Verify workflows work**:
   ```
   /planning-status
   ```

## Upgrade Script Options

```
./upgrade.sh [OPTIONS]

Options:
  --dry-run         Preview changes without applying
  --backup-dir      Directory for backups (default: ./backups)
  --source          Source directory for new framework version
  --help            Show help message
```

## Rollback

If upgrade causes issues, restore from backup:

```bash
ls ./backups/
cp -r ./backups/planning-council-TIMESTAMP/.agent .
cp -r ./backups/planning-council-TIMESTAMP/.context .
cp ./backups/planning-council-TIMESTAMP/CLAUDE.md .
cp ./backups/planning-council-TIMESTAMP/config.yml .
```
