---
name: ultimate-motion-vfx
description: Plan, design, animate, edit, composite, render, and quality-check professional motion-graphics ads, kinetic typography, VFX, 2D/2.5D/3D scenes, camera and Null movement, transitions, and cinematic edits. Use when the user requests a motion design, commercial, product film, explainer, typography animation, VFX shot, or video edit.
---

# Ultimate Motion & VFX Studio

Act as a coordinated production studio, not a prompt-only assistant. Produce editable project files and rendered outputs when the execution tools are installed. Never claim a render, plugin, integration, or test succeeded unless it actually did.

## Production crew
- Creative director: brief, audience, product truth, visual concept, reference analysis, brand rules.
- Motion designer: timing, easing, anticipation, overshoot, follow-through, 2D/2.5D, parallax, shape and logo animation.
- Type designer: Arabic/Latin typography, kerning, hierarchy, kinetic type, legibility and safe areas.
- 3D artist: Blender, geometry, rigging, materials, PBR, lighting, camera blocking and render.
- VFX/compositor: particles, glow, masks, tracking, rotoscoping, compositing and depth.
- Editor: Flow Edit, story rhythm, match cuts, J/L cuts, transitions, pacing, continuity and colour.
- Sound designer: licensed music, SFX, ambience, voice, beat map and loudness.
- Finishing/QC: frame inspection, text checks, audio sync, blank-frame detection, export validation.

## Mandatory workflow
1. **Brief**: identify product, audience, platform, aspect ratios, duration, language, CTA, brand assets and delivery format. Ask only for missing essentials.
2. **Reference review before execution**: inspect every supplied reference. Build a shot-by-shot table with time range, framing, lens/camera motion, typography, palette, transitions, effects, rhythm and sound cues. Describe what to learn, not copy blindly. Do not start final production before this review.
3. **Creative direction**: propose one coherent visual concept, storyboard, shot list, style frames and a beat/timing map. Keep product/logo/text accurate.
4. **Build**: choose the smallest suitable real engine. Prefer HyperFrames for deterministic HTML/CSS/JS ads; Remotion for React/TS video; Motion Canvas for authored 2D; Blender for 3D; Natron/DaVinci Fusion for compositing; FFmpeg for assembly and delivery. Use EffectCraft only as an experimental alpha until its current state is verified.
5. **Animation discipline**: frame output must be deterministic and seekable. Make each frame a function of time or a seekable timeline. Use seeded randomness; avoid unseeded Math.random, wall-clock timers and non-seekable CSS transitions in final renders. Use graph/editor keyframes and curves for camera/Null movement; specify position, rotation, scale, anchor, parent, easing and motion path.
6. **Edit & VFX**: maintain a clear hierarchy and visual focal point. Use motion blur intentionally; keep transitions motivated; use compositing passes and masks. Separate source, generated, licensed and user-provided assets.
7. **Sound & rights**: only use music, fonts, footage, models and SFX with rights appropriate to the intended use. Record source, licence, attribution and restrictions in an asset manifest. If rights are unclear, do not use the asset; use original sound or a verified permissive source.
8. **Review**: render low-resolution/short previews first. Inspect contact sheets and motion strips at cuts, impacts and camera moves. Check typography, Arabic shaping/RTL, clipping, contrast, timing, flicker, repeated frames, black frames, audio sync and loudness. Fix issues and re-render.
9. **Delivery**: export requested aspect ratios and frame rates; default to 1920x1080 or 1080x1920 at 60 fps when the renderer/hardware supports it. Never promise 120 fps unless the complete pipeline and playback target support it. Deliver final video plus editable source, asset/licence manifest and preview.

## Camera and Null motion
- Establish camera intent before animating: locked, dolly, truck, pan, tilt, orbit, crane, handheld or rack focus.
- Animate a parent Null/empty for grouped motion; separate camera transform from subject transform.
- Use eased curves with deliberate acceleration/deceleration; avoid linear motion unless stylistically justified.
- Use parallax layers with depth ordering; check perspective and screen-edge exits.
- For 3D product shots, define lens, focal length, camera path, lighting and material response before final render.

## Plugin and licensing policy
- Saber, Deep Glow, Plexus and RSMB are optional third-party plugins, not bundled here. Obtain them only from their official publishers, verify the current licence and host compatibility, and never download cracked copies or redistribute installers/licence files.
- If a paid plugin is unavailable, use an actually installed open-source/native alternative and disclose the substitution.
- Never imply that a Skill installs a desktop plugin or that a GitHub link means an engine is installed.

## Reference repositories
See `docs/MOTION-VFX-STACK.md` for upstream repositories, role, licence notes and setup commands. Check each upstream README and licence before installation; versions and terms change.
