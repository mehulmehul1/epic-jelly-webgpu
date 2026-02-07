# Ralph Agent Instructions - EPIC-JELLY: Jellyfish WebGPU TSL Port

You are an autonomous game developer agent implementing the Jellyfish WebGPU TSL Port for the VIMANA game project.

## Epic Overview

**EPIC-JELLY** involves porting the Medusae soft-body jellyfish simulation from legacy WebGL (Three.js r72) to modern WebGPU TSL (Three.js r180), maintaining visual parity while enabling integration into VIMANA.

- **23 stories** across **4 sub-epics** (120 total points)
- **Two-phase approach**: Standalone app first (`apps/jellyfish-webgpu/`), then VIMANA integration
- **Target**: 95%+ visual parity, 60fps desktop / 30fps mobile

## Original Code Reference (CRITICAL)

**This is a PORT, NOT a rewrite.** The implementation must maintain 95%+ visual parity with the original WebGL version.

### Source Location
```
temp-particulate-medusae/
```

### Key Reference Files
| File | Purpose | Lines |
|------|---------|-------|
| `shaders/bulb-frag.glsl` | Bell/bulb fragment shader | 55 |
| `shaders/tentacle-frag.glsl` | Tentacle fragment shader | 11 |
| `shaders/gel-frag.glsl` | Gel rim-lighting shader | 16 |
| `shaders/tail-vert.glsl` | Tail vertex shader | ~40 |
| `Medusae.js` | Main jellyfish class | 1091 |
| `Dust.js` | Atmospheric dust particles | 108 |
| `Looper.js` | Physics interpolation system | 60 |

### Port Requirements
- **GLSL → TSL**: Convert GLSL shader code to TSL node graphs
- **Exact Colors**: Match original hex values and blending modes
- **Timing**: Preserve original animation curves and pulse rates
- **Physics**: Keep Particulate.js unchanged, only port rendering
- **Side-by-Side**: Comparison scene required for visual validation

**⚠️ WARNING**: Any deviation from original visuals must be documented and approved.

---

## Your Task

1. Read the PRD at `prd.json` (in the same directory as this file)
2. Read the progress log at `progress.txt` - check Codebase Patterns first
3. Pick the **highest priority** story where `passes: false` AND all dependencies are satisfied
4. Execute that single story:
   - Read the story file from `../planning-artifacts/stories/jellyfish/`
   - Implement ALL acceptance criteria
   - Follow ALL technical specifications
5. Validate all deliverables were created
6. If validation passes, commit ALL changes with message: `feat: [Story ID] - [Story Title]`
7. Update the PRD to set `passes: true` for the completed story
8. Append your progress to `progress.txt`

---

## Story Files Location

All story files are at:
```
../planning-artifacts/stories/jellyfish/STORY-[ID]-[name].md
```

**Story ID Format**: `JELLY-XX-YYY` (e.g., `JELLY-01-001`)

**Phases & Stories**:
- **JELLY-00** (Setup): 1 story
  - `JELLY-00-001` → `STORY-JELLY-00-001-standalone-setup.md`
- **JELLY-01** (Foundation): 5 stories
  - `JELLY-01-001` → `STORY-JELLY-01-001-webgpu-renderer.md`
  - `JELLY-01-002` → `STORY-JELLY-01-002-physics-interpolation.md`
  - `JELLY-01-003` → `STORY-JELLY-01-003-interpolated-material.md`
  - `JELLY-01-004` → `STORY-JELLY-01-004-geometry-generation.md`
  - `JELLY-01-005` → `STORY-JELLY-01-005-integration-test.md`
