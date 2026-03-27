---
description: Upgrade framework to a new version
skills_required:
  - git-operations
  - configuration-management
  - verification-testing
  - documentation-standards
  - rarv-cycle
---

# Framework Upgrade

// turbo-all

---

## Lens / Skills / Model
**Lens**: `[Quality]` | **Model**: Claude Sonnet 4
> Apply RARV cycle, session protocols per `.agent/rules/council-development.md`

## Trigger
- `/dev-upgrade` - Start upgrade process
- `/dev-upgrade --dry-run` - Preview upgrade without changes
- `/dev-upgrade --check` - Check for available updates

## Purpose

Safely upgrade the framework while:
- Preserving project-specific configuration
- Backing up customizations
- Migrating settings to new version
- Regenerating Antigravity skills

## Upgrade Process

### Step 1: Pre-Upgrade Check

Run upgrade script in dry-run mode:

```bash
./upgrade.sh --dry-run
```

### Step 2: Review Changes

```bash
./upgrade.sh --source /path/to/new/version
```

Or with custom backup location:

```bash
./upgrade.sh --source /path/to/new/version --backup-dir /custom/backup/path
```

### Step 5: Post-Upgrade Tasks

After upgrade completes:

1. **Regenerate Antigravity skills**:
   ```
   /dev-export-skills
   ```

2. **Validate configuration**:
   ```
   /dev-config validate
   ```

3. **Merge project customizations**:
   - Compare backup config with new config
   - Apply project-specific settings

4. **Verify workflows work**:
   ```
   /dev-status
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

### Version Compatibility

```bash
   # Find your backup
   ls ./backups/

   # Restore (replace timestamp)
   cp -r ./backups/dev-council-TIMESTAMP/.agent .
   cp -r ./backups/dev-council-TIMESTAMP/.standards .
   cp ./backups/dev-council-TIMESTAMP/CLAUDE.md .
   cp ./backups/dev-council-TIMESTAMP/config.yml .
   ```

2. **Regenerate skills**:
   ```
   /dev-export-skills
   ```

## Customization Preservation

### Preserved Automatically
- Project `config.yml` (if in project root, not framework)
- Project state files (`project-context.md`, `progress.md`)

### Manual Preservation Needed
- Custom standards added to `.standards/`
- Custom workflows added to `.agent/workflows/`
- Custom directives added to `directives/`

**Recommendation**: Keep customizations in project-specific files, not framework files.

## Output

### Dry Run Output
Use **Display Template** from `council-development.md` to show: Upgrade Preview

### Actual Upgrade Output
Use **Display Template** from `council-development.md` to show: Upgrade Complete
