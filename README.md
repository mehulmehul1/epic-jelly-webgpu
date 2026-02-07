# EPIC-JELLY Ralph Loop - Jellyfish WebGPU TSL Port

**Epic**: EPIC-JELLY - Jellyfish WebGPU TSL Port  
**Total Stories**: 23  
**Total Points**: 120  
**Estimated Duration**: 25 days  
**Branch**: `ralph/epic-jelly-webgpu-port`

**Powered by**: [Open Ralph Wiggum](https://github.com/Th0rgal/open-ralph-wiggum) + OpenCode + Kimi K2.5 Free

---

## Overview

This Ralph loop implements the complete port of the Medusae soft-body jellyfish simulation from legacy WebGL (Three.js r72) to modern WebGPU TSL (Three.js r180).

### Two-Phase Approach
1. **Phase 1**: Standalone app (`apps/jellyfish-webgpu/`) for independent development
2. **Phase 2**: Integration into VIMANA (`vimana/src/entities/jellyfish/`)

### Success Criteria
- ✅ Visual parity ≥95% match with original WebGL version

## Original Code Reference (CRITICAL)

**This is a PORT, NOT a rewrite.** All implementation must reference the original WebGL codebase.

### Source Location
```
temp-particulate-medusae/
```

### Reference File Tree
```
temp-particulate-medusae/
├── static/
│   ├── js/
│   │   ├── items/
│   │   │   ├── Medusae.js          (1091 lines - MAIN CLASS)
│   │   │   ├── Dust.js             (108 lines - particles)
│   │   │   └── Looper.js           (60 lines - interpolation)
│   │   └── shaders/
│   │       ├── bulb-frag.glsl      (55 lines)
│   │       ├── tentacle-frag.glsl  (11 lines)
│   │       ├── gel-frag.glsl       (16 lines)
│   │       └── tail-vert.glsl      (~40 lines)
```

### Port Requirements
| Aspect | Original | Target |
|--------|----------|--------|
| **Shaders** | GLSL strings | TSL node graphs |
| **Materials** | ShaderMaterial | NodeMaterial |
| **Renderer** | WebGLRenderer | WebGPURenderer |
| **Physics** | Particulate.js | Particulate.js (unchanged) |
| **Timing** | 30fps physics | Interpolated 60fps+ |

### Key Technologies (Prerequisites)
- **TSL (Three.js Shading Language)**: For node-based shaders
- **WebGPU Renderer**: Modern graphics API
- **Particulate.js**: CPU physics (unchanged from original)
- **Physics Interpolation**: Bridge 30fps physics → 60fps+ rendering

**⚠️ CRITICAL**: This is a 1-to-1 port requiring 95%+ visual parity. Side-by-side comparison required.
- ✅ Physics interpolation works smoothly at 60fps+
- ✅ All materials (bulb, tentacles, tail, gel) ported to TSL
- ✅ Post-processing pipeline (bloom, lens dirt, vignette) functional
- ✅ Integrates seamlessly with VIMANA's dual-renderer architecture
- ✅ Mouse interaction (nudge physics) works correctly
- ✅ Audio synchronization preserved
- ✅ Performance: 60fps on desktop, 30fps on mobile

---

## Epic Breakdown

| Phase | Title | Points | Stories | Status |
|-------|-------|--------|---------|--------|
| **JELLY-00** | Setup | 3 | 1 | ○ Not Started |
| **JELLY-01** | Foundation & Renderer | 30 | 5 | ○ Not Started |
| **JELLY-02** | Materials & Shaders | 40 | 6 | ○ Not Started |
| **JELLY-03** | Post-Processing & Integration | 25 | 6 | ○ Not Started |
| **JELLY-04** | Testing & Game Integration | 25 | 5 | ○ Not Started |

---

## Prerequisites

### Required
- [open-ralph-wiggum](https://github.com/Th0rgal/open-ralph-wiggum) installed
- [opencode](https://opencode.ai) CLI installed
- **webgpu-threejs-tsl skill** (MANDATORY - used by agent for all TSL implementations)
- Bun runtime (optional, for local builds)

### Skill Setup (CRITICAL)
The agent MUST use the `webgpu-threejs-tsl` skill for all TSL/WebGPU work:
```
C:\Users\mehul\.config\opencode\skills\webgpu-threejs-tsl
```

**Key skill files the agent will reference**:
- `docs/core-concepts.md` - TSL fundamentals
- `docs/materials.md` - Node material patterns
- `docs/post-processing.md` - Effects pipeline
- `examples/custom-material.js` - Shader examples
- `REFERENCE.md` - Quick reference

### Installation

```bash
# Install open-ralph-wiggum globally
npm install -g @th0rgal/ralph-wiggum

# Install opencode CLI globally
npm install -g opencode

# Install Bun (optional)
curl -fsSL https://bun.sh/install | bash
```

## Running the Ralph Loop

### Using the Wrapper Script (Recommended)

```bash
# From the epic-jelly-webgpu directory
cd _bmad-output/ralph-loops/epic-jelly-webgpu
./run-ralph.sh

# Or with custom iterations
./run-ralph.sh 30

# Check status from another terminal
./run-ralph.sh --status

# Add context hint while running
./run-ralph.sh --add-context "Focus on the physics interpolation"
```

### Using ralph Command Directly

```bash
# From project root
ralph --file _bmad-output/ralph-loops/epic-jelly-webgpu/PROMPT.md \
  --agent opencode \
  --model opencode/kimi-k2.5-free \
  --max-iterations 50 \
  --completion-promise COMPLETE

# With tasks mode
ralph --file _bmad-output/ralph-loops/epic-jelly-webgpu/PROMPT.md \
  --agent opencode \
  --model opencode/kimi-k2.5-free \
  --tasks \
  --max-iterations 50
```

---

## Story Reference

### Phase 0: Setup (1 story, 3 points)
| ID | Title | Location | Dependencies |
|----|-------|----------|--------------|
| JELLY-00-001 | Standalone App Setup | apps/jellyfish-webgpu/ | None |

### Phase 1: Foundation & Renderer (5 stories, 30 points)
| ID | Title | Location | Dependencies |
|----|-------|----------|--------------|
| JELLY-01-001 | WebGPU Renderer Setup | apps/jellyfish-webgpu/ | JELLY-00-001 |
| JELLY-01-002 | Physics Interpolation System | apps/jellyfish-webgpu/ | JELLY-01-001 |
| JELLY-01-003 | Interpolated Node Material Base | apps/jellyfish-webgpu/ | JELLY-01-002 |
| JELLY-01-004 | Basic Jellyfish Geometry | apps/jellyfish-webgpu/ | JELLY-01-003 |
| JELLY-01-005 | Integration Test - Basic Render | apps/jellyfish-webgpu/ | JELLY-01-004 |

### Phase 2: Materials & Shaders (6 stories, 40 points)
| ID | Title | Location | Dependencies |
|----|-------|----------|--------------|
| JELLY-02-001 | Bulb Node Material | apps/jellyfish-webgpu/ | JELLY-01-005 |
| JELLY-02-002 | Tentacle Node Material | apps/jellyfish-webgpu/ | JELLY-02-001 |
| JELLY-02-003 | Tail Node Material | apps/jellyfish-webgpu/ | JELLY-02-002 |
| JELLY-02-004 | Gel Node Material | apps/jellyfish-webgpu/ | JELLY-02-003 |
| JELLY-02-005 | Dust Node Material | apps/jellyfish-webgpu/ | JELLY-02-004 |
| JELLY-02-006 | Material Integration & Visual Testing | apps/jellyfish-webgpu/ | JELLY-02-005 |

### Phase 3: Post-Processing & Integration (6 stories, 25 points)
| ID | Title | Location | Dependencies |
|----|-------|----------|--------------|
| JELLY-03-001 | TSL Post-Processing Pipeline | apps/jellyfish-webgpu/ | JELLY-02-006 |
| JELLY-03-002 | Custom Lens Dirt Effect | apps/jellyfish-webgpu/ | JELLY-03-001 |
| JELLY-03-003 | Vignette Effect | apps/jellyfish-webgpu/ | JELLY-03-002 |
| JELLY-03-004 | Scene Integration - HarpRoom | vimana/ | JELLY-03-003 |
| JELLY-03-005 | Mouse Interaction System | apps/jellyfish-webgpu/ | JELLY-03-004 |
| JELLY-03-006 | Audio Integration | apps/jellyfish-webgpu/ | JELLY-03-005 |

### Phase 4: Testing & Game Integration (5 stories, 25 points)
| ID | Title | Location | Dependencies |
|----|-------|----------|--------------|
| JELLY-04-001 | Visual Regression Testing | apps/jellyfish-webgpu/ | JELLY-03-006 |
| JELLY-04-002 | Performance Profiling & Optimization | apps/jellyfish-webgpu/ | JELLY-04-001 |
| JELLY-04-003 | Unit & Integration Tests | apps/jellyfish-webgpu/ | JELLY-04-002 |
| JELLY-04-004 | Game Integration - Level Ready | vimana/ | JELLY-04-003 |
| JELLY-04-005 | Documentation & Handoff | docs/ | JELLY-04-004 |

---

## Files in this Loop

| File | Purpose |
|------|---------|
| `run-ralph.sh` | **Main wrapper script** - calls ralph with correct parameters |
| `PROMPT.md` | Prompt file for ralph --file command |
| `prd.json` | Product requirements with all 23 stories |
| `progress.txt` | Learnings log and implementation history |
| `CLAUDE.md` | Legacy agent instructions (kept for reference) |
| `README.md` | This file |

---

## Architecture

```
┌─────────────────────────────────────────────────────────────────────────┐
│                    JELLYFISH WEBGPU TSL ARCHITECTURE                    │
├─────────────────────────────────────────────────────────────────────────┤
│                                                                         │
│  LEGACY (WebGL)                    TARGET (WebGPU TSL)                  │
│  ┌──────────────────┐            ┌──────────────────┐                  │
│  │ Three.js r72     │            │ Three.js r180    │                  │
│  │ GLSL Shaders     │───────────→│ TSL Node Graphs  │                  │
│  │ ShaderMaterial   │            │ NodeMaterials    │                  │
│  └──────────────────┘            └──────────────────┘                  │
│                                                                         │
│  PHYSICS (Unchanged)              RENDERING (WebGPU)                    │
│  ┌──────────────────┐            ┌──────────────────┐                  │
│  │ Particulate.js   │            │ WebGPURenderer   │                  │
│  │ CPU Physics      │───────────→│ TSL Materials    │                  │
│  │ ~2000 particles  │            │ Interpolated Pos │                  │
│  └──────────────────┘            └──────────────────┘                  │
│                                                                         │
│  STANDALONE APP                    VIMANA INTEGRATION                    │
│  ┌──────────────────┐            ┌──────────────────┐                  │
│  │ apps/jellyfish/  │            │ vimana/src/      │                  │
│  │ Fast iteration   │───────────→│ Game entity      │                  │
│  └──────────────────┘            └──────────────────┘                  │
│                                                                         │
└─────────────────────────────────────────────────────────────────────────┘
```

---

## Technical Stack

- **Framework**: Three.js r180+
- **Renderer**: WebGPU with WebGL fallback
- **Shading**: TSL (Three.js Shading Language)
- **Physics**: Particulate.js (unchanged)
- **Build**: Vite
- **Testing**: Vitest + Playwright
- **Integration**: VIMANA dual-renderer

---

## Key Technologies to Use

### TSL Import Pattern
```typescript
import * as THREE from 'three/webgpu';
import { Fn, positionLocal, uniform, uv, color, vec3, timerLocal } from 'three/tsl';
```

### WebGPU Renderer Setup
```typescript
const renderer = new THREE.WebGPURenderer({ antialias: true });
await renderer.init(); // CRITICAL: Must await!
renderer.setPixelRatio(Math.min(window.devicePixelRatio, 2));
```

### Physics Interpolation
```typescript
// Bridge 30fps physics → 60fps+ rendering
const interpolatedPosition = mix(
  previousPosition,
  currentPosition,
  interpolationFactor
);
```

---

## Dependencies

### Required
- WebGPU-capable browser (Chrome 113+, Edge 113+)
- Three.js r180+ with WebGPU support
- VIMANA dual-renderer architecture (for integration stories)
- Particulate.js physics system (unchanged)

### Blocked By
- None - can start immediately

### Blocking
- Level Design: Jellyfish level design waits for completion
- Audio Integration: Full level audio waits for completion

---

## Stop Condition

Ralph exits when it sees:
```
<promise>COMPLETE</promise>
```

The agent outputs this when ALL 23 stories in `prd.json` have `passes: true`.

---

## Progress Tracking

Check `progress.txt` for:
- Implementation log by date
- Codebase patterns discovered
- TSL gotchas and solutions
- Performance optimization notes
- VIMANA integration notes

---

## How It Works

1. **ralph** reads `PROMPT.md` and sends it to **OpenCode**
2. **OpenCode** (with **Kimi K2.5 Free** model) reads `prd.json`
3. Agent picks the next incomplete story with satisfied dependencies
4. Agent reads the story file and implements all acceptance criteria
5. Agent validates, commits, updates PRD, and logs progress
6. **ralph** checks output for `<promise>COMPLETE</promise>`
7. If found, loop exits successfully
8. If not found, loop repeats with same prompt (agent sees previous work)

## Command Reference

### run-ralph.sh Commands

| Command | Description |
|---------|-------------|
| `./run-ralph.sh` | Start loop (50 iterations default) |
| `./run-ralph.sh 30` | Start with 30 iterations |
| `./run-ralph.sh --status` | Check status from another terminal |
| `./run-ralph.sh --list-tasks` | List pending tasks |
| `./run-ralph.sh --add-context "hint"` | Add context for next iteration |
| `./run-ralph.sh --clear-context` | Clear pending context |

### Direct ralph Commands

```bash
# Basic run
ralph --file PROMPT.md --agent opencode --model opencode/kimi-k2.5-free --max-iterations 50

# With tasks mode
ralph --file PROMPT.md --agent opencode --model opencode/kimi-k2.5-free --tasks --max-iterations 50

# Check status
ralph --status

# Add context
ralph --add-context "Focus on the bulb material"
```

---

## Troubleshooting

### "ralph: command not found"
```bash
npm install -g @th0rgal/ralph-wiggum
```

### "opencode: command not found"
```bash
npm install -g opencode
```

### Check OpenCode models
```bash
opencode models list
```

### Loop running forever
Always set `--max-iterations` as safety net (default is 50).

### Connection to OpenCode fails
- Check your OpenCode configuration
- Verify Kimi K2.5 Free model is available
- Try running `opencode --version` to verify installation

---

## References

- [Master Epic](../planning-artifacts/epics/EPIC-JELLY-master.md)
- [Epic Index](../planning-artifacts/epics/INDEX.md)
- [Original Medusae Code](../../../temp-particulate-medusae/)
- [VIMANA WebGPU Architecture](../planning-artifacts/webgpu-migration-architecture.md)
- [Three.js TSL Wiki](https://github.com/mrdoob/three.js/wiki/Three.js-Shading-Language)
- [Open Ralph Wiggum Docs](https://github.com/Th0rgal/open-ralph-wiggum)

---

🆕 **Ready for Implementation**

**Created**: 2026-02-02  
**Maintained By**: Development Team  
**Tool**: Open Ralph Wiggum v1.1.0  
**Agent**: OpenCode + Kimi K2.5 Free
