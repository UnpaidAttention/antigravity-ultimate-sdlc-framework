#!/usr/bin/env bash
set -euo pipefail

# ============================================================================
# Antigravity Ultimate SDLC Framework — Global Installer
# ============================================================================
#
# Installs the framework at the global level (~/.gemini/).
#
# IMPORTANT: Global installation is a LIMITED setup. Antigravity IDE's global
# configuration only supports:
#   - A single GEMINI.md rule file (condensed version of all rules)
#   - Global workflows
#   - Global skills
#
# It does NOT support global-level .context/, .reference/, agents, templates,
# or other framework components. For the full framework experience, use the
# workspace-level installer instead: ./install.sh /path/to/your/project
#
# Usage:
#   ./install-global.sh
#
# What it installs:
#   ~/.gemini/GEMINI.md                          — condensed rules (single file)
#   ~/.gemini/antigravity/global_workflows/      — all framework workflows
#   ~/.gemini/antigravity/skills/                — all framework skills
#
# ============================================================================

VERSION="3.1.0"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
GEMINI_DIR="$HOME/.gemini"
AG_DIR="$GEMINI_DIR/antigravity"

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
    echo -e "${BOLD}  Global Installer v${VERSION}${NC}"
    echo -e "${BOLD}=================================================${NC}"
    echo ""
    echo -e "${YELLOW}  NOTE: Global install is a limited setup.${NC}"
    echo -e "${YELLOW}  For the full framework, use: ./install.sh <project-dir>${NC}"
    echo ""
}

usage() {
    echo "Usage: $0 [options]"
    echo ""
    echo "Installs the framework at the global level (~/.gemini/)."
    echo "This is a LIMITED setup — only rules, workflows, and skills are available."
    echo ""
    echo "Options:"
    echo "  -f, --force     Overwrite existing files without prompting"
    echo "  -h, --help      Show this help message"
    echo ""
    echo "For full framework installation, use the workspace installer:"
    echo "  ./install.sh /path/to/your/project"
    echo ""
    exit 0
}

# Parse arguments
FORCE=false

while [[ $# -gt 0 ]]; do
    case $1 in
        -f|--force) FORCE=true; shift ;;
        -h|--help)  usage ;;
        -*)         print_error "Unknown option: $1"; usage ;;
        *)          print_error "Unexpected argument: $1"; usage ;;
    esac
done

# ============================================================================
# Validation
# ============================================================================

print_header

# Check GEMINI.md source exists
if [ ! -f "$SCRIPT_DIR/GEMINI.md" ]; then
    print_error "GEMINI.md not found in framework directory: $SCRIPT_DIR"
    exit 1
fi

# Check for existing global install
if [ -d "$AG_DIR" ] && [ "$FORCE" = false ]; then
    echo -e "${YELLOW}Existing global framework files detected at: $AG_DIR${NC}"
    echo ""
    echo "  This will overwrite:"
    echo "    ~/.gemini/GEMINI.md"
    echo "    ~/.gemini/antigravity/global_workflows/"
    echo "    ~/.gemini/antigravity/skills/"
    echo ""
    read -rp "  Continue and overwrite? [y/N] " confirm
    if [[ ! "$confirm" =~ ^[Yy]$ ]]; then
        echo "  Aborted."
        exit 0
    fi
    echo ""
fi

# ============================================================================
# Install
# ============================================================================

print_info "Installing to: $GEMINI_DIR"
echo ""
echo -e "${BOLD}Copying global components...${NC}"

# Create directories
mkdir -p "$GEMINI_DIR"
mkdir -p "$AG_DIR/global_workflows"
mkdir -p "$AG_DIR/skills"

# GEMINI.md — condensed rules (single file)
cp "$SCRIPT_DIR/GEMINI.md" "$GEMINI_DIR/GEMINI.md"
print_success "~/.gemini/GEMINI.md — condensed rules"

# Workflows
rm -rf "$AG_DIR/global_workflows"
mkdir -p "$AG_DIR/global_workflows"
cp "$SCRIPT_DIR/.agent/workflows/"*.md "$AG_DIR/global_workflows/"
WORKFLOW_COUNT=$(find "$AG_DIR/global_workflows" -name '*.md' | wc -l | tr -d ' ')
print_success "~/.gemini/antigravity/global_workflows/ — ${WORKFLOW_COUNT} workflows"

# Skills (preserve directory structure: skill-name/SKILL.md)
rm -rf "$AG_DIR/skills"
cp -r "$SCRIPT_DIR/.agent/skills" "$AG_DIR/skills"
# Remove .DS_Store files
find "$AG_DIR/skills" -name '.DS_Store' -delete 2>/dev/null || true
SKILL_COUNT=$(find "$AG_DIR/skills" -mindepth 1 -maxdepth 1 -type d | wc -l | tr -d ' ')
print_success "~/.gemini/antigravity/skills/ — ${SKILL_COUNT} skills"

# ============================================================================
# Summary
# ============================================================================

echo ""
echo -e "${BOLD}=================================================${NC}"
echo -e "${GREEN}${BOLD}  Global installation complete!${NC}"
echo -e "${BOLD}=================================================${NC}"
echo ""
echo "  Installed to: $GEMINI_DIR"
echo ""
echo "  Components installed:"
echo "    ~/.gemini/GEMINI.md                        (condensed rules)"
echo "    ~/.gemini/antigravity/global_workflows/    (${WORKFLOW_COUNT} workflows)"
echo "    ~/.gemini/antigravity/skills/              (${SKILL_COUNT} skills)"
echo ""
echo -e "${YELLOW}  Limitations of global install:${NC}"
echo "    - No .context/ (auto-injected context not available)"
echo "    - No .reference/ (on-demand reference docs not available)"
echo "    - No agents, templates, or assets"
echo "    - No config.yml (framework configuration per project)"
echo "    - Runtime state directories must be created per project"
echo ""
echo "  For the full framework experience, use the workspace installer:"
echo "    ./install.sh /path/to/your/project"
echo ""
