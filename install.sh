#!/usr/bin/env bash
set -euo pipefail

# ============================================================================
# Antigravity Ultimate SDLC Framework — Workspace Installer
# ============================================================================
#
# Installs the full framework into your project directory at the workspace
# level. Antigravity IDE will discover workflows, skills, rules, and context
# automatically from .agent/ and .context/ in your project root.
#
# Usage:
#   ./install.sh /path/to/your/project
#
# What it installs:
#   .agent/          — workflows, skills, rules, agents (full framework)
#   .context/        — auto-injected context documents
#   .reference/      — on-demand reference documentation
#   config.yml       — framework configuration (edit after install)
#   ARCHITECTURE.md  — framework architecture overview
#   templates/       — project initialization templates
#   handoffs/        — handoff templates (referenced by workflows)
#   assets/          — design system fonts
#
# Runtime directories (council-state/, specs/, .cycles/) are
# created automatically when you run /init or /adopt — not by this script.
#
# For global-level install, use: ./install-global.sh
# ============================================================================

VERSION="3.1.0"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Colors (disabled if not a terminal)
if [ -t 1 ]; then
    RED='\033[0;31m'
    GREEN='\033[0;32m'
    YELLOW='\033[1;33m'
    BLUE='\033[0;34m'
    BOLD='\033[1m'
    NC='\033[0m'
else
    RED='' GREEN='' YELLOW='' BLUE='' BOLD='' NC=''
fi

print_success() { echo -e "${GREEN}[OK]${NC} $1"; }
print_warn()    { echo -e "${YELLOW}[WARN]${NC} $1"; }
print_error()   { echo -e "${RED}[ERROR]${NC} $1"; }
print_info()    { echo -e "${BLUE}[INFO]${NC} $1"; }

print_header() {
    echo ""
    echo -e "${BOLD}=================================================${NC}"
    echo -e "${BOLD}  Antigravity Ultimate SDLC Framework${NC}"
    echo -e "${BOLD}  Workspace Installer v${VERSION}${NC}"
    echo -e "${BOLD}=================================================${NC}"
    echo ""
}

usage() {
    echo "Usage: $0 [options] <target-project-directory>"
    echo ""
    echo "Installs the full framework at the workspace level into your project."
    echo ""
    echo "Options:"
    echo "  -f, --force     Overwrite existing framework files without prompting"
    echo "  -h, --help      Show this help message"
    echo ""
    echo "Examples:"
    echo "  $0 ~/my-project"
    echo "  $0 /home/user/apps/my-saas --force"
    echo ""
    exit 0
}

# Parse arguments
FORCE=false
TARGET=""

while [[ $# -gt 0 ]]; do
    case $1 in
        -f|--force) FORCE=true; shift ;;
        -h|--help)  usage ;;
        -*)         print_error "Unknown option: $1"; usage ;;
        *)          TARGET="$1"; shift ;;
    esac
done

if [ -z "$TARGET" ]; then
    print_header
    print_error "No target directory specified."
    echo ""
    usage
fi

# Resolve to absolute path
TARGET="$(cd "$TARGET" 2>/dev/null && pwd || echo "$TARGET")"

# ============================================================================
# Validation
# ============================================================================

print_header

if [ ! -d "$TARGET" ]; then
    print_error "Target directory does not exist: $TARGET"
    echo "  Create it first:  mkdir -p \"$TARGET\""
    exit 1
fi

if [ "$TARGET" = "$SCRIPT_DIR" ]; then
    print_error "Cannot install into the framework repository itself."
    echo "  Specify your project directory instead."
    exit 1
fi

# Check for existing framework files
if [ -d "$TARGET/.agent/workflows" ] && [ "$FORCE" = false ]; then
    echo -e "${YELLOW}Existing framework files detected in: $TARGET${NC}"
    echo ""
    echo "  This will overwrite:"
    echo "    .agent/          (workflows, skills, rules, agents)"
    echo "    .context/        (context documents)"
    echo "    .reference/      (reference documentation)"
    echo "    ARCHITECTURE.md"
    echo ""
    read -rp "  Continue and overwrite? [y/N] " confirm
    if [[ ! "$confirm" =~ ^[Yy]$ ]]; then
        echo "  Aborted."
        exit 0
    fi
    echo ""
fi

# ============================================================================
# Install framework files
# ============================================================================

print_info "Installing to: $TARGET"
echo ""
echo -e "${BOLD}Copying framework components...${NC}"