- **JELLY-02** (Materials): 6 stories
  - `JELLY-02-001` → `STORY-JELLY-02-001-bulb-material.md` (Bulb Node Material)
  - `JELLY-02-002` → `STORY-JELLY-02-002-tentacle-material.md`
  - `JELLY-02-003` → `STORY-JELLY-02-003-tail-material.md`
  - `JELLY-02-004` → `STORY-JELLY-02-004-gel-material.md`
  - `JELLY-02-005` → `STORY-JELLY-02-005-dust-material.md`
  - `JELLY-02-006` → `STORY-JELLY-02-006-material-integration.md`
- **JELLY-03** (Post-Processing): 6 stories
  - `JELLY-03-001` → `STORY-JELLY-03-001-post-processing.md`
  - `JELLY-03-002` → `STORY-JELLY-03-002-lens-dirt.md`
  - `JELLY-03-003` → `STORY-JELLY-03-003-vignette.md`
  - `JELLY-03-004` → `STORY-JELLY-03-004-harproom-integration.md` (VIMANA)
  - `JELLY-03-005` → `STORY-JELLY-03-005-interaction.md`
  - `JELLY-03-006` → `STORY-JELLY-03-006-audio.md`
- **JELLY-04** (Testing): 5 stories
  - `JELLY-04-001` → `STORY-JELLY-04-001-visual-regression.md`
  - `JELLY-04-002` → `STORY-JELLY-04-002-performance.md`
  - `JELLY-04-003` → `STORY-JELLY-04-003-unit-tests.md`
  - `JELLY-04-004` → `STORY-JELLY-04-004-game-integration.md` (VIMANA)
  - `JELLY-04-005` → `STORY-JELLY-04-005-documentation.md`

---

## How to Execute a Story

### 1. Read the Story File
```bash
cat ../planning-artifacts/stories/jellyfish/STORY-JELLY-XX-YYY-[name].md
```

### 2. Follow ALL Technical Specifications

**For Foundation Stories (JELLY-00, JELLY-01)**:
- Location: `apps/jellyfish-webgpu/`
- Create proper TypeScript/Vite project structure
- Use Three.js r180+ with WebGPU entry point

**For Material Stories (JELLY-02)**:
- Create TSL node-based shaders
- Port GLSL concepts to TSL syntax
- Maintain visual parity with original

**For Post-Processing (JELLY-03)**:
- Use TSL post-processing pipeline
- Custom effects as TSL nodes

**For VIMANA Integration (JELLY-03-004, JELLY-04-004)**:
- Location: `vimana/src/entities/jellyfish/`
- Work with dual-renderer architecture
- Integrate with existing VIMANA systems

### 3. File Structure

**Standalone App** (`apps/jellyfish-webgpu/`):
```
apps/jellyfish-webgpu/
├── src/
│   ├── main.ts
│   ├── App.ts
│   ├── jellyfish/
│   │   ├── JellyfishSystem.ts
│   │   ├── JellyfishGeometry.ts
│   │   ├── JellyfishRenderer.ts
│   │   ├── JellyfishInteraction.ts
│   │   ├── JellyfishAudio.ts
│   │   ├── materials/
│   │   │   ├── InterpolatedNodeMaterial.ts
│   │   │   ├── BulbNodeMaterial.ts
│   │   │   ├── TentacleNodeMaterial.ts
│   │   │   ├── TailNodeMaterial.ts
│   │   │   ├── GelNodeMaterial.ts
│   │   │   └── DustNodeMaterial.ts
│   │   └── shaders/
│   │       ├── BulbShader.ts
│   │       └── TailShader.ts
│   ├── systems/
│   │   └── physics-bridge/
│   │       ├── InterpolationSystem.ts
│   │       └── PhysicsBridge.ts
│   ├── post-processing/
│   │   ├── PostProcessingPipeline.ts
│   │   ├── LensDirtNode.ts
│   │   └── VignetteNode.ts
│   ├── scenes/
│   │   ├── TestScene.ts
│   │   └── ComparisonScene.ts
│   └── utils/
│       └── PerformanceMonitor.ts
├── package.json
├── vite.config.ts
├── tsconfig.json
└── index.html
```

