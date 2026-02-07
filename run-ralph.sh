#!/bin/bash
# EPIC-JELLY Ralph Loop - Open Ralph Wiggum Wrapper
# Uses open-ralph-wiggum with OpenCode + GLM 4.7 (Z AI)
#
# ⚠️  CRITICAL: This is a PORT, NOT a rewrite
#   Original code reference: temp-particulate-medusae/
#   Required: 95%+ visual parity with original WebGL version
#   Key files: Medusae.js (1091 lines), Dust.js, Looper.js, shaders/*.glsl
#
# ⚠️  CRITICAL: Agent MUST use webgpu-threejs-tsl skill for all TSL work
#   Location: $HOME/.config/opencode/skills/webgpu-threejs-tsl
#
# Prerequisites:
#   - open-ralph-wiggum installed: npm install -g @th0rgal/ralph-wiggum
#   - opencode CLI installed: npm install -g opencode
#   - webgpu-threejs-tsl skill installed: opencode skills add webgpu-threejs-tsl
#   - Bun installed: https://bun.sh (optional)
#   - Original codebase: temp-particulate-medusae/ must exist
#
# Usage:
#   ./run-ralph.sh                    # Run with default 50 iterations
#   ./run-ralph.sh 30                 # Run with 30 iterations
#   ./run-ralph.sh --status           # Check status from another terminal
#   ./run-ralph.sh --add-context "hint" # Add context hint

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color

# API Keys for Z AI
export ZAI_API_KEY="95c18ffa50c44431bc889c9fb9dc8b7e.el169nLKqJxwSGmD"
export OPENAI_API_KEY="$ZAI_API_KEY"

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROMPT_FILE="$SCRIPT_DIR/PROMPT.md"
PRD_FILE="$SCRIPT_DIR/prd.json"
PROGRESS_FILE="$SCRIPT_DIR/progress.txt"

# Default iterations
MAX_ITERATIONS="${1:-50}"

# Check if running status command
if [[ "$1" == "--status" ]]; then
    echo -e "${CYAN}Checking Ralph status...${NC}"
    ralph --status
    exit 0
fi

# Check if adding context
if [[ "$1" == "--add-context" ]]; then
    if [[ -z "$2" ]]; then
        echo -e "${RED}Error: No context provided${NC}"
        echo "Usage: ./run-ralph.sh --add-context 'Your hint here'"
        exit 1
    fi
    echo -e "${CYAN}Adding context: $2${NC}"
    ralph --add-context "$2"
    exit 0
fi

# Check if clearing context
if [[ "$1" == "--clear-context" ]]; then
    echo -e "${CYAN}Clearing pending context...${NC}"
    ralph --clear-context
    exit 0
fi

# Check if listing tasks
if [[ "$1" == "--list-tasks" ]]; then
    echo -e "${CYAN}Listing tasks...${NC}"
    ralph --list-tasks
    exit 0
fi

echo -e "${GREEN}╔════════════════════════════════════════════════════════════════╗${NC}"
echo -e "${GREEN}║${NC}     ${YELLOW}RALPH WIGGUM - EPIC-JELLY WEBGPU PORT${NC}                   ${GREEN}║${NC}"
echo -e "${GREEN}║${NC}     ${CYAN}Open Ralph Wiggum + OpenCode + GLM 4.7 (Z AI)${NC}          ${GREEN}║${NC}"
echo -e "${GREEN}╚════════════════════════════════════════════════════════════════╝${NC}"
echo ""

# Check prerequisites
echo -e "${BLUE}Checking prerequisites...${NC}"

