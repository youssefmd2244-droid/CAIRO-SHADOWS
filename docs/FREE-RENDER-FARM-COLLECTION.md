# Free & Low-Cost Cloud Rendering Collection

A practical directory of render services and workflows for the ULTIMATE AI MOTION STUDIO. The goal is to render Blender scenes and animation frames faster without requiring a powerful Android phone.

**Important:** “Free” does not mean unlimited or guaranteed. This document lists services and their actual limits. It does not claim that a provider account, API key, plugin, or worker has already been connected to this project.

## Quick comparison

| Service / workflow | What it renders | Free access | Best use | Important limits |
|---|---|---|---|---|
| SheepIt Render Farm | Blender animation frames (Cycles, Eevee, Workbench) | Free community render farm | Longer Blender animations when queue time is acceptable | Community-distributed machines; points are spent to submit frames and earned by contributing render capacity; queue and speed vary |
| JANCTION Render | Blender .blend, bpy scripts and common 3D formats such as GLB/FBX/USD/OBJ | Welcome GPU credit; free previews up to 2 GPU-minutes/day after welcome credit | Fast previews and short tests on cloud NVIDIA GPU | Final renders are metered after free credit; not unlimited free rendering |
| Google Colab Free | Custom notebook workflows, including Blender command-line experiments where permitted | Free compute with occasional GPU availability | Experiments, automation prototypes and short jobs | GPU availability and usage limits fluctuate; sessions can end; not a dependable production render farm |
| Local Blender Eevee | Blender scenes on a local computer | Blender is free; no cloud charge | Fast previews and low-cost rendering if local hardware is capable | Uses the local device; not a cloud GPU and may be slow on phones |
| Blender Workbench / low-sample preview | Simple scene previews and layout checks | Included with Blender | Drafts before final rendering | Not final-quality lighting/material rendering |

## 1. SheepIt — free community render farm

- Official site: https://www.sheepit-renderfarm.com/
- Getting started: https://www.sheepit-renderfarm.com/getstarted
- FAQ: https://sandbox.sheepit-renderfarm.com/faq
- Supports Blender projects and distributes animation frames across community computers.
- The service is free; users earn points by contributing their own computer's render capacity and spend points when submitting jobs.
- You can submit and track renders in a browser. You do not need Blender installed merely to help render on the SheepIt client.
- Queue time and available machines vary, so do not promise a fixed completion time.
- Before submitting, pack external textures into the .blend (File → External Data → Pack Resources) and check the supported Blender version and project rules.

**Recommended role in this studio:** primary free option for complete Blender animation sequences when the project is eligible and queue time is acceptable.

## 2. JANCTION Render — cloud NVIDIA GPU

- Official service: https://render.janction.jp/
- Pricing and free quota: https://render.janction.jp/pricing
- Blender add-on: https://render.janction.jp/blender-addon
- MCP endpoint: https://render.janction.jp/mcp
- Accepts .blend, bpy scripts and 3D formats including GLB/GLTF, FBX, USD, OBJ and others.
- Current published offer: 100 JPY welcome GPU credit for 14 days without a card; an additional 400 JPY can be granted after saving a card (the provider says the card is not charged for saving it). After welcome credit, previews remain free up to 2 GPU-minutes per day; final renders are charged at the published GPU-second rate.
- Free-key .blend upload limit and retention are limited; see the live pricing page before each job.
- The service renders on its cloud GPU; it does not accelerate the local Blender viewport or render arbitrary non-Blender video projects.

**Recommended role in this studio:** quick cloud preview and small test renders. Never start a paid final automatically; show the estimate and require explicit user approval.

## 3. Google Colab Free — experimental worker

- Official FAQ: https://research.google.com/colaboratory/faq.html
- Free access can include GPUs/TPUs, but hardware availability, quotas and session duration are dynamic and not guaranteed.
- Suitable for testing scripts, converting assets, or short Blender command-line experiments when the activity is allowed by Colab's current policies.
- Do not treat Colab as a permanent background worker, guaranteed GPU, or unattended production render farm.
- Never attempt to bypass Colab resource limits or usage policies.

**Recommended role in this studio:** optional experimental worker only, not the default production renderer.

## 4. Free local preview pipeline

When no cloud quota is available:
1. Use Blender Eevee for quick lighting and animation previews.
2. Lower preview resolution (for example, 50%) and sample count.
3. Render a small frame range before committing to the full animation.
4. Use Workbench for composition/layout checks where materials and final lighting are not needed.
5. Use FFmpeg to assemble image sequences and encode delivery formats.

Official Blender: https://www.blender.org/
Official FFmpeg: https://ffmpeg.org/

## Studio integration design

The studio should expose a **Render Manager** with provider adapters rather than hard-coding one service:

- **Provider registry:** SheepIt, JANCTION, Colab experimental, Local Blender.
- **Capability checks:** Blender version, render engine, input formats, frame range, resolution, external assets and provider limits.
- **Preflight:** verify camera, lights, missing textures, output resolution, frame range and packed resources before upload.
- **Preview first:** render a low-resolution sample/frame range, inspect it, then request final rendering.
- **Cost gate:** display free quota / estimated charge. Paid final jobs must require an explicit user confirmation.
- **Queue tracking:** show queued, uploading, rendering, downloading, completed and failed states where the provider exposes them.
- **Resumable output:** store completed frames and retry only failed frames where supported.
- **Output handling:** collect PNG/EXR frames or MP4, validate frame count and file integrity, then save to the project's configured storage.
- **Secrets:** keep API keys in server-side environment variables or a secrets manager. Never expose provider credentials in browser code, Git commits or logs.
- **Privacy:** show the user which files are uploaded, the provider's retention policy and whether the project is processed by a third party.

### Integration status

- Provider research and catalogue: documented here.
- SheepIt account / submission adapter: not connected.
- JANCTION API / MCP credentials: not connected.
- Colab worker: not configured.
- Local Blender cloud worker: not configured.
- Automatic render queue in the web UI: not implemented by this catalogue commit.

This document is a verified planning catalogue, not proof of an operational render integration. Each adapter must be implemented and tested against the provider's current API and terms before the UI labels it “connected” or “ready”.