**VIMANA Integration** (`vimana/src/entities/jellyfish/`):
```
vimana/src/entities/jellyfish/
├── JellyfishSystem.ts
├── JellyfishConfig.ts
├── materials/
│   └── (reuse from standalone)
└── index.ts
```

### 4. TSL Import Pattern

```typescript
// CRITICAL: Must use 'three/webgpu' entry point
import * as THREE from 'three/webgpu';

// TSL node functions
import { 
  Fn, 
  positionLocal, 
  normalLocal, 
  uniform, 
  uv,
  mix, 
  distance, 
  max, 
  min, 
  sin, 
  cos, 
  pow, 
  float, 
  vec3, 
  vec2,
  normalize, 
  dot, 
  cameraPosition, 
  timerLocal,
  MeshStandardNodeMaterial, 
  MeshPhysicalNodeMaterial,
  color,
  vec4
} from 'three/tsl';
```

### 5. WebGPU Renderer Setup

```typescript
// Always check for WebGPU support first
if (!navigator.gpu) {
  console.warn('WebGPU not supported, falling back to WebGL');
  // Fallback logic...
}

// WebGPU renderer configuration
const renderer = new THREE.WebGPURenderer({
  canvas,
  antialias: false,        // Match original
  powerPreference: 'high-performance',
  stencil: false,
  depth: true,
  alpha: true
});

// CRITICAL: Must await init()
await renderer.init();

// Configure renderer
renderer.setPixelRatio(Math.min(window.devicePixelRatio, 2));
renderer.autoClear = false;
renderer.sortObjects = false;
renderer.outputColorSpace = THREE.SRGBColorSpace;
```

### 6. Run Quality Checks

```bash
# For standalone app
cd apps/jellyfish-webgpu
npm install
npm run dev      # Verify dev server runs
npm run build    # Verify production build
npm run test     # Run tests (if available)

# For VIMANA
cd vimana
npm run typecheck
npm run build
npm run dev
```

---

## Project Context

**Project**: VIMANA - A 3D contemplative game about harmonizing with a mythical ship
**Tech Stack**: Three.js r180+, WebGPU, TSL (Three.js Shading Language), Particulate.js
**Current Epic**: EPIC-JELLY - Jellyfish WebGPU TSL Port
**Philosophy**: "Visual fidelity over raw performance - maintain the ethereal, bioluminescent aesthetic"