# .agent/ (skills, workflows, rules, agents)
rm -rf "$TARGET/.agent"
cp -r "$SCRIPT_DIR/.agent" "$TARGET/.agent"
# Remove .DS_Store files that may have been copied
find "$TARGET/.agent" -name '.DS_Store' -delete 2>/dev/null || true
WORKFLOW_COUNT=$(find "$TARGET/.agent/workflows" -name '*.md' | wc -l | tr -d ' ')
SKILL_COUNT=$(find "$TARGET/.agent/skills" -mindepth 1 -maxdepth 1 -type d | wc -l | tr -d ' ')
RULE_COUNT=$(find "$TARGET/.agent/rules" -name '*.md' | wc -l | tr -d ' ')
print_success ".agent/ — ${WORKFLOW_COUNT} workflows, ${SKILL_COUNT} skills, ${RULE_COUNT} rule files"

# .context/ (auto-injected)
rm -rf "$TARGET/.context"
cp -r "$SCRIPT_DIR/.context" "$TARGET/.context"
print_success ".context/ — auto-injected context documents"

# .reference/ (on-demand)
rm -rf "$TARGET/.reference"
cp -r "$SCRIPT_DIR/.reference" "$TARGET/.reference"
print_success ".reference/ — on-demand reference documentation"

# ARCHITECTURE.md
cp "$SCRIPT_DIR/ARCHITECTURE.md" "$TARGET/ARCHITECTURE.md"
print_success "ARCHITECTURE.md — framework architecture"

# config.yml — preserve user customizations unless --force
if [ -f "$TARGET/config.yml" ] && [ "$FORCE" = false ]; then
    print_warn "config.yml already exists — skipped (use --force to overwrite)"
else
    cp "$SCRIPT_DIR/config.yml" "$TARGET/config.yml"
    print_success "config.yml — framework configuration"
fi

# templates/
rm -rf "$TARGET/templates"
cp -r "$SCRIPT_DIR/templates" "$TARGET/templates"
print_success "templates/ — project initialization templates"

# handoffs/ (handoff templates referenced by workflows)
if [ -d "$SCRIPT_DIR/handoffs" ]; then
    rm -rf "$TARGET/handoffs"
    cp -r "$SCRIPT_DIR/handoffs" "$TARGET/handoffs"
    print_success "handoffs/ — handoff templates"
fi

# assets/ (fonts for anti-slop design system)
if [ -d "$SCRIPT_DIR/assets" ]; then
    rm -rf "$TARGET/assets"
    cp -r "$SCRIPT_DIR/assets" "$TARGET/assets"
    print_success "assets/ — design system fonts"
fi

# ============================================================================
# .gitignore
# ============================================================================

echo ""
echo -e "${BOLD}Configuring .gitignore...${NC}"

GITIGNORE_MARKER="Antigravity Ultimate SDLC Framework"
GITIGNORE_BLOCK="
# --- ${GITIGNORE_MARKER} (runtime state) ---
council-state/*/WORKING-MEMORY.md
.memory/
.agent/logs/
.agent/temp/
.agent/cache/
.agent/sessions/
.DS_Store
*.tmp
*.swp
Thumbs.db
# --- End Antigravity Framework ---"

if [ -f "$TARGET/.gitignore" ]; then
    if grep -q "$GITIGNORE_MARKER" "$TARGET/.gitignore" 2>/dev/null; then
        print_warn ".gitignore already has framework entries — skipped"
    else
        echo "$GITIGNORE_BLOCK" >> "$TARGET/.gitignore"
        print_success ".gitignore — appended framework entries"
    fi
else
    echo "$GITIGNORE_BLOCK" > "$TARGET/.gitignore"
    print_success ".gitignore — created with framework entries"
fi

# ============================================================================
# Summary
# ============================================================================

echo ""
echo -e "${BOLD}=================================================${NC}"
echo -e "${GREEN}${BOLD}  Workspace installation complete!${NC}"
echo -e "${BOLD}=================================================${NC}"
echo ""
echo "  Installed to: $TARGET"
echo ""
echo -e "${BOLD}Next steps:${NC}"
echo ""
echo "  1. Open your project in Antigravity IDE"
echo ""
echo "  2. Edit config.yml to set your project type:"
echo "     project_type: web-app | cli-tool | library | api-service | ml-pipeline | mobile-app"
echo ""
echo "  3. Initialize your project:"
echo "     /init          — for new projects"
echo "     /adopt         — for existing codebases"
echo ""
echo "  4. Start your first cycle:"
echo "     /planning-start"
echo ""
