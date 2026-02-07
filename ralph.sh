#!/bin/bash
# Ralph Wiggum - EPIC-JELLY: Jellyfish WebGPU TSL Port Loop
# Usage: ./ralph.sh [max_iterations]
# 
# This loop implements all 23 stories across 4 sub-epics:
# - JELLY-00: Setup (1 story)
# - JELLY-01: Foundation & Renderer (5 stories)  
# - JELLY-02: Materials & Shaders (6 stories)
# - JELLY-03: Post-Processing & Integration (6 stories)
# - JELLY-04: Testing & Game Integration (5 stories)

set -e

# Configuration
TOOL="claude"
MAX_ITERATIONS="${1:-50}"  # Default 50 for 23 stories + buffer
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PRD_FILE="$SCRIPT_DIR/prd.json"
PROGRESS_FILE="$SCRIPT_DIR/progress.txt"
ARCHIVE_DIR="$SCRIPT_DIR/archive"
LAST_BRANCH_FILE="$SCRIPT_DIR/.last-branch"

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Archive previous run if branch changed
if [ -f "$PRD_FILE" ] && [ -f "$LAST_BRANCH_FILE" ]; then
  CURRENT_BRANCH=$(jq -r '.branchName // empty' "$PRD_FILE" 2>/dev/null || echo "")
  LAST_BRANCH=$(cat "$LAST_BRANCH_FILE" 2>/dev/null || echo "")

  if [ -n "$CURRENT_BRANCH" ] && [ -n "$LAST_BRANCH" ] && [ "$CURRENT_BRANCH" != "$LAST_BRANCH" ]; then
    DATE=$(date +%Y-%m-%d)
    FOLDER_NAME=$(echo "$LAST_BRANCH" | sed 's|^ralph/||')
    ARCHIVE_FOLDER="$ARCHIVE_DIR/$DATE-$FOLDER_NAME"

    echo -e "${YELLOW}Archiving previous run: $LAST_BRANCH${NC}"
    mkdir -p "$ARCHIVE_FOLDER"
    [ -f "$PRD_FILE" ] && cp "$PRD_FILE" "$ARCHIVE_FOLDER/"
    [ -f "$PROGRESS_FILE" ] && cp "$PROGRESS_FILE" "$ARCHIVE_FOLDER/"
    echo -e "${BLUE}   Archived to: $ARCHIVE_FOLDER${NC}"

    echo "# Ralph Progress Log - EPIC-JELLY: Jellyfish WebGPU TSL Port" > "$PROGRESS_FILE"
    echo "Started: $(date)" >> "$PROGRESS_FILE"
    echo "Branch: $CURRENT_BRANCH" >> "$PROGRESS_FILE"
    echo "---" >> "$PROGRESS_FILE"
  fi
fi

# Track current branch
if [ -f "$PRD_FILE" ]; then
  CURRENT_BRANCH=$(jq -r '.branchName // empty' "$PRD_FILE" 2>/dev/null || echo "")
  if [ -n "$CURRENT_BRANCH" ]; then
    echo "$CURRENT_BRANCH" > "$LAST_BRANCH_FILE"
  fi
fi

