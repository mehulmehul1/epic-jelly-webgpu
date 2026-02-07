# EPIC-JELLY: Complete Documentation - Skills + Original Code

## Summary

Successfully updated ALL EPIC-JELLY documentation with two mandatory requirements:

1. **webgpu-threejs-tsl skill** - For all TSL/WebGPU implementation
2. **temp-particulate-medusae original code** - For exact 1-to-1 porting

---

## Files Updated: 32 Total

### Ralph Loop Configuration (6 files)
- ✅ PROMPT.md - Added both skill and original code sections
- ✅ run-ralph.sh - Added checks for both requirements
- ✅ README.md - Added both to documentation
- ✅ CLAUDE.md - Added comprehensive reference sections
- ✅ load-tsl-skill.sh - Helper for skill reference
- ✅ SKILL_INTEGRATION_SUMMARY.md - Previous summary

### Epic Documentation (1 file)
- ✅ EPIC-JELLY-master.md - Added both requirement sections

### Story Files (23 files) - ALL UPDATED
Each story now has TWO mandatory sections:

#### Section 1: Required Skill
```markdown
## Required Skill

**⚠️ MANDATORY**: This implementation MUST use the `webgpu-threejs-tsl` skill.

**Location**: `C:\Users\mehul\.config\opencode\skills\webgpu-threejs-tsl`

**Key resources**:
- `docs/core-concepts.md` - TSL fundamentals
- `docs/materials.md` - Node material patterns
- `examples/custom-material.js` - Shader examples
```

#### Section 2: Original Reference
```markdown
## Original Reference

**⚠️ CRITICAL**: This is a 1-to-1 port from the original WebGL implementation.

**Files to port**:
- `temp-particulate-medusae/static/glsl/shaders/[specific].glsl`
- `temp-particulate-medusae/static/js/items/Medusae.js` (if applicable)

**Porting notes**:
- Maintain EXACT visual output (95%+ parity)
- Convert GLSL to TSL node syntax
- Keep same physics behavior (30fps)
- Preserve original colors, timing, and effects
```

---

## Specific Original File Mappings

### Phase 0: Setup
**JELLY-00-001**: `temp-particulate-medusae/package.json`, `bower.json`

### Phase 1: Foundation
**JELLY-01-001**: `temp-particulate-medusae/static/js/Looper.js` - renderer pattern
**JELLY-01-002**: `temp-particulate-medusae/static/js/Looper.js` - interpolation timing
**JELLY-01-003**: `temp-particulate-medusae/static/js/items/Medusae.js` - material base
**JELLY-01-004**: `temp-particulate-medusae/static/js/items/Medusae.js` - geometry
**JELLY-01-005**: `temp-particulate-medusae/static/js/` - integration patterns

### Phase 2: Materials (CRITICAL - Shader Ports)
**JELLY-02-001 (Bulb)**: 
- `temp-particulate-medusae/static/glsl/shaders/bulb-frag.glsl` ⭐
- `temp-particulate-medusae/static/glsl/shaders/bulb-vert.glsl` ⭐

**JELLY-02-002 (Tentacle)**: 
- `temp-particulate-medusae/static/glsl/shaders/tentacle-frag.glsl` ⭐

**JELLY-02-003 (Tail)**: 
- `temp-particulate-medusae/static/glsl/shaders/tail-frag.glsl` or inline in Medusae.js

**JELLY-02-004 (Gel)**: 
- `temp-particulate-medusae/static/glsl/shaders/gel-frag.glsl` ⭐

**JELLY-02-005 (Dust)**: 
- `temp-particulate-medusae/static/js/items/Dust.js`

**JELLY-02-006 (Integration)**: 
- `temp-particulate-medusae/static/js/items/Medusae.js`

### Phase 3: Post-Processing
**JELLY-03-001**: `temp-particulate-medusae/static/js/` - EffectComposer, bloom
**JELLY-03-002**: `temp-particulate-medusae/static/js/` - lens dirt
**JELLY-03-003**: `temp-particulate-medusae/static/js/` - vignette
**JELLY-03-004**: `temp-particulate-medusae/static/js/main.js` - scene setup
**JELLY-03-005**: `temp-particulate-medusae/static/js/` - interaction
**JELLY-03-006**: `temp-particulate-medusae/static/audio/` + audio integration

### Phase 4: Testing
**JELLY-04-001**: `temp-particulate-medusae/` - entire project for comparison
**JELLY-04-002**: `temp-particulate-medusae/static/js/` - performance patterns
**JELLY-04-003**: No original reference (testing is new)
**JELLY-04-004**: `temp-particulate-medusae/static/js/` - integration
**JELLY-04-005**: `temp-particulate-medusae/README.md` - docs reference

---

## Key Directories in Original Code

