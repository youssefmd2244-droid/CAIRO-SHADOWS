# Free VFX & Motion Graphics Collection

A curated, legal-first collection of free tools for glow, energy beams, particles, motion blur, compositing, 2D character animation and 3D motion design.

> Important: these are not all interchangeable plugins. Some are host plugins, some are standalone applications, and some are built-in features. Check the current release, host version, operating system and licence before installing. This catalogue does not mean the binaries have been installed in the cloud studio.

## 1. After Effects / Premiere plugins and scripts

| Tool | What it adds | Host / notes | Official source |
|---|---|---|---|
| zzzFX | Ambient-light glow, cast/long shadows, chroma key, repeater, stroke, sprite-sheet and other effects | AE/Premiere and OpenFX builds; open source GPL-3.0-or-later. Building from source requires Rust; use the upstream build instructions. | https://github.com/zzzEffects/zzzFX |
| Duik Ángela | 2D character rigging, bones, IK, controllers, spring/wiggle/swing and camera helpers | After Effects script/toolset; free software under GPL. | https://duik.org/guide/Angela-pre/ |
| Saber | Energy beams, neon outlines and sci-fi glow looks | Free After Effects plugin from Video Copilot; download only from the publisher. | https://www.videocopilot.net/ |
| Effects Town | Experimental/open-source stylized effects such as electric-field diagrams and watercolor textures | AE/Premiere and OpenFX direction; publisher currently documents Windows x86_64 support. Check each effect's current availability. | https://www.effects.town/ |

## 2. OpenFX hosts and compositing

| Tool | Best use | Official source |
|---|---|---|
| Natron | Node compositing, keying, roto/paint, tracking, stabilization and OpenFX plugins | https://natrongithub.github.io/ |
| zzzFX OpenFX build | Shared effects inside compatible OpenFX hosts such as Natron and DaVinci Resolve; verify host/version compatibility | https://github.com/zzzEffects/zzzFX |
| G'MIC | Large image-processing and stylization filter collection; check the relevant host integration/build | https://gmic.eu/ |

Natron is a standalone compositor, not an After Effects plugin. Its OpenFX support lets compatible plugins run inside it; it does not guarantee every commercial OFX plugin will work.

## 3. Blender: 3D motion, particles and motion blur

| Built-in capability | Use |
|---|---|
| Geometry Nodes | Procedural graphics, instancing, particle-like systems, abstract motion and repeatable setups |
| Particle Systems / simulations | Emitters, trails and physical motion; choose the appropriate current Blender workflow |
| Eevee / Cycles | Real-time or path-traced rendering |
| Motion Blur | Render motion blur from animated 3D objects and cameras |
| Compositor | Glow/bloom-style finishing, glare, color and image compositing |
| Tracking | Camera/object tracking and integration with footage |

Official download and documentation: https://www.blender.org/ and https://docs.blender.org/

Blender's render motion blur is not a drop-in replacement for a post-production optical-flow plugin such as RSMB on already-rendered footage.

## 4. Editing, 2D animation and finishing

- Kdenlive — free/open-source timeline editor: https://kdenlive.org/
- OpenToonz — 2D animation production: https://opentoonz.github.io/
- Synfig — vector and cut-out tween animation: https://www.synfig.org/
- Krita — drawing and frame-by-frame animation: https://krita.org/
- FFmpeg — encode, transcode, trim, mux and audio/video finishing: https://ffmpeg.org/

## 5. Practical free substitutes by look

| Desired look | Start with | Limitation |
|---|---|---|
| Saber-like energy / neon beam | Video Copilot Saber (free) or build a beam with Blender curves/materials and glow in compositor | Blender setup is a workflow, not the same AE one-click plugin |
| Deep Glow-like bloom | zzzFX Ambient Light; Blender compositor glare; Natron/OpenFX glow options | Different algorithms and controls; do not assume identical output |
| Plexus-like lines / particles | Blender Geometry Nodes, particles and curves | Procedural setup takes more work than a dedicated AE plugin |
| RSMB-like motion blur | Blender render Motion Blur for 3D; use host-native blur or optical-flow tools for existing footage | No verified exact free drop-in RSMB replacement is listed here |
| Character rigging | Duik Ángela for AE; Blender armatures for 3D | Different 2D/3D workflows |
| Keying / roto / tracking | Natron; Blender tracking for 3D integration | Tool quality and workflow vary by footage |

## 6. Recommended starter bundle

For a mostly-free production pipeline, start with:
1. **Blender** — 3D, procedural motion, particles and render motion blur.
2. **Natron** — compositing, keying, roto and tracking.
3. **zzzFX** — extra effects in compatible AE/Premiere/OpenFX hosts.
4. **Duik Ángela** — 2D character rigging in After Effects.
5. **Saber** — free energy-beam effects in After Effects.
6. **Kdenlive + FFmpeg** — editing and final delivery.

## Installation and safety notes

- Download from the official project/publisher links above, not re-upload sites or repackaged installers.
- Do not commit plugin binaries, installers, activation data or licence files to this repository.
- Read the licence and third-party notices before commercial use or redistribution.
- Confirm the exact application version, operating system, CPU architecture and plugin format (AE, Premiere, OFX) before installing.
- This repository currently stores the catalogue and integration notes only. It does not claim that these desktop applications or plugin binaries are installed or tested in the cloud runtime.
