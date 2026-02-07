# EPIC-JELLY Ralph Loop - Setup Complete

## Summary

✅ **Successfully created Ralph loop for EPIC-JELLY: Jellyfish WebGPU TSL Port**

### What Was Created

```
_bmad-output/ralph-loops/epic-jelly-webgpu/
├── ralph.sh              (9.6 KB) - Main bash loop script
├── CLAUDE.md             (12.2 KB) - Agent instructions
├── prd.json              (17.8 KB) - Product requirements with 23 stories
├── progress.txt          (1.4 KB) - Learnings log template
└── README.md             (10.4 KB) - Documentation
```

### Epic Scale

- **23 stories** across **4 sub-epics** (plus setup phase)
- **120 total points** (3 + 30 + 40 + 25 + 25)
- **25 day estimated duration**
- **Branch**: `ralph/epic-jelly-webgpu-port`

### Epic Breakdown

| Phase | ID | Title | Points | Stories | Status |
|-------|-----|-------|--------|---------|--------|
| Setup | JELLY-00 | Standalone App Setup | 3 | 1 | 🆕 Ready |
| Foundation | JELLY-01 | Foundation & Renderer | 30 | 5 | 🆕 Ready |
| Materials | JELLY-02 | Materials & Shaders | 40 | 6 | 🆕 Ready |
| Post-Processing | JELLY-03 | Post-Processing & Integration | 25 | 6 | 🆕 Ready |
| Testing | JELLY-04 | Testing & Game Integration | 25 | 5 | 🆕 Ready |

### Key Features

1. **Comprehensive Dependency Tracking**
   - Full dependency chain from setup → foundation → materials → post-processing → testing
   - Only picks stories with satisfied dependencies
   - Phase-based organization

2. **Two-Location Support**
   - Standalone app: `apps/jellyfish-webgpu/` (21 stories)
   - VIMANA integration: `vimana/` (2 stories)
   - Instructions handle both contexts

3. **TSL/WebGPU Specific Guidance**
   - Proper `three/webgpu` import patterns
   - `await renderer.init()` requirements
   - TSL node graph examples
   - WebGL fallback strategies

4. **Visual Parity Focus**
   - 95% match requirement with original WebGL
   - Side-by-side comparison setup
   - Material-by-material porting strategy

### How to Run

```bash
# From vimana directory
cd vimana
bash ../_bmad-output/ralph-loops/epic-jelly-webgpu/ralph.sh

# With custom iterations (e.g., 30)
bash ../_bmad-output/ralph-loops/epic-jelly-webgpu/ralph.sh 30

# Or from project root
bash _bmad-output/ralph-loops/epic-jelly-webgpu/ralph.sh
```

### What Ralph Will Do

1. **Each iteration**:
   - Reads prd.json to find incomplete stories
   - Checks dependencies are satisfied
   - Picks highest priority ready story
   - Reads story file from `../planning-artifacts/stories/jellyfish/`
   - Implements all acceptance criteria
   - Validates and commits changes
   - Updates prd.json (sets `passes: true`)
   - Appends to progress.txt

2. **Stop condition**:
   - Completes when all 23 stories have `passes: true`
   - Outputs `<promise>COMPLETE</promise>`
   - Shows completion summary

3. **Progress tracking**:
   - Phase status displayed after each iteration
   - Progress percentage calculated
   - Remaining stories listed if max iterations reached

### Integration with Open Ralph Wiggum

Can also be run with open-ralph-wiggum:

```bash
ralph --file _bmad-output/ralph-loops/epic-jelly-webgpu/CLAUDE.md \
  --agent opencode \
  --model opencode/kimi-k2.5-free \
  --max-iterations 50
```

### Main Ralph Loops Index Updated

The main `_bmad-output/ralph-loops/README.md` has been updated to include:
- epic-005-harp-alignment (COMPLETE - 4 stories, 12 points)
- epic-jelly-webgpu (NEW - 23 stories, 120 points)

### Next Steps

1. Review the created files in `epic-jelly-webgpu/`
2. Run the loop: `bash ../_bmad-output/ralph-loops/epic-jelly-webgpu/ralph.sh`
3. Monitor progress in `progress.txt`
4. First story will be: **JELLY-00-001** (Standalone App Setup)

### References

- Master Epic: `_bmad-output/planning-artifacts/epics/EPIC-JELLY-master.md`
- Epic Index: `_bmad-output/planning-artifacts/epics/INDEX.md`
- Stories: `_bmad-output/planning-artifacts/stories/jellyfish/`
- Original Code: `temp-particulate-medusae/`

---

**Status**: ✅ Ready for Implementation  
**Created**: 2026-02-02  
**Total Files**: 5 configuration files  
**Total Stories**: 23  
**Total Points**: 120