# Check for original codebase reference
ORIGINAL_CODEBASE="C:\Users\mehul\OneDrive\Desktop\Studio\PROJECTS\shadowczarengine\temp-particulate-medusae"
if [ ! -d "$ORIGINAL_CODEBASE" ]; then
    echo -e "${RED}❌ CRITICAL: Original codebase not found at:${NC}"
    echo "   $ORIGINAL_CODEBASE"
    echo ""
    echo -e "${YELLOW}⚠️  This is a PORT requiring 95%+ visual parity.${NC}"
    echo "   The agent MUST reference the original implementation."
    echo "   Without it, the port cannot maintain visual fidelity."
    echo ""
    echo "Expected structure:"
    echo "   temp-particulate-medusae/"
    echo "   ├── static/js/items/Medusae.js (1091 lines)"
    echo "   ├── static/js/items/Dust.js"
    echo "   ├── static/js/utils/Looper.js"
    echo "   └── static/glsl/shaders/*.glsl"
    echo ""
    exit 1
else
    echo -e "${GREEN}✓${NC} Original codebase found (temp-particulate-medusae/)"
fi

if ! command -v ralph &> /dev/null; then
    echo -e "${RED}❌ ralph command not found${NC}"
    echo ""
    echo "Install open-ralph-wiggum:"
    echo "  npm install -g @th0rgal/ralph-wiggum"
    echo ""
    echo "Or from the cloned repo:"
    echo "  cd open-ralph-wiggum"
    echo "  bun link"
    exit 1
fi
echo -e "${GREEN}✓${NC} ralph installed"

if ! command -v opencode &> /dev/null; then
    echo -e "${RED}❌ opencode command not found${NC}"
    echo ""
    echo "Install opencode CLI:"
    echo "  npm install -g opencode"
    exit 1
fi
echo -e "${GREEN}✓${NC} opencode installed"

if ! command -v bun &> /dev/null; then
    echo -e "${YELLOW}⚠ bun not found (optional, for local ralph builds)${NC}"
else
    echo -e "${GREEN}✓${NC} bun installed ($(bun --version))"
fi

# Check for webgpu-threejs-tsl skill
SKILL_DIR="$HOME/.config/opencode/skills/webgpu-threejs-tsl"
if [ ! -d "$SKILL_DIR" ]; then
    echo -e "${YELLOW}⚠ webgpu-threejs-tsl skill not found${NC}"
    echo "  The agent requires this skill for TSL implementation."
    echo "  Install with: opencode skills add webgpu-threejs-tsl"
else
    echo -e "${GREEN}✓${NC} webgpu-threejs-tsl skill installed"
fi

echo ""

# Display epic summary
if [ -f "$PRD_FILE" ]; then
    TOTAL_STORIES=$(jq '.userStories | length' "$PRD_FILE" 2>/dev/null || echo "23")
    COMPLETED_STORIES=$(jq '[.userStories[] | select(.passes == true)] | length' "$PRD_FILE" 2>/dev/null || echo "0")
    TOTAL_POINTS=$(jq '.totalPoints' "$PRD_FILE" 2>/dev/null || echo "120")
    
    echo -e "${BLUE}Epic:${NC} EPIC-JELLY: Jellyfish WebGPU TSL Port"
    echo -e "${BLUE}Stories:${NC} $COMPLETED_STORIES/$TOTAL_STORIES completed"
    echo -e "${BLUE}Points:${NC} $TOTAL_POINTS total"
    echo -e "${BLUE}Max Iterations:${NC} $MAX_ITERATIONS"
    echo ""
    
    # Calculate percentage
    if [ "$TOTAL_STORIES" -gt 0 ]; then
        PERCENTAGE=$((COMPLETED_STORIES * 100 / TOTAL_STORIES))
        echo -e "${BLUE}Progress:${NC} ${PERCENTAGE}%"
    fi
    
    echo ""
fi

