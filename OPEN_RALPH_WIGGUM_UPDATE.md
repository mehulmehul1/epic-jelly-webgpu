# EPIC-JELLY: Updated to Open Ralph Wiggum + Kimi K2.5 Free

## Summary of Changes

The EPIC-JELLY Ralph loop has been updated from the traditional bash script approach to use **Open Ralph Wiggum** with **OpenCode** and **Kimi K2.5 Free** model.

### What Changed

#### Before (Traditional Ralph):
- `ralph.sh` - Bash script running `claude --dangerously-skip-permissions --print`
- `CLAUDE.md` - Agent instructions embedded in bash loop
- Limited features: basic iteration, completion check

#### After (Open Ralph Wiggum):
- `run-ralph.sh` - Wrapper script calling `ralph` command
- `PROMPT.md` - Optimized prompt file for `ralph --file`
- Enhanced features:
  - Status monitoring from another terminal
  - Mid-loop context injection (`--add-context`)
  - Task mode support (`--tasks`)
  - Progress tracking with ralph's built-in state management
  - Uses OpenCode + Kimi K2.5 Free model

### Files in Epic-JELLY Loop

```
_bmad-output/ralph-loops/epic-jelly-webgpu/
├── run-ralph.sh          (7.4 KB) - Wrapper for open-ralph-wiggum
├── PROMPT.md             (5.7 KB) - Prompt file for ralph --file
├── prd.json              (17.8 KB) - 23 stories with dependencies
├── progress.txt          (1.4 KB) - Learnings log
├── CLAUDE.md             (12.2 KB) - Legacy instructions (kept for reference)
├── README.md             (13.1 KB) - Updated documentation
├── ralph.sh              (9.8 KB) - Legacy bash script (kept as backup)
└── SETUP_SUMMARY.md      (4.1 KB) - Setup notes
```

### How to Run

#### Option 1: Using Wrapper Script (Recommended)
```bash
cd _bmad-output/ralph-loops/epic-jelly-webgpu
./run-ralph.sh              # Default 50 iterations
./run-ralph.sh 30           # Custom 30 iterations
./run-ralph.sh --status     # Check status from another terminal
```

#### Option 2: Using ralph Command Directly
```bash
ralph --file _bmad-output/ralph-loops/epic-jelly-webgpu/PROMPT.md \
  --agent opencode \
  --model opencode/kimi-k2.5-free \
  --max-iterations 50 \
  --completion-promise COMPLETE
```

### Prerequisites

```bash
# Install open-ralph-wiggum
npm install -g @th0rgal/ralph-wiggum

# Install opencode CLI
npm install -g opencode

# Verify installations
ralph --version
opencode --version
```

### Key Features of Open Ralph Wiggum

1. **Status Monitoring**
   ```bash
   ./run-ralph.sh --status
   ```
   Shows: active loop, iteration count, history, struggle indicators

2. **Mid-Loop Context Injection**
   ```bash
   ./run-ralph.sh --add-context "Focus on the physics interpolation"
   ```
   Adds hints without stopping the loop

3. **Task Mode** (Optional)
   ```bash
   ralph --file PROMPT.md --agent opencode --model opencode/kimi-k2.5-free --tasks
   ```
   Breaks complex projects into manageable tasks

4. **Auto-Archive**
   - Previous runs archived when branch changes
   - Located in `.ralph/` directory

### What the Agent Does Each Iteration

1. Reads `prd.json` to find incomplete stories
2. Checks dependencies are satisfied
3. Picks highest priority ready story
4. Reads story file from `../planning-artifacts/stories/jellyfish/`
5. Implements ALL acceptance criteria
6. Validates with `npm run dev` and `npm run build`
7. Commits: `feat: [Story ID] - [Story Title]`
8. Updates PRD (sets `passes: true`)
9. Appends to `progress.txt`
10. Outputs `<promise>COMPLETE</promise>` when all 23 stories done

### Epic Scale

- **23 stories** across **5 phases** (120 points)
- **Phase 0**: Setup (JELLY-00) - 1 story
- **Phase 1**: Foundation (JELLY-01) - 5 stories
- **Phase 2**: Materials (JELLY-02) - 6 stories
- **Phase 3**: Post-Processing (JELLY-03) - 6 stories
- **Phase 4**: Testing (JELLY-04) - 5 stories

### First Story

**JELLY-00-001**: Standalone App Setup
- Creates `apps/jellyfish-webgpu/` directory
- Sets up Vite + TypeScript + Three.js r180
- Hello World WebGPU scene

### Stop Condition

Ralph exits when agent outputs:
```
<promise>COMPLETE</promise>
```

This happens when all 23 stories in `prd.json` have `passes: true`.

### Main Ralph Loops Index

The main `_bmad-output/ralph-loops/README.md` has been updated to show:
- epic-jelly-webgpu uses `run-ralph.sh` (Open Ralph Wiggum)
- 23 stories, 120 points, status: 🆕 Ready

### Comparison with Other Loops

| Loop | Type | Tool | Model |
|------|------|------|-------|
| gametest | Traditional | ralph.sh | Claude Code |
| epic-001 | Traditional | ralph.sh | Claude Code |
| epic-002 | Traditional | ralph.sh | Claude Code |
| epic-004 | Traditional | ralph.sh | Claude Code |
| epic-005 | Traditional | ralph.sh | Claude Code |
| **epic-jelly** | **Modern** | **run-ralph.sh** | **OpenCode + Kimi K2.5** |

### Benefits of Open Ralph Wiggum

1. **Multi-agent support** - Can switch between Claude, Codex, OpenCode
2. **Status monitoring** - Check progress without interrupting
3. **Context injection** - Add hints mid-loop
4. **Task mode** - Better for complex multi-step projects
5. **Better state management** - Persistent history and metrics
6. **Free model** - Uses Kimi K2.5 Free (no API costs)

---

**Status**: ✅ Updated and Ready  
**Updated**: 2026-02-02  
**Tool**: Open Ralph Wiggum v1.1.0  
**Agent**: OpenCode + Kimi K2.5 Free
