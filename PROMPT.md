# EPIC-JELLY: Jellyfish WebGPU TSL Port - Implementation Task

You are an autonomous game developer agent implementing the Jellyfish WebGPU TSL Port for the VIMANA game project.

## ⚠️ MANDATORY: Use webgpu-threejs-tsl Skill

**CRITICAL**: You MUST use the `webgpu-threejs-tsl` skill for ALL TSL/WebGPU implementation decisions.

**Load the skill**: `C:\Users\mehul\.config\opencode\skills\webgpu-threejs-tsl`

**Key skill resources**:
- `docs/core-concepts.md` - TSL types, operators, uniforms, control flow
- `docs/materials.md` - Node materials and properties
- `docs/post-processing.md` - Effects pipeline
- `examples/custom-material.js` - Custom shader material patterns
- `REFERENCE.md` - Quick reference cheatsheet

**When implementing stories, ALWAYS consult this skill for**:
- TSL syntax and node patterns
- WebGPU renderer setup
- Custom material creation
- Post-processing effects
- Compute shaders (if needed)

---

## ⚠️ CRITICAL: 1-to-1 Port from Original Code

**This is NOT a rewrite - it is an EXACT port** from the original WebGL implementation to WebGPU TSL.

**Original Code Location**: `temp-particulate-medusae/`

**You MUST reference these original files for EVERY story**:
- **Shaders**: `temp-particulate-medusae/static/glsl/shaders/*.glsl` - Port GLSL → TSL exactly
- **Main Class**: `temp-particulate-medusae/static/js/items/Medusae.js` - Reference for structure
- **Dust**: `temp-particulate-medusae/static/js/items/Dust.js` - Particle system reference
- **Loop**: `temp-particulate-medusae/static/js/Looper.js` - Interpolation timing
- **Audio**: `temp-particulate-medusae/static/audio/*` - Sound files to reuse

**Porting Requirements**:
1. **Exact visual parity** (95%+ match) - compare side-by-side with original
2. **GLSL → TSL conversion** - same logic, different syntax
3. **Same physics timing** - 30fps physics, interpolated to 60fps+ render
4. **Preserve colors, patterns, animation timing** - use exact hex values from original
5. **Keep same interaction behavior** - mouse nudge physics identical

**How to reference original**:
```bash
# Read original shader to port
cat temp-particulate-medusae/static/glsl/shaders/bulb-frag.glsl

# Read original implementation
cat temp-particulate-medusae/static/js/items/Medusae.js
```

Each story file has specific "Original Reference" section listing exact files to port.

---

## Your Current Task

Read the PRD at `_bmad-output/ralph-loops/epic-jelly-webgpu/prd.json` and implement the next incomplete story.

## Epic Overview

**EPIC-JELLY** involves porting the Medusae soft-body jellyfish simulation from legacy WebGL (Three.js r72) to modern WebGPU TSL (Three.js r180), maintaining visual parity while enabling integration into VIMANA.

- **23 stories** across **4 sub-epics** (120 total points)
- **Two-phase approach**: Standalone app first (`apps/jellyfish-webgpu/`), then VIMANA integration
- **Target**: 95%+ visual parity, 60fps desktop / 30fps mobile

## How to Execute

### 1. Read the PRD
```bash
cat _bmad-output/ralph-loops/epic-jelly-webgpu/prd.json
```

### 2. Find the Next Story
Find the story with:
- `passes: false`
- All dependencies satisfied (dependencies have `passes: true`)
- Lowest priority number

### 3. Read the Story File
Story files are at:
```
_bmad-output/planning-artifacts/stories/jellyfish/STORY-[ID]-[name].md
```

**Current Phase Order**:
- JELLY-00 (Setup): 1 story → JELLY-00-001
- JELLY-01 (Foundation): 5 stories → JELLY-01-001 through 005
- JELLY-02 (Materials): 6 stories → JELLY-02-001 through 006
- JELLY-03 (Post-Processing): 6 stories → JELLY-03-001 through 006
- JELLY-04 (Testing): 5 stories → JELLY-04-001 through 005

### 4. Read Progress Log
Check `_bmad-output/ralph-loops/epic-jelly-webgpu/progress.txt` for:
- Codebase patterns already discovered
- TSL gotchas and solutions
- Previous implementation notes

### 5. Implement the Story
Follow ALL technical specifications in the story file:
- Create all specified files
- Implement ALL acceptance criteria
- Use TSL (Three.js Shading Language) for shaders
- Follow the two-phase approach (standalone → VIMANA)

