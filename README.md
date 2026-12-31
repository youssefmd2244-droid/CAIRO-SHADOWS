# ULTIMATE AI MOTION STUDIO

Arabic-first, mobile-friendly cloud motion-design studio.

Runtime: Bun. Start command: `bun index.ts`.

Required S3 variables: S3_BUCKET, S3_REGION, S3_ENDPOINT, S3_ACCESS_KEY_ID, S3_SECRET_ACCESS_KEY.
Optional AI variables: GEMINI_API_KEY, GROQ_API_KEY, OPENROUTER_API_KEY.

Includes 2D canvas motion design, scene timeline, browser WebM recording, Three.js 3D preview, GLB/GLTF playback, project save/load, S3 asset upload URLs, and AI provider integrations. Cloud GPU rendering is not included; WebM rendering runs in the browser.

## Claude motion & VFX skill pack

- Project skill: [`.claude/skills/ultimate-motion-vfx/SKILL.md`](.claude/skills/ultimate-motion-vfx/SKILL.md)
- Curated engines, skills, official plugin publishers and licence notes: [`docs/MOTION-VFX-STACK.md`](docs/MOTION-VFX-STACK.md)
- Free VFX plugin and motion-graphics collection (zzzFX, Duik, Saber, Natron, Blender and alternatives): [`docs/FREE-VFX-COLLECTION.md`](docs/FREE-VFX-COLLECTION.md)
- Free/cloud render-farm collection (SheepIt, JANCTION Render, Google Colab and local preview pipeline): [`docs/FREE-RENDER-FARM-COLLECTION.md`](docs/FREE-RENDER-FARM-COLLECTION.md)
- Free cloud GPU collection (Kaggle, Colab, SheepIt, JANCTION and local fallback): [`docs/FREE-CLOUD-GPU-COLLECTION.md`](docs/FREE-CLOUD-GPU-COLLECTION.md)
- Install selected upstream Claude Code skills: `bash scripts/install-motion-skills.sh`

The skill pack is committed to this repository. The installer copies selected upstream skills into the local project's `.claude/skills/` folder; it does not install desktop applications, EffectCraft, paid plugins, GPU drivers or cloud render workers. Read each upstream licence and notice before commercial use.
