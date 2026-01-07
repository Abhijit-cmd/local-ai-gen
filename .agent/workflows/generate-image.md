---
description: Generate stable images with GTX 1650
---

# Image Generation Workflow - GTX 1650

Follow this workflow for stable, consistent image generation on your GTX 1650 (4GB VRAM).

## Prerequisites
- [ ] WebUI is installed
- [ ] SD 1.5 model is downloaded and placed in `models/Stable-diffusion/`
- [ ] WebUI is launched via `launch_webui.bat`

## Model Setup (First Time Only)

> [!IMPORTANT]
> You need a Stable Diffusion 1.5 base model to generate images. Download it once and use it for all future generations.

### Download Stable Diffusion 1.5 Model

**Official Repository:**  
https://huggingface.co/stable-diffusion-v1-5/stable-diffusion-v1-5

**Recommended Model Files:**

1. **v1-5-pruned-emaonly.safetensors** (4.27 GB) - **RECOMMENDED for GTX 1650**  
   Direct download: https://huggingface.co/stable-diffusion-v1-5/stable-diffusion-v1-5/resolve/main/v1-5-pruned-emaonly.safetensors
   - Smaller file size
   - Faster loading
   - Optimized for inference

2. **v1-5-pruned.safetensors** (7.7 GB) - Alternative  
   Direct download: https://huggingface.co/stable-diffusion-v1-5/stable-diffusion-v1-5/resolve/main/v1-5-pruned.safetensors
   - Larger file
   - Slightly more flexible

### Installation Path

After downloading, place the `.safetensors` file here:
```
d:\IMAGE BOT\stable-diffusion-webui\models\Stable-diffusion\v1-5-pruned-emaonly.safetensors
```

### Verify Installation

1. Launch WebUI
2. Check top-left "Stable Diffusion checkpoint" dropdown
3. You should see: `v1-5-pruned-emaonly` in the list

> [!TIP]
> You can also download custom-tuned SD 1.5 models from [Civitai](https://civitai.com) for different styles (anime, realistic, etc.). Place them in the same folder.

## Step 1: Launch WebUI
```powershell
cd d:\IMAGE BOT
.\launch_webui.bat
```

Wait 2-3 minutes for first launch (installs dependencies).

## Step 2: Access WebUI
Open browser to: http://localhost:7860

## Step 3: Select Model
1. Top-left dropdown: "Stable Diffusion checkpoint"
2. Select your SD 1.5 model
3. Wait for model to load (~10 seconds)

## Step 4: Configure Safe Settings

### Generation Settings
| Setting | Value |
|---------|-------|
| **Width** | 512 |
| **Height** | 512 |
| **Sampling steps** | 20 |
| **Sampling method** | DPM++ 2M Karras |
| **CFG Scale** | 7 |
| **Batch count** | 1 |
| **Batch size** | 1 |

## Step 5: Write Your Prompt

### Example Prompts

**Photorealistic:**
```
a beautiful landscape with mountains and lake, golden hour, highly detailed, 8k, professional photography
```

**Portrait:**
```
portrait of a young woman, natural lighting, soft focus, professional headshot, detailed face
```

**Artistic:**
```
fantasy castle on a cliff, dramatic sky, magical atmosphere, concept art, trending on artstation
```

### Prompt Tips
- Be specific and descriptive
- Include quality tags: "highly detailed", "8k", "professional"
- Mention lighting: "golden hour", "soft lighting", "dramatic"
- Add style: "concept art", "photography", "digital painting"

## Step 6: Set Negative Prompt

Negative prompts help avoid unwanted elements:

```
ugly, blurry, low quality, distorted, deformed, bad anatomy, watermark, signature, text
```

## Step 7: Generate

1. Click **"Generate"** button
2. Wait 20-40 seconds
3. GPU usage will spike to 100% (this is normal)

## Step 8: Review Result

Image appears below the Generate button when complete.

### If result is good:
1. Note the **Seed** number (below image)
2. Save image (click Save button)
3. Document prompt for reuse

### If result needs improvement:
1. Adjust prompt (more detail, different style)
2. Try different seed (click dice icon)
3. Adjust CFG scale (6-8 range)

## Step 9: Regenerate with Same Seed (Optional)

To get consistent results:
1. Copy seed from previous generation
2. Paste into Seed field
3. Modify prompt slightly
4. Generate again

Same seed + similar prompt = consistent style

## Step 10: Experiment

Once comfortable, try:
- Different aspect ratios (keep total pixels ~262k)
  - Portrait: 512×768 or 384×640
  - Landscape: 768×512 or 640×384
- More steps (25-30) for higher quality
- Different samplers (Euler a, DPM++ SDE)

> [!WARNING]
> Resolutions above 640×640 may cause VRAM issues. Stay conservative.

## Troubleshooting

### "Out of memory" error
**Fix:** Use `launch_webui_lowvram.bat` instead

### Generation is very slow (>2 minutes)
**Fix:** 
- Close browsers and background apps
- Check GPU is being used (run `nvidia-smi` in PowerShell)
- Reduce steps to 20

### Black or green images
**Fix:**
- Wrong VAE - WebUI should auto-fix
- Try different sampler
- Check model is SD 1.5 (not SDXL)

### Image quality is poor
**Fix:**
- Increase steps to 25-30
- Improve prompt detail
- Try different model
- Adjust CFG scale

## Performance Expectations

| Resolution | Steps | Expected Time |
|------------|-------|---------------|
| 512×512 | 20 | 20-30 sec |
| 512×512 | 25 | 25-35 sec |
| 512×768 | 20 | 30-45 sec |
| 640×640 | 20 | 35-50 sec |

---

## Additional Resources

### Official Repositories
- **Stable Diffusion 1.5:** https://huggingface.co/stable-diffusion-v1-5/stable-diffusion-v1-5
- **License Info:** https://github.com/Stability-AI/stablediffusion

### Community Models (Optional)
- **Civitai:** https://civitai.com (custom-tuned SD 1.5 models)
- Always check licenses before using third-party models

## Next Steps

Once you can consistently generate quality images:
1. Explore LoRAs (see `MODEL_GUIDE.md`)
2. Try img2img workflow
3. Learn seed control for consistency
4. Move to video generation (AnimateDiff)
