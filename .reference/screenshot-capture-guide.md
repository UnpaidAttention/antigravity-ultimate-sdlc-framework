# Screenshot Capture Guide

## Purpose

Screenshots are required evidence for defect documentation and correction verification. This guide provides platform-agnostic instructions for capturing and organizing screenshot evidence.

## When Screenshots Are Required

| Situation | Required Screenshots |
|-----------|---------------------|
| Defect logging | BEFORE: Issue visible in UI |
| Correction verification | BEFORE and AFTER |
| 8-layer verification L1 | UI element state |
| 8-layer verification L8 | Before/after restart |
| Accessibility issues | Affected UI component |
| Usability problems | Navigation flow |

## Agent-Native Capture Methods

These methods are the PRIMARY capture methods when an AI agent is performing the work. Use these before falling back to manual human capture methods below.

### Antigravity Browser Extension (Preferred)

The Antigravity Chrome browser extension provides direct screenshot and video capture capabilities.

| Action | Tool | Notes |
|--------|------|-------|
| Capture screenshot | `browser.capture_screenshot_and_save` | Saves WebP to specified path |
| Resize viewport | `browser_resize_window` | Set width/height for responsive testing |
| Navigate to URL | `browser_navigate` | Load target page before capture |
| Record session | Automatic | All browser interactions recorded as WebP video |

**Capture workflow:**
1. Start dev server via terminal
2. Navigate to target URL via `browser_navigate`
3. For responsive testing: resize viewport to target breakpoint via `browser_resize_window`
4. Capture screenshot via `browser.capture_screenshot_and_save`
5. Session video is recorded automatically — use as walkthrough evidence

**Responsive breakpoint captures:**
```
Mobile:  browser_resize_window(375, 812)   → capture
Tablet:  browser_resize_window(768, 1024)  → capture
Desktop: browser_resize_window(1920, 1080) → capture
```

### Playwright MCP (Secondary)

When the browser extension is unavailable, use Playwright MCP for programmatic capture.

| Action | Tool | Notes |
|--------|------|-------|
| Capture screenshot | `browser_take_screenshot` | Returns screenshot data |
| Navigate | `browser_navigate` | Load target page |
| Interact with elements | `browser_click`, `browser_type` | For capturing interactive states |

### Video Recording

Antigravity's browser extension automatically records all agent browser interactions as WebP video. Use session recordings as evidence for:
- Navigation flow verification (audit-t3)
- Before/after correction walkthroughs (council-validation)
- E2E test execution evidence (validate-e2e-test)
- UX walkthrough documentation (validate-e4)

No additional setup is needed — recording starts when the browser extension is active.

### Fallback: Request User Capture

If neither browser extension nor Playwright MCP is available:
1. Request the user capture the screenshot with specific instructions
2. Wait for user response (continue other work if possible)
3. If user doesn't respond after 2 prompts: ask whether to proceed with "UNVERIFIED" status
4. See `.reference/mcp-tool-guide.md` for full fallback protocols

---

## Human Capture Methods

Use these when operating outside Antigravity IDE or when agent-native methods are unavailable.

### macOS

| Method | Shortcut | Notes |
|--------|----------|-------|
| Full screen | `Cmd + Shift + 3` | Saves to Desktop |
| Selection | `Cmd + Shift + 4` | Drag to select area |
| Window | `Cmd + Shift + 4`, then `Space` | Click target window |
| Touch Bar | `Cmd + Shift + 6` | If applicable |

**Change save location**:
```bash
defaults write com.apple.screencapture location ~/project/council-state/audit/screenshots
killall SystemUIServer
```

### Windows

| Method | Shortcut | Notes |
|--------|----------|-------|
| Full screen | `PrtScn` | Copies to clipboard |
| Active window | `Alt + PrtScn` | Copies to clipboard |
| Selection | `Win + Shift + S` | Snip & Sketch |
| Full screen (save) | `Win + PrtScn` | Saves to Pictures/Screenshots |

**Paste from clipboard**: Open Paint or image editor, `Ctrl + V`, save to project location.

### Linux

| Method | Tool | Notes |
|--------|------|-------|
| Full screen | `gnome-screenshot` | Or `scrot` |
| Selection | `gnome-screenshot -a` | Or `scrot -s` |
| Window | `gnome-screenshot -w` | Or `scrot -u` |
| Delayed | `gnome-screenshot -d 5` | 5 second delay |

