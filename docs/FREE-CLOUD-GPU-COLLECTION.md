# Free Cloud GPU & Rendering Collection

A curated set of services that can provide GPU compute or render Blender projects without buying a graphics card. This is a directory and integration plan: adding this file does **not** connect an account, reserve a GPU, or install a worker.

## At a glance

| Service | GPU / render capability | Free access | Best fit | Important caveat |
|---|---|---|---|---|
| Kaggle Notebooks | NVIDIA GPU when available (model varies by allocation) | Free weekly GPU quota; Kaggle currently documents a weekly quota commonly around 30 hours, subject to demand/account eligibility | AI experiments, PyTorch, CUDA scripts, batch processing | Not a guaranteed always-on server; quota and GPU availability can change |
| Google Colab Free | GPU/TPU when available; exact model varies | Free tier with dynamic usage limits | AI notebooks, short experiments, Python/Bpy scripts | GPU is not guaranteed; session and idle limits apply; not a permanent render worker |
| SheepIt Render Farm | Distributed Blender rendering; Cycles, Eevee, Workbench | Free community render farm | Blender animation frame rendering | Queue and throughput vary; points/community rules apply; external assets must be packed |
| JANCTION Render | Cloud NVIDIA GPU for Blender and 3D assets | Welcome credit, then a small daily free preview allowance | Quick Blender previews and small tests | Final renders become paid after welcome credit; never treat as unlimited free |
| Local Blender | Uses the user's own GPU/CPU | Blender software is free | Offline fallback and preview rendering | Uses local device hardware; not a cloud GPU |

## 1. Kaggle Notebooks — free GPU compute

- Official GPU guide: https://www.kaggle.com/docs/efficient-gpu-usage
- Notebooks: https://www.kaggle.com/code
- Kaggle documents free NVIDIA Tesla P100 access and a weekly GPU quota commonly around 30 hours or higher depending on demand and resources. Actual availability and allocation can change.
- Useful for CUDA/PyTorch inference, AI experiments, image processing, model tests and Python batch jobs.
- A notebook is not a durable background server. Save checkpoints and outputs to permitted persistent storage and stop unused sessions to conserve quota.
- Do not assume every account receives the same GPU model or quota.

**Studio role:** preferred first GPU notebook for experiments and short batch tasks, subject to the live quota shown in the user's Kaggle account.

## 2. Google Colab Free — flexible notebook GPU

- Official FAQ: https://research.google.com/colaboratory/faq.html
- Open Colab: https://colab.research.google.com/
- Free GPU/TPU availability is dynamic. Google explicitly says resource limits, GPU types, idle timeouts and maximum VM lifetime vary over time and are not guaranteed.
- The free tier can run for up to 12 hours depending on availability and usage patterns; actual sessions can end earlier.
- Good for AI notebooks, Python/Bpy experiments, model inference and small processing jobs.
- Do not rely on it as an always-on production worker or attempt to bypass resource limits.

**Studio role:** fallback GPU notebook when Kaggle capacity is unavailable.

## 3. SheepIt — free Blender render farm

- Official website: https://www.sheepit-renderfarm.com/
- Getting started: https://www.sheepit-renderfarm.com/getstarted
- FAQ: https://www.sheepit-renderfarm.com/faq
- SheepIt describes itself as a free distributed Blender render farm, with no subscription or credit card required. Its site lists support for Cycles, Eevee and Workbench.
- Rendering capacity comes from community machines, so queue time and speed vary.
- Review the current points, project and client rules before submitting.
- Pack textures and other external resources into the .blend file before upload. Test with a small frame range first.

**Studio role:** preferred free option for Blender animation sequences when queue time is acceptable.

## 4. JANCTION Render — cloud GPU previews

- Official service: https://render.janction.jp/
- Pricing: https://render.janction.jp/pricing
- FAQ: https://render.janction.jp/faq
- Its current pricing page describes a 100 JPY welcome credit for 14 days without a card, an additional credit when saving a card, then free previews up to 2 GPU-minutes per day after welcome credit; final renders are charged by GPU time.
- Supports Blender and common 3D input formats. Check current file-size, version and retention rules before uploading.
- Treat this as a limited trial / preview provider, not an unlimited free GPU.

**Studio role:** quick cloud preview, with an explicit cost estimate and user approval required before any paid final render.

## 5. Local Blender — no cloud bill

- Download: https://www.blender.org/
- Use Eevee for fast previews, reduce resolution and samples, and render a short frame range before final output.
- Use Workbench for layout and composition checks.
- Local rendering depends on the user's actual device hardware and may be unsuitable for heavy scenes on a phone.

## Recommended GPU routing for ULTIMATE AI MOTION STUDIO

1. **AI notebooks:** try Kaggle first, then Colab if a GPU is available.
2. **Blender animation:** try SheepIt for free distributed frame rendering.
3. **Fast preview:** use JANCTION's free welcome/daily preview allowance, after checking current pricing and asking before paid work.
4. **Fallback:** render a low-resolution Eevee preview locally.
5. **Final delivery:** verify frame count, resolution, frame rate, audio sync and file integrity before marking a render complete.

## Integration blueprint

The studio can implement a provider-neutral GPU Manager with separate adapters:

- Provider states: `not_configured`, `available`, `quota_exhausted`, `queued`, `running`, `completed`, `failed`.
- Preflight: input format, Blender version, GPU requirement, memory estimate, frame range, resolution and packed assets.
- Quota awareness: show the provider's own reported allowance; do not invent remaining hours or GPU model.
- Preview-first: run a small frame sample before a full animation.
- Approval gate: no paid provider call or top-up without explicit user confirmation.
- Checkpointing: save completed frames and retry failed frames only when provider APIs support it.
- Result validation: check file existence, dimensions, frame count and output readability.
- Secrets: keep tokens/API keys server-side; never commit them or expose them in browser JavaScript.
- Privacy: tell users which project files leave the studio, where they are processed and how long outputs are retained.

## Integration status

- GPU provider catalogue: documented in this file.
- Kaggle account/API credentials connected: no.
- Colab account/runtime connected: no.
- SheepIt job submission adapter: no.
- JANCTION API/MCP connected: no.
- Automatic GPU selection, queue and result download in the studio UI: not implemented by this catalogue commit.

Do not label a provider “connected”, “ready” or “rendering” until an actual authenticated test job succeeds. Free quotas and terms can change; check each official service page before starting a job.