```
temp-particulate-medusae/
├── static/
│   ├── glsl/
│   │   └── shaders/
│   │       ├── bulb-frag.glsl      ⭐ Main bell shader
│   │       ├── bulb-vert.glsl      ⭐ Vertex shader
│   │       ├── tentacle-frag.glsl  ⭐ Tentacle shader
│   │       └── gel-frag.glsl       ⭐ Gel body shader
│   ├── js/
│   │   ├── items/
│   │   │   ├── Medusae.js          ⭐ Main class (1091 lines)
│   │   │   └── Dust.js             ⭐ Particle system (108 lines)
│   │   ├── utils/
│   │   │   └── Looper.js           ⭐ Interpolation (60 lines)
│   │   └── main.js                 ⭐ Entry point
│   └── audio/
│       ├── bg-loop.mp3
│       ├── buzz-wave-4.mp3
│       ├── bubbles-1.mp3
│       └── bubbles-2.mp3
├── package.json
└── bower.json
```

---

## Porting Checklist (Per Story)

### Before Implementation
- [ ] Read story file (has Required Skill + Original Reference sections)
- [ ] Read webgpu-threejs-tsl skill docs
- [ ] Read original temp-particulate-medusae files
- [ ] Understand GLSL → TSL mapping

### During Implementation
- [ ] Use webgpu-threejs-tsl skill patterns
- [ ] Port original code exactly (no creative interpretation)
- [ ] Match original colors (hex values)
- [ ] Match original timing (animation speeds)
- [ ] Match original physics behavior

### After Implementation
- [ ] Side-by-side comparison with original
- [ ] Verify 95%+ visual parity
- [ ] Test at 60fps (interpolated from 30fps physics)
- [ ] No console errors
- [ ] Commit with message: `feat: [Story ID] - [Story Title]`

---

## How to Verify Setup

### 1. Check webgpu-threejs-tsl skill
```bash
ls ~/.config/opencode/skills/webgpu-threejs-tsl/
# Should show: docs/, examples/, REFERENCE.md, etc.
```

### 2. Check temp-particulate-medusae exists
```bash
ls temp-particulate-medusae/static/glsl/shaders/
# Should show: bulb-frag.glsl, tentacle-frag.glsl, etc.
```

### 3. View skill reference
```bash
cd _bmad-output/ralph-loops/epic-jelly-webgpu
./load-tsl-skill.sh --reference
```

### 4. Run with checks
```bash
./run-ralph.sh
# Will verify both skill and original code exist before starting
```

---

## Example Story Header (JELLY-02-001)

```markdown
# STORY-JELLY-02-001: Bulb Node Material

**Story ID**: `STORY-JELLY-02-001`  
**Epic**: [JELLY-02: Materials & Shaders](../epics/JELLY-02-materials-shaders.md)  
**Points**: `10`  
**Status**: `Draft`  
**Priority**: `P0 - Critical`  
**Sprint**: `Sprint 2`  
**Depends On**: JELLY-01-003

---

## Required Skill

**⚠️ MANDATORY**: This implementation MUST use the `webgpu-threejs-tsl` skill.

**Location**: `C:\Users\mehul\.config\opencode\skills\webgpu-threejs-tsl`

**Key resources**:
- `docs/core-concepts.md` - TSL fundamentals
- `docs/materials.md` - Node material patterns
- `examples/custom-material.js` - Shader examples

---

## Original Reference

**⚠️ CRITICAL**: This is a 1-to-1 port from the original WebGL implementation.

**Files to port**:
- `temp-particulate-medusae/static/glsl/shaders/bulb-frag.glsl` - EXACT shader to port
- `temp-particulate-medusae/static/glsl/shaders/bulb-vert.glsl` - vertex shader

**Porting notes**:
- Maintain EXACT visual output (95%+ parity)
- Convert GLSL to TSL node syntax
- Keep same physics behavior (30fps)
- Preserve original colors, timing, and effects

---

## User Story
...
```

---

## What This Ensures

1. **Consistency** - All implementations use proven TSL patterns from skill
2. **Fidelity** - 95%+ visual match with original WebGL
3. **Correctness** - Follows Three.js TSL best practices
4. **Efficiency** - Agent has immediate access to both skill and original code
5. **Quality** - No creative interpretation, exact port only

---

## Quick Start

```bash
# Run the loop (checks prerequisites)
cd _bmad-output/ralph-loops/epic-jelly-webgpu
./run-ralph.sh

# Monitor from another terminal
./run-ralph.sh --status

# View skill reference
./load-tsl-skill.sh --reference
```

---

**Status**: ✅ Complete - All 32 files updated with dual requirements
**Total Stories**: 23 | **Total Points**: 120
**Requirements**: webgpu-threejs-tsl skill + temp-particulate-medusae original code
**Updated**: 2026-02-02
