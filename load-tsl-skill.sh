#!/bin/bash
# Helper script to load webgpu-tsl skill for epic-jelly stories
# This loads the skill and provides guidance for TSL implementation

SKILL_DIR="$HOME/.config/opencode/skills/webgpu-threejs-tsl"

if [ ! -d "$SKILL_DIR" ]; then
    echo "⚠️  webgpu-threejs-tsl skill not found at $SKILL_DIR"
    echo "Install with: opencode skills add webgpu-threejs-tsl"
    exit 1
fi

echo "Loading webgpu-threejs-tsl skill..."
echo ""
echo "Key references:"
echo "  - docs/core-concepts.md       - Types, operators, uniforms"
echo "  - docs/materials.md           - Node materials"
echo "  - docs/post-processing.md     - Effects pipeline"
echo "  - examples/                   - Working examples"
echo "  - REFERENCE.md                - Quick reference"
echo ""
echo "For EPIC-JELLY implementation:"
echo "  ✓ Use TSL for all shaders (bulb, tentacles, tail, gel, dust)"
echo "  ✓ Import: import * as THREE from 'three/webgpu'"
echo "  ✓ Always await renderer.init()"
echo "  ✓ Use Fn() for custom shader functions"
echo "  ✓ Reference examples/custom-material.js for material patterns"
echo ""

# Display skill contents if requested
if [ "$1" == "--list" ]; then
    echo "Skill contents:"
    find "$SKILL_DIR" -type f -name "*.md" -o -name "*.js" | head -20
fi

if [ "$1" == "--reference" ]; then
    if [ -f "$SKILL_DIR/REFERENCE.md" ]; then
        cat "$SKILL_DIR/REFERENCE.md"
    else
        echo "REFERENCE.md not found"
    fi
fi
