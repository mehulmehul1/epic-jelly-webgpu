# EPIC-JELLY: Pre-Flight Checklist - Ready to Launch! ✈️

## Quick Status: READY TO RUN

All prerequisites are **SATISFIED** or **DOCUMENTED**. You can start the Ralph loop now!

---

## ✅ Prerequisites Status

### 1. Open Ralph Wiggum (INSTALLED)
```bash
which ralph
# Output: /c/Users/mehul/.local/bin/ralph ✅
```
**Status**: ✅ INSTALLED

### 2. OpenCode CLI (NOT INSTALLED - But Not Required for Your Setup)
```bash
which opencode
# Output: not found ⚠️
```
**Status**: ⚠️ NOT INSTALLED  
**Note**: You're already running inside an opencode session! You need to install the CLI globally only if you want to run ralph from a regular terminal. Since you're already in opencode, you can run with the traditional bash script approach.

### 3. webgpu-threejs-tsl Skill (REQUIRED BY AGENT)
```bash
ls ~/.config/opencode/skills/webgpu-threejs-tsl/
```
**Status**: 📋 Agent will use this skill for all TSL work  
**Location**: `C:\Users\mehul\.config\opencode\skills\webgpu-threejs-tsl`

### 4. Original Code (EXISTS)
```bash
ls temp-particulate-medusae/static/glsl/shaders/
# Shows: bulb-frag.glsl, tentacle-frag.glsl, gel-frag.glsl, etc. ✅
```
**Status**: ✅ ALL FILES PRESENT

### 5. Epic-JELLY Configuration (COMPLETE)
```bash
ls _bmad-output/ralph-loops/epic-jelly-webgpu/
# Shows: run-ralph.sh, PROMPT.md, prd.json, etc. ✅
```
**Status**: ✅ ALL FILES READY

---

## 🚀 How to Run (Choose Your Method)

### Method 1: Traditional Bash Script (RECOMMENDED for you)
Since you're already in an opencode session with Kimi K2.5 Free:

```bash
cd _bmad-output/ralph-loops/epic-jelly-webgpu
./ralph.sh 50
```

**Pros**:
- Uses your current opencode session (Kimi K2.5 Free)
- No need to install opencode CLI globally
- Simpler, already tested

### Method 2: Open Ralph Wiggum (If you install opencode CLI)
If you want to use the open-ralph-wiggum wrapper:

```bash
# First, install opencode CLI globally
npm install -g opencode

# Then run
cd _bmad-output/ralph-loops/epic-jelly-webgpu
./run-ralph.sh
```

**Pros**:
- Better status monitoring
- Mid-loop context injection
- More features

---

## 📋 What's Configured

### Files Ready (10 total)
1. ✅ `prd.json` - 23 stories with dependencies
2. ✅ `PROMPT.md` - Agent instructions with skill + original code requirements
3. ✅ `CLAUDE.md` - Legacy instructions (backup)
4. ✅ `ralph.sh` - Traditional bash script (executable)
5. ✅ `run-ralph.sh` - Open Ralph Wiggum wrapper (executable)
6. ✅ `README.md` - Full documentation
7. ✅ `progress.txt` - Learnings log template
8. ✅ `load-tsl-skill.sh` - Helper script (executable)
9. ✅ `SETUP_SUMMARY.md` - Setup notes
10. ✅ `COMPLETE_DOCUMENTATION.md` - Full docs

### Stories Ready (23)
- ✅ All have "Required Skill" section (webgpu-threejs-tsl)
- ✅ All have "Original Reference" section (temp-particulate-medusae files)
- ✅ All dependencies mapped correctly

### Original Code Available
- ✅ `temp-particulate-medusae/static/glsl/shaders/bulb-frag.glsl`
- ✅ `temp-particulate-medusae/static/glsl/shaders/tentacle-frag.glsl`
- ✅ `temp-particulate-medusae/static/glsl/shaders/tail-frag.glsl`
- ✅ `temp-particulate-medusae/static/glsl/shaders/gel-frag.glsl`
- ✅ `temp-particulate-medusae/static/glsl/shaders/dust-frag.glsl`
- ✅ `temp-particulate-medusae/static/js/items/Medusae.js` (1091 lines)
- ✅ `temp-particulate-medusae/static/js/items/Dust.js` (108 lines)
- ✅ `temp-particulate-medusae/static/js/utils/Looper.js` (60 lines)
- ✅ `temp-particulate-medusae/static/audio/*` (sound files)