**Install scrot if needed**:
```bash
sudo apt install scrot  # Debian/Ubuntu
sudo dnf install scrot  # Fedora
```

### Command Line Tools

```bash
# macOS - capture to specific file
screencapture -i ~/project/screenshots/DEF-001-before.png

# Linux with scrot
scrot ~/project/screenshots/DEF-001-before.png

# Linux with ImageMagick
import ~/project/screenshots/DEF-001-before.png
```

## Naming Convention

```
{DEFECT-ID}-{state}-{timestamp}.png
```

**Examples**:
- `DEF-001-before-20260122-143052.png`
- `DEF-001-after-20260122-144523.png`
- `DEF-015-ui-state-20260122-152000.png`

**State identifiers**:
| State | Use |
|-------|-----|
| `before` | Issue visible (pre-fix) |
| `after` | Issue resolved (post-fix) |
| `l1-ui` | 8-layer verification Layer 1 |
| `l8-restart` | 8-layer verification Layer 8 |
| `nav-flow` | Navigation documentation |

## Storage Locations

### Project Structure

```
project-root/
├── council-state/
│   ├── audit/
│   │   └── screenshots/        # Audit Council screenshots
│   │       ├── defects/        # DEF-XXX evidence
│   │       └── navigation/     # GUI flow documentation
│   └── validation/
│       └── screenshots/        # Validation Council screenshots
│           ├── corrections/    # Before/after pairs
│           └── verification/   # 8-layer evidence
```

### Creating Directories

```bash
mkdir -p council-state/audit/screenshots/{defects,navigation}
mkdir -p council-state/validation/screenshots/{corrections,verification}
```

## Screenshot Checklist

### For Defect Logging

- [ ] Capture shows the defect clearly visible
- [ ] UI context is visible (which screen/component)
- [ ] Browser/app chrome visible if relevant
- [ ] Named following convention: `DEF-XXX-before-YYYYMMDD-HHMMSS.png`
- [ ] Saved to `council-state/audit/screenshots/defects/`
- [ ] Referenced in `defect-log.md`

### For Correction Verification

- [ ] BEFORE screenshot captured (defect visible)
- [ ] AFTER screenshot captured (defect resolved)
- [ ] Both named consistently: `DEF-XXX-before/after-...`
- [ ] Saved to `council-state/validation/screenshots/corrections/`
- [ ] Both referenced in correction log

### For 8-Layer Verification

- [ ] L1 screenshot shows UI element state
- [ ] L8 screenshots show before/after restart
- [ ] Named: `DEF-XXX-l1-ui-...` or `DEF-XXX-l8-restart-...`
- [ ] Saved to `council-state/validation/screenshots/verification/`

## Referencing in Documentation

### In defect-log.md

```markdown
## DEF-001: Button not responding

**Screenshot**: `council-state/audit/screenshots/defects/DEF-001-before-20260122-143052.png`

![DEF-001 Before](council-state/audit/screenshots/defects/DEF-001-before-20260122-143052.png)
```

### In correction log

```markdown
## Correction: DEF-001

**Before**: ![Before](council-state/validation/screenshots/corrections/DEF-001-before-20260122-143052.png)

**After**: ![After](council-state/validation/screenshots/corrections/DEF-001-after-20260122-144523.png)

**Verification**: Issue resolved, button now responds to click.
```

## Tips

1. **Consistency**: Use same browser/window size for before/after pairs
2. **Context**: Include enough surrounding UI to show location
3. **Clarity**: Zoom in on affected area if issue is small
4. **Timing**: Capture before making ANY changes for "before" shots
5. **Annotations**: Use OS annotation tools to highlight issue area if needed

## Quick Reference

| Council | Screenshot Location | Purpose |
|---------|---------------------|---------|
| Audit | `council-state/audit/screenshots/defects/` | Defect evidence |
| Audit | `council-state/audit/screenshots/navigation/` | GUI flow docs |
| Validation | `council-state/validation/screenshots/corrections/` | Before/after pairs |
| Validation | `council-state/validation/screenshots/verification/` | 8-layer evidence |
