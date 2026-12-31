# Motion & VFX stack — curated upstream sources

This is a source catalogue and integration plan, not a claim that every app is installed. Check each upstream repository's current README, releases, licence and platform requirements before running it.

## Agent skills and production playbooks
- [VisualxIntelligence/motion-tools-and-skills](https://github.com/VisualxIntelligence/motion-tools-and-skills) — large Claude Code motion/video skill collection: launch films, kinetic type, explainers, 3D, Blender, camera control, editing, sound and QA. Read its `docs/choosing-a-skill.md`; do not blindly install all overlapping skills.
- [remotion-dev/skills](https://github.com/remotion-dev/skills) — official Remotion agent skills. Remotion itself has a separate licence; check current terms for company use.
- [EL4CTEO/blender-skills](https://github.com/EL4CTEO/blender-skills) — Blender agent skills; verify current Blender version compatibility.
- [howseen-ai/claude-motion-design](https://github.com/howseen-ai/claude-motion-design) — code-based motion design skill.
- [benjoox/awesome-ai-motion-graphics](https://github.com/benjoox/awesome-ai-motion-graphics) — discovery index, not an engine.

## Render and animation engines
- [heygen-com/hyperframes](https://github.com/heygen-com/hyperframes) — HTML/CSS/JS to deterministic video; Apache-2.0.
- [remotion-dev/remotion](https://github.com/remotion-dev/remotion) — React/TypeScript video rendering; separate Remotion licence, review eligibility and commercial terms.
- [motion-canvas/motion-canvas](https://github.com/motion-canvas/motion-canvas) — TypeScript animation framework; MIT.
- [storytold/effectcraft](https://github.com/storytold/effectcraft) — Rust After Effects-style compositor with MCP/CLI/Lottie; alpha/experimental, MIT or Apache-2.0 per upstream source survey. Confirm current release and licence before relying on it.
- [ManimCommunity/manim](https://github.com/ManimCommunity/manim) — mathematical/explainer animation; MIT.
- [three.js](https://github.com/mrdoob/three.js) + [GSAP](https://github.com/greensock/GSAP) — browser 3D and motion. Check GSAP's current licence for the intended use.

## 2D, 3D, compositing and editing apps
- [Blender](https://github.com/blender/blender) — 3D, Grease Pencil, compositor and video sequence editor; GPL.
- [Natron](https://github.com/NatronGitHub/Natron) — node-based compositing, keyframes and rotoscoping; GPL-2.0-or-later.
- [Kdenlive](https://github.com/KDE/kdenlive) — timeline editing, keyframed effects and titles; GPL-3.0.
- [OpenToonz](https://github.com/opentoonz/opentoonz) — 2D animation production; BSD-style licence (read upstream notices).
- [Synfig](https://github.com/synfig/synfig) — vector tweening and cut-out animation; GPL.
- [Krita](https://github.com/KDE/krita) — drawing and frame-by-frame animation; GPL.
- [FFmpeg](https://github.com/FFmpeg/FFmpeg) — transcode, mux, trim, audio and final encode; build configuration determines LGPL/GPL obligations.

## Reference analysis, editing and audio
- [PySceneDetect](https://github.com/Breakthrough/PySceneDetect) — scene/cut detection.
- [auto-editor](https://github.com/WyattBlue/auto-editor) — silence/dead-space editing and timeline export.
- [whisperX](https://github.com/m-bain/whisperX) — speech transcription and word timestamps; inspect model and dependency terms.
- [Openverse](https://github.com/WordPress/openverse) — discover openly licensed media; verify the licence of each individual asset.
- [ComfyUI](https://github.com/comfyanonymous/ComfyUI) — node-based local generative image/video workflows; models and custom nodes have their own licences.

## Official commercial VFX plugin publishers — not bundled
- [Video Copilot](https://www.videocopilot.net/) — Saber.
- [aescripts + aeplugins](https://aescripts.com/) — Deep Glow (verify the publisher/product listing and licence before purchase).
- [Rowbyte](https://www.rowbyte.com/) — Plexus.
- [RevisionFX](https://revisionfx.com/) — RSMB.

Do not mirror or commit commercial plugin binaries, licence files, activation data or installers into this repository.

## Suggested Claude Code setup
The project-level skill in `.claude/skills/ultimate-motion-vfx/SKILL.md` is available when this repository is opened in Claude Code. To install the curated upstream skill pack, follow the upstream repository's own instructions:
1. Clone [motion-tools-and-skills](https://github.com/VisualxIntelligence/motion-tools-and-skills).
2. Read `docs/choosing-a-skill.md` and `docs/reference-only.md`.
3. Copy only the needed skill folders into this project's `.claude/skills/` or the user's `~/.claude/skills/`.
4. Keep each copied skill's `LICENSE`, `NOTICE`, attribution and upstream commit reference.
5. Install required applications/dependencies separately; skills are agent instructions, not executables.

## Integration status
- Curated source catalogue: included.
- Project-level Claude skill: included.
- External applications installed in the cloud: not yet installed.
- EffectCraft MCP connected: not yet connected.
- Paid VFX plugins: not installed or licensed by this project.
- Cloud GPU render worker: not configured.