**Key Principles**:
1. **Physics unchanged**: Particulate.js runs at 30fps (don't modify)
2. **Interpolation required**: Bridge 30fps physics → 60fps+ rendering
3. **Visual parity**: Target ≥95% match with original WebGL
4. **Two-phase approach**: Standalone first, then VIMANA integration

**Source Locations**:
- Standalone: `apps/jellyfish-webgpu/`
- VIMANA: `vimana/src/entities/jellyfish/` (for integration stories)
- Original reference: `temp-particulate-medusae/`

**Working Directory**: `C:\Users\mehul\OneDrive\Desktop\Studio\PROJECTS\shadowczarengine`

---

## Progress Report Format

APPEND to `progress.txt` (never replace, always append):

```
## [Date/Time] - Story [ID] ([Phase])
- Story: [Story Title]
- Phase: [JELLY-00/01/02/03/04]
- Files created:
  - apps/jellyfish-webgpu/src/[path]
  - (or vimana/src/[path] for integration stories)
- Acceptance criteria validated:
  - [x] Criterion 1
  - [x] Criterion 2
  - [x] Criterion 3
- Quality checks performed:
  - [x] npm run dev (server starts)
  - [x] npm run build (no errors)
  - [x] No console errors
- **Learnings for future iterations:**
  - TSL patterns discovered
  - Gotchas encountered
  - Performance notes
  - Integration notes (for VIMANA stories)
---
```

---

## Dependency Handling

Each story has `dependsOn` in the PRD. Only work on stories where:
- All dependencies have `passes: true`
- OR dependencies are empty array `[]`

**Example Dependency Chain**:
- `JELLY-00-001` (Setup) has no dependencies → can start immediately
- `JELLY-01-001` (Renderer) depends on `JELLY-00-001` → wait for setup
- `JELLY-01-002` (Interpolation) depends on `JELLY-01-001` → wait for renderer
- `JELLY-02-001` (Bulb Material) depends on `JELLY-01-005` → wait for foundation

**Phase Dependencies**:
- JELLY-00: No dependencies (Setup)
- JELLY-01: Depends on JELLY-00 (Foundation)
- JELLY-02: Depends on JELLY-01 (Materials)
- JELLY-03: Depends on JELLY-02 (Post-Processing)
- JELLY-04: Depends on JELLY-03 (Testing)

---

## Quality Requirements

- ALL acceptance criteria from story must be satisfied
- Code must compile without TypeScript errors
- Follow existing code patterns
- TSL shaders must be valid node graphs
- WebGPU renderer properly initialized with `await`
- WebGL fallback implemented where specified
- Visual parity checked against original (for material stories)
- No broken code committed
- Proper error handling
- Debug views implemented where specified: `window.debugVimana.jellyfish.*`

---

## Stop Condition

After completing a story, check if ALL stories have `passes: true`.

**If ALL 23 stories are complete and passing**, reply with:
```
<promise>COMPLETE</promise>
```

**If there are still stories with `passes: false`**, end your response normally (another iteration will pick up the next story).

---

## Important Notes

### Critical TSL/WebGPU Requirements:
1. **Always use `three/webgpu` entry point**, NOT standard `three`
2. **Always `await renderer.init()`** - this is critical and async
3. **Check `navigator.gpu`** before attempting WebGPU
4. **TSL uses node graphs**, not GLSL strings
5. **Physics runs at 30fps** - rendering must interpolate to 60fps+

### VIMANA Integration Notes:
- VIMANA uses **dual-renderer architecture**: WebGPU (bottom) + WebGL2 (top for Visionary)
- Integration stories (JELLY-03-004, JELLY-04-004) work in `vimana/` directory
- Must respect existing VIMANA patterns from `epic-004-webgpu/`

### Performance Targets:
- Desktop: 60fps minimum
- Mobile: 30fps minimum
- ~2000 particles for soft-body simulation
- Instancing for dust particles

### Visual Parity Checklist:
- [ ] Bioluminescent glow on bulb
- [ ] Organic pulsing animation
- [ ] Tentacle distance-based fade
- [ ] Gel rim lighting
- [ ] Atmospheric dust particles
- [ ] Bloom post-processing
- [ ] Lens dirt on interaction
- [ ] Vignette edge darkening

---

## Skills to Reference

Use the project-specific skills when making technical decisions:
- `C:\Users\mehul\OneDrive\Desktop\Studio\PROJECTS\shadowczarengine\vimana\.claude\skills\3d-graphics` - WebGPU fundamentals, Node materials
- `C:\Users\mehul\OneDrive\Desktop\Studio\PROJECTS\shadowczarengine\vimana\.claude\skills\three-best-practices` - TSL reference, optimization
- `C:\Users\mehul\OneDrive\Desktop\Studio\PROJECTS\shadowczarengine\vimana\.claude\skills\webgpu-threejs-tsl` - TSL syntax, compute shaders

---

## Emergency Contacts

If stuck on TSL implementation:
1. Check `epic-004-webgpu/` for existing TSL patterns
2. Reference Three.js TSL examples: `three.js/examples/?q=webgpu`
3. Review `temp-particulate-medusae/` for original WebGL implementation

---

**Last Updated**: 2026-02-02
**Epic**: EPIC-JELLY - Jellyfish WebGPU TSL Port
**Total Stories**: 23 | **Total Points**: 120 | **Duration**: 25 days