# Initialize progress file if it doesn't exist
if [ ! -f "$PROGRESS_FILE" ]; then
  echo "# Ralph Progress Log - EPIC-JELLY: Jellyfish WebGPU TSL Port" > "$PROGRESS_FILE"
  echo "Started: $(date)" >> "$PROGRESS_FILE"
  if [ -f "$PRD_FILE" ]; then
    BRANCH=$(jq -r '.branchName // empty' "$PRD_FILE" 2>/dev/null || echo "")
    [ -n "$BRANCH" ] && echo "Branch: $BRANCH" >> "$PROGRESS_FILE"
  fi
  echo "---" >> "$PROGRESS_FILE"
  echo "" >> "$PROGRESS_FILE"
  echo "## Codebase Patterns" >> "$PROGRESS_FILE"
  echo "- Project: VIMANA Jellyfish WebGPU TSL Port" >> "$PROGRESS_FILE"
  echo "- Tech Stack: Three.js r180+, WebGPU, TSL (Three.js Shading Language)" >> "$PROGRESS_FILE"
  echo "- Physics: Particulate.js (CPU-based, unchanged)" >> "$PROGRESS_FILE"
  echo "- Target: 60fps desktop, 30fps mobile" >> "$PROGRESS_FILE"
  echo "- Visual Parity Goal: ≥95% match with original WebGL" >> "$PROGRESS_FILE"
  echo "" >> "$PROGRESS_FILE"
  echo "## Project Structure" >> "$PROGRESS_FILE"
  echo "- Standalone App: apps/jellyfish-webgpu/" >> "$PROGRESS_FILE"
  echo "- VIMANA Integration: vimana/src/entities/jellyfish/" >> "$PROGRESS_FILE"
  echo "- Stories: ../planning-artifacts/stories/jellyfish/" >> "$PROGRESS_FILE"
  echo "" >> "$PROGRESS_FILE"
  echo "## TSL Import Pattern" >> "$PROGRESS_FILE"
  echo "\`\`\`typescript" >> "$PROGRESS_FILE"
  echo "import * as THREE from 'three/webgpu';" >> "$PROGRESS_FILE"
  echo "import { Fn, positionLocal, normalLocal, uniform, uv," >> "$PROGRESS_FILE"
  echo "         mix, distance, max, min, sin, cos, pow, float, vec3, vec2," >> "$PROGRESS_FILE"
  echo "         normalize, dot, cameraPosition, timerLocal," >> "$PROGRESS_FILE"
  echo "         MeshStandardNodeMaterial, MeshPhysicalNodeMaterial } from 'three/tsl';" >> "$PROGRESS_FILE"
  echo "\`\`\`" >> "$PROGRESS_FILE"
  echo "" >> "$PROGRESS_FILE"
  echo "## Key Principles" >> "$PROGRESS_FILE"
  echo \"- Visual fidelity over raw performance\" >> "$PROGRESS_FILE"
  echo \"- Physics interpolation: 30fps physics → 60fps+ rendering\" >> "$PROGRESS_FILE"
  echo \"- WebGPU primary, WebGL2 fallback\" >> "$PROGRESS_FILE"
  echo \"- Two-phase approach: standalone first, then VIMANA integration\" >> "$PROGRESS_FILE"
  echo "" >> "$PROGRESS_FILE"
  echo "---" >> "$PROGRESS_FILE"
fi

# Display epic summary
echo -e "${GREEN}╔════════════════════════════════════════════════════════════════╗${NC}"
echo -e "${GREEN}║${NC}          ${YELLOW}RALPH WIGGUM - EPIC-JELLY WEBGPU PORT${NC}             ${GREEN}║${NC}"
echo -e "${GREEN}╚════════════════════════════════════════════════════════════════╝${NC}"
echo ""

if [ -f "$PRD_FILE" ]; then
  TOTAL_STORIES=$(jq '.userStories | length' "$PRD_FILE")
  COMPLETED_STORIES=$(jq '[.userStories[] | select(.passes == true)] | length' "$PRD_FILE")
  TOTAL_POINTS=$(jq '.totalPoints' "$PRD_FILE")
  
  echo -e "${BLUE}Epic:${NC} EPIC-JELLY: Jellyfish WebGPU TSL Port"
  echo -e "${BLUE}Stories:${NC} $COMPLETED_STORIES/$TOTAL_STORIES completed"
  echo -e "${BLUE}Points:${NC} $TOTAL_POINTS total"
  echo -e "${BLUE}Max Iterations:${NC} $MAX_ITERATIONS"
  echo ""
  
  # Show current phase status
  echo -e "${YELLOW}Phase Status:${NC}"
  for phase in JELLY-00 JELLY-01 JELLY-02 JELLY-03 JELLY-04; do
    PHASE_TOTAL=$(jq "[.userStories[] | select(.phase == \"$phase\")] | length" "$PRD_FILE")
    PHASE_DONE=$(jq "[.userStories[] | select(.phase == \"$phase\" and .passes == true)] | length" "$PRD_FILE")
    PHASE_NAME=$(jq -r ".phases[] | select(.id == \"$phase\") | .name" "$PRD_FILE")
    
    if [ "$PHASE_DONE" -eq "$PHASE_TOTAL" ]; then
      echo -e "  ${GREEN}✓${NC} $phase: $PHASE_NAME ($PHASE_DONE/$PHASE_TOTAL)"
    elif [ "$PHASE_DONE" -gt 0 ]; then
      echo -e "  ${YELLOW}▶${NC} $phase: $PHASE_NAME ($PHASE_DONE/$PHASE_TOTAL)"
    else
      echo -e "  ${RED}○${NC} $phase: $PHASE_NAME (0/$PHASE_TOTAL)"
    fi
  done
  echo ""