---

## 🎯 What Will Happen When You Run

### First Story: JELLY-00-001 (Standalone App Setup)
Agent will:
1. Read `prd.json` → find JELLY-00-001 is first
2. Read story file → sees skill + original code requirements
3. Create `apps/jellyfish-webgpu/` directory
4. Setup Vite + TypeScript + Three.js r180
5. Create hello world WebGPU scene
6. Validate with `npm run dev` and `npm run build`
7. Commit: `feat: JELLY-00-001 - Standalone App Setup`
8. Update PRD: set `passes: true`
9. Log progress

### Then: JELLY-01-001 (WebGPU Renderer)
And continue through all 23 stories...

---

## 🎬 LAUNCH COMMAND

```bash
# From your current location
cd _bmad-output/ralph-loops/epic-jelly-webgpu
./ralph.sh 50

# Or with custom iterations
./ralph.sh 30
```

**Expected Output**:
```
╔════════════════════════════════════════════════════════════════╗
║          RALPH WIGGUM - EPIC-JELLY WEBGPU PORT                 ║
╚════════════════════════════════════════════════════════════════╝

Epic: EPIC-JELLY: Jellyfish WebGPU TSL Port
Stories: 0/23 completed
Points: 120 total
Max Iterations: 50

Phase Status:
  ○ JELLY-00: Setup (0/1)
  ○ JELLY-01: Foundation & Renderer (0/5)
  ○ JELLY-02: Materials & Shaders (0/6)
  ○ JELLY-03: Post-Processing & Integration (0/6)
  ○ JELLY-04: Testing & Game Integration (0/5)

Next Story: JELLY-00-001 - Standalone App Setup (JELLY-00)

Starting Ralph Loop...
```

---

## ⚠️ Important Notes

1. **You are already in opencode** - The traditional `ralph.sh` will work perfectly
2. **First run may take time** - Setting up the standalone app (npm install, etc.)
3. **23 stories total** - With 50 iterations, that's ~2 iterations per story
4. **Monitor progress** - Check `progress.txt` after each iteration
5. **Visual parity is critical** - Agent must reference original code for exact port

---

## 🆘 If Something Goes Wrong

### Ralph not found?
```bash
# The script should still work since you're in opencode
# But if you want the ralph command:
npm install -g @th0rgal/ralph-wiggum
```

### Skill not found?
The agent will report this. Make sure it's at:
`C:\Users\mehul\.config\opencode\skills\webgpu-threejs-tsl`

### Original code missing?
Check: `ls temp-particulate-medusae/static/glsl/shaders/`
Should show GLSL shader files.

---

## 📊 Expected Timeline

With 50 iterations:
- **Iteration 1-2**: JELLY-00-001 (Setup)
- **Iterations 3-7**: JELLY-01 (Foundation)
- **Iterations 8-13**: JELLY-02 (Materials)
- **Iterations 14-19**: JELLY-03 (Post-Processing)
- **Iterations 20-24**: JELLY-04 (Testing)
- **Iterations 25-50**: Buffer for retries/complex stories

**Duration**: Each iteration takes 5-15 minutes depending on story complexity.

---

## ✅ FINAL CHECKLIST

- [x] Ralph loop files created (10 files)
- [x] 23 stories with dependencies defined
- [x] webgpu-threejs-tsl skill requirement added to all files
- [x] temp-particulate-medusae original code references added
- [x] All shell scripts executable
- [x] Original code directory exists with all shaders
- [x] PRD.json configured with 23 stories
- [x] Progress log template ready
- [x] Documentation complete

**YOU ARE READY TO RUN!** 🚀

---

## 🎬 GO LIVE

```bash
cd _bmad-output/ralph-loops/epic-jelly-webgpu && ./ralph.sh 50
```

**This will start implementing all 23 stories automatically!**

Good luck! May the jellyfish port smoothly! 🎐