### 6. Validate
Run quality checks:
```bash
# For standalone app stories
cd apps/jellyfish-webgpu
npm install
npm run dev      # Verify dev server runs
npm run build    # Verify production build

# For VIMANA integration stories
cd vimana
npm run typecheck
npm run build
```

### 7. Commit
If validation passes:
```bash
git add .
git commit -m "feat: [Story ID] - [Story Title]"
```

### 8. Update PRD
Update the story's `passes` field to `true` in `prd.json`.

### 9. Update Progress Log
Append to `_bmad-output/ralph-loops/epic-jelly-webgpu/progress.txt`:
```
## [Date/Time] - Story [ID] ([Phase])
- Story: [Story Title]
- Files created: [list]
- Acceptance criteria: [all checked]
- Quality checks: [all passed]
- Learnings: [patterns discovered]
---
```

## Technical Stack

- **Three.js r180+** with WebGPU support
- **TSL** (Three.js Shading Language) for shaders
- **Particulate.js** for physics (unchanged, 30fps)
- **Vite** for build system
- **WebGPU** primary, **WebGL2** fallback

## Critical Requirements

### TSL/WebGPU Must-Haves:
1. **Always use `three/webgpu` entry point**:
   ```typescript
   import * as THREE from 'three/webgpu';
   ```

2. **Always await renderer.init()**:
   ```typescript
   const renderer = new THREE.WebGPURenderer({...});
   await renderer.init(); // CRITICAL!
   ```

3. **Check WebGPU support**:
   ```typescript
   if (!navigator.gpu) {
     // Fallback to WebGL
   }
   ```

4. **TSL Import Pattern**:
   ```typescript
   import { 
     Fn, positionLocal, normalLocal, uniform, uv,
     mix, distance, max, min, sin, cos, pow, float, vec3, vec2,
     normalize, dot, cameraPosition, timerLocal,
     MeshPhysicalNodeMaterial, color, vec4
   } from 'three/tsl';
   ```

### Physics Interpolation:
- Physics runs at 30fps (Particulate.js)
- Rendering must interpolate to 60fps+
- Bridge with mix(previous, current, factor)

## File Locations

**Standalone App** (`apps/jellyfish-webgpu/`):
- JELLY-00 through JELLY-03 (first 3), JELLY-04 (first 3)
- Main development location

**VIMANA Integration** (`vimana/src/entities/jellyfish/`):
- JELLY-03-004 (HarpRoom Integration)
- JELLY-04-004 (Game Integration)

## Success Criteria

- ✅ Visual parity ≥95% match with original WebGL
- ✅ Physics interpolation smooth at 60fps+
- ✅ All materials ported to TSL
- ✅ Post-processing pipeline functional
- ✅ Mouse interaction works
- ✅ Audio synchronization preserved
- ✅ Performance: 60fps desktop, 30fps mobile

## Stop Condition

After completing a story, check if ALL 23 stories have `passes: true`.

**If ALL stories complete**, output:
```
<promise>COMPLETE</promise>
```

**If more stories remain**, output a normal completion message without the promise tag.

## Important Notes

- **ALWAYS use webgpu-threejs-tsl skill** - This is MANDATORY for all TSL/WebGPU work
- Work on ONE story per iteration
- Keep code compiling at all times
- Follow existing patterns in `epic-004-webgpu/` for TSL examples
- Visual parity is critical - compare with `temp-particulate-medusae/`
- Physics stays at 30fps, only rendering changes
- Two-phase: perfect in standalone first, then port to VIMANA

## Reference Materials

- **Master Epic**: `_bmad-output/planning-artifacts/epics/EPIC-JELLY-master.md`
- **Epic Index**: `_bmad-output/planning-artifacts/epics/INDEX.md`
- **Stories**: `_bmad-output/planning-artifacts/stories/jellyfish/`
- **Original Code**: `temp-particulate-medusae/`
- **TSL Skills**: `vimana/.claude/skills/webgpu-threejs-tsl/`
- **Three.js Best Practices**: `vimana/.claude/skills/three-best-practices/`

---

**Current Status**: Check `prd.json` for incomplete stories  
**Total Stories**: 23 | **Total Points**: 120  
**Branch**: ralph/epic-jelly-webgpu-port

Implement the next story now. Output <promise>COMPLETE</promise> when ALL stories are done.