# Show phase status
if [ -f "$PRD_FILE" ]; then
    echo -e "${YELLOW}Phase Status:${NC}"
    for phase in JELLY-00 JELLY-01 JELLY-02 JELLY-03 JELLY-04; do
        PHASE_TOTAL=$(jq "[.userStories[] | select(.phase == \"$phase\")] | length" "$PRD_FILE" 2>/dev/null || echo "0")
        PHASE_DONE=$(jq "[.userStories[] | select(.phase == \"$phase\" and .passes == true)] | length" "$PRD_FILE" 2>/dev/null || echo "0")
        
        if [ "$PHASE_DONE" -eq "$PHASE_TOTAL" ] && [ "$PHASE_TOTAL" -gt 0 ]; then
            echo -e "  ${GREEN}✓${NC} $phase ($PHASE_DONE/$PHASE_TOTAL)"
        elif [ "$PHASE_DONE" -gt 0 ]; then
            echo -e "  ${YELLOW}▶${NC} $phase ($PHASE_DONE/$PHASE_TOTAL)"
        else
            echo -e "  ${RED}○${NC} $phase (0/$PHASE_TOTAL)"
        fi
    done
    echo ""
fi

# Show next story
if [ -f "$PRD_FILE" ]; then
    NEXT_STORY=$(jq -r '.userStories[] | select(.passes == false) | .id' "$PRD_FILE" 2>/dev/null | head -1)
    if [ -n "$NEXT_STORY" ] && [ "$NEXT_STORY" != "null" ]; then
        STORY_TITLE=$(jq -r ".userStories[] | select(.id == \"$NEXT_STORY\") | .title" "$PRD_FILE" 2>/dev/null || echo "Unknown")
        STORY_PHASE=$(jq -r ".userStories[] | select(.id == \"$NEXT_STORY\") | .phase" "$PRD_FILE" 2>/dev/null || echo "Unknown")
        echo -e "${YELLOW}Next Story:${NC} $NEXT_STORY - $STORY_TITLE ($STORY_PHASE)"
        echo ""
    fi
fi

# Check if prompt file exists
if [ ! -f "$PROMPT_FILE" ]; then
    echo -e "${RED}Error: PROMPT.md not found at $PROMPT_FILE${NC}"
    exit 1
fi

echo -e "${GREEN}Starting Ralph Loop with OpenCode + GLM 4.7 (Z AI)...${NC}"
echo ""
echo -e "${CYAN}Command:${NC}"
echo "  ralph --file $PROMPT_FILE \\"
echo "    --agent opencode \\"
echo "    --model zai-coding-plan/glm-4.7 \\"
echo "    --max-iterations $MAX_ITERATIONS \\"
echo "    --completion-promise COMPLETE"
echo ""
echo -e "${YELLOW}Press Ctrl+C to stop at any time${NC}"
echo -e "${YELLOW}Run './run-ralph.sh --status' from another terminal to monitor${NC}"
echo ""

# Run open-ralph-wiggum directly with bun
# Using the cloned repo version, not the globally installed one
bun /c/Users/mehul/OneDrive/Desktop/Studio/PROJECTS/shadowczarengine/open-ralph-wiggum/ralph.ts \
    --file "$PROMPT_FILE" \
    --agent opencode \
    --model zai-coding-plan/glm-4.7 \
    --max-iterations "$MAX_ITERATIONS" \
    --completion-promise COMPLETE

# Capture exit code
EXIT_CODE=$?

echo ""
if [ $EXIT_CODE -eq 0 ]; then
    echo -e "${GREEN}╔════════════════════════════════════════════════════════════════╗${NC}"
    echo -e "${GREEN}║${NC}           ${GREEN}🎉 RALPH COMPLETED EPIC-JELLY! 🎉${NC}                   ${GREEN}║${NC}"
    echo -e "${GREEN}╚════════════════════════════════════════════════════════════════╝${NC}"
    echo ""
    echo -e "${GREEN}All 23 stories implemented across 4 sub-epics!${NC}"
    echo ""
    echo "Check the progress log for details:"
    echo "  $PROGRESS_FILE"
else
    echo -e "${YELLOW}Ralph loop exited (code: $EXIT_CODE)${NC}"
    echo ""
    echo "You can resume by running:"
    echo "  ./run-ralph.sh"
    echo ""
    echo "Check status:"
    echo "  ./run-ralph.sh --status"
fi

echo ""
exit $EXIT_CODE
