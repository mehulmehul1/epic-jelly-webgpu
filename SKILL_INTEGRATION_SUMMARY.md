# EPIC-JELLY: webgpu-threejs-tsl Skill Integration - Complete

## Summary

Successfully added mandatory webgpu-threejs-tsl skill requirements to ALL EPIC-JELLY files.

## Files Updated

### 1. Ralph Loop Configuration
- ✅ **PROMPT.md** - Added "⚠️ MANDATORY: Use webgpu-threejs-tsl Skill" section at top
- ✅ **run-ralph.sh** - Added skill check in prerequisites + header comment
- ✅ **README.md** - Added skill requirement to Prerequisites section
- ✅ **load-tsl-skill.sh** - Created helper script for skill reference

### 2. Epic Documentation
- ✅ **EPIC-JELLY-master.md** - Added "Required Skills (MANDATORY)" section

### 3. Story Files (All 23 Updated)
Each story now has a "Required Skill" section after the header:

**Phase 0: Setup**
- ✅ STORY-JELLY-00-001-standalone-setup.md

**Phase 1: Foundation**
- ✅ STORY-JELLY-01-001-webgpu-renderer.md
- ✅ STORY-JELLY-01-002-physics-interpolation.md
- ✅ STORY-JELLY-01-003-interpolated-material.md
- ✅ STORY-JELLY-01-004-geometry-generation.md
- ✅ STORY-JELLY-01-005-integration-test.md

**Phase 2: Materials**
- ✅ STORY-JELLY-02-001-bulb-material.md
- ✅ STORY-JELLY-02-002-tentacle-material.md
- ✅ STORY-JELLY-02-003-tail-material.md
- ✅ STORY-JELLY-02-004-gel-material.md
- ✅ STORY-JELLY-02-005-dust-material.md
- ✅ STORY-JELLY-02-006-material-integration.md

**Phase 3: Post-Processing**
- ✅ STORY-JELLY-03-001-post-processing.md
- ✅ STORY-JELLY-03-002-lens-dirt.md
- ✅ STORY-JELLY-03-003-vignette.md
- ✅ STORY-JELLY-03-004-harproom-integration.md
- ✅ STORY-JELLY-03-005-interaction.md
- ✅ STORY-JELLY-03-006-audio.md

**Phase 4: Testing**
- ✅ STORY-JELLY-04-001-visual-regression.md
- ✅ STORY-JELLY-04-002-performance.md
- ✅ STORY-JELLY-04-003-unit-tests.md
- ✅ STORY-JELLY-04-004-game-integration.md
- ✅ STORY-JELLY-04-005-documentation.md

## Skill Location

```
C:\Users\mehul\.config\opencode\skills\webgpu-threejs-tsl
```

## Key Skill Resources Referenced

Every file now references these critical resources:

1. **docs/core-concepts.md**
   - TSL types and operators
   - Uniforms and attributes
   - Control flow (If, For)
   - Function creation with Fn()

2. **docs/materials.md**
   - MeshStandardNodeMaterial
   - MeshPhysicalNodeMaterial
   - Material properties as nodes
   - Custom material patterns

3. **docs/post-processing.md**
   - PostProcessing setup
   - Effect nodes (bloom, etc.)
   - Custom effects

4. **examples/custom-material.js**
   - Working TSL material examples
   - Shader patterns for reference
   - Best practices

5. **REFERENCE.md**
   - Quick lookup for TSL functions
   - Common patterns
   - Operator reference

## What This Ensures

1. **Consistency** - All TSL implementations follow skill patterns
2. **Quality** - Uses proven patterns from skill examples
3. **Efficiency** - Agent has immediate access to TSL reference
4. **Correctness** - Follows Three.js TSL best practices

## How to Verify

### Check skill is installed:
```bash
ls ~/.config/opencode/skills/webgpu-threejs-tsl/
```

### View skill contents:
```bash
cd _bmad-output/ralph-loops/epic-jelly-webgpu
./load-tsl-skill.sh --list
```

### View quick reference:
```bash
cd _bmad-output/ralph-loops/epic-jelly-webgpu
./load-tsl-skill.sh --reference
```

## Usage in Ralph Loop

When running the loop, the agent will:
1. Load the PROMPT.md which mandates skill usage
2. Read story files that reference the skill
3. Use skill resources for all TSL implementation
4. Follow patterns from examples/custom-material.js

## Example Story Header

Each story now includes:

```markdown
## Required Skill

**⚠️ MANDATORY**: This implementation MUST use the `webgpu-threejs-tsl` skill.

**Location**: `C:\Users\mehul\.config\opencode\skills\webgpu-threejs-tsl`

**Key resources**:
- `docs/core-concepts.md` - TSL fundamentals
- `docs/materials.md` - Node material patterns
- `examples/custom-material.js` - Shader examples

For this story specifically, reference the skill for all TSL node creation, 
material setup, and shader patterns.

---
```

## Total Files Modified: 27
- 4 Ralph loop files
- 1 Epic documentation file
- 23 Story files
- 1 New helper script

---

**Status**: ✅ Complete - All files now mandate webgpu-threejs-tsl skill usage
**Updated**: 2026-02-02