fi

# Main loop
echo -e "${GREEN}Starting Ralph Loop...${NC}"
echo ""

for i in $(seq 1 $MAX_ITERATIONS); do
  echo -e "${GREEN}===============================================================${NC}"
  echo -e "${GREEN}  Ralph Iteration $i of $MAX_ITERATIONS${NC}"
  echo -e "${GREEN}===============================================================${NC}"
  echo ""
  
  # Show next story to work on
  if [ -f "$PRD_FILE" ]; then
    NEXT_STORY=$(jq -r '.userStories[] | select(.passes == false) | .id' "$PRD_FILE" | head -1)
    if [ -n "$NEXT_STORY" ]; then
      STORY_TITLE=$(jq -r ".userStories[] | select(.id == \"$NEXT_STORY\") | .title" "$PRD_FILE")
      STORY_PHASE=$(jq -r ".userStories[] | select(.id == \"$NEXT_STORY\") | .phase" "$PRD_FILE")
      echo -e "${YELLOW}Next Story: $NEXT_STORY - $STORY_TITLE (${STORY_PHASE})${NC}"
      echo ""
    fi
  fi

  # Run Claude Code with the CLAUDE prompt
  echo -e "${BLUE}Running Claude Code...${NC}"
  OUTPUT=$(claude --dangerously-skip-permissions --print < "$SCRIPT_DIR/CLAUDE.md" 2>&1) || true

  # Check for completion signal
  if echo "$OUTPUT" | grep -q "<promise>COMPLETE</promise>"; then
    echo ""
    echo -e "${GREEN}╔════════════════════════════════════════════════════════════════╗${NC}"
    echo -e "${GREEN}║${NC}                ${GREEN}🎉 RALPH COMPLETED EPIC-JELLY! 🎉${NC}              ${GREEN}║${NC}"
    echo -e "${GREEN}╚════════════════════════════════════════════════════════════════╝${NC}"
    echo ""
    echo -e "${GREEN}All 23 stories implemented across 4 sub-epics:${NC}"
    echo ""
    
    # Show completion summary
    if [ -f "$PRD_FILE" ]; then
      echo -e "${YELLOW}Completion Summary:${NC}"
      jq -r '.phases[] | "  \(.id): \(.name) - \(.points) points"' "$PRD_FILE"
      echo ""
      echo -e "${BLUE}Total Points:${NC} $(jq '.totalPoints' "$PRD_FILE")"
      echo -e "${BLUE}Total Stories:${NC} $(jq '.userStories | length' "$PRD_FILE")"
    fi
    
    echo ""
    echo -e "${GREEN}Completed at iteration $i of $MAX_ITERATIONS${NC}"
    echo ""
    exit 0
  fi

  echo ""
  echo -e "${YELLOW}Iteration $i complete. Continuing...${NC}"
  echo ""
  
  # Progress summary after each iteration
  if [ -f "$PRD_FILE" ]; then
    COMPLETED=$(jq '[.userStories[] | select(.passes == true)] | length' "$PRD_FILE")
    TOTAL=$(jq '.userStories | length' "$PRD_FILE")
    PERCENTAGE=$((COMPLETED * 100 / TOTAL))
    echo -e "${BLUE}Progress: $COMPLETED/$TOTAL stories completed (${PERCENTAGE}%)${NC}"
    echo ""
  fi
  
  sleep 2
done

echo ""
echo -e "${RED}===============================================================${NC}"
echo -e "${RED}  Ralph reached max iterations ($MAX_ITERATIONS)${NC}"
echo -e "${RED}===============================================================${NC}"
echo ""
echo "Check $PROGRESS_FILE for detailed status."
echo ""

# Show remaining stories
if [ -f "$PRD_FILE" ]; then
  REMAINING=$(jq '[.userStories[] | select(.passes == false)] | length' "$PRD_FILE")
  if [ "$REMAINING" -gt 0 ]; then
    echo -e "${YELLOW}Remaining stories:$NC"
    jq -r '.userStories[] | select(.passes == false) | "  - \(.id): \(.title) [\(.phase)]"' "$PRD_FILE"
  else
    echo -e "${GREEN}All stories marked as complete but completion signal not detected.${NC}"
  fi
fi

echo ""
exit 1
