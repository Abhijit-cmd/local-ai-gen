---
description: Create short video clips using AnimateDiff
---

# Video Generation Workflow - GTX 1650 (AnimateDiff)

Generate 2-3 second video clips from images using AnimateDiff on GTX 1650 (4GB VRAM).

> [!CAUTION]
> Only proceed with this workflow AFTER you have mastered image generation. Video generation is significantly more demanding and requires stable image generation first.

## Prerequisites
- [x] Comfortable with image generation
- [x] Can generate consistent 512×512 images
- [x] No VRAM crashes during image generation
- [ ] AnimateDiff extension installed
- [ ] AnimateDiff motion module downloaded

## Phase 1: Install AnimateDiff Extension

> [!IMPORTANT]
> AnimateDiff integrates with AUTOMATIC1111 WebUI to add video generation capabilities to Stable Diffusion 1.5.

### Method 1: Install from WebUI (Recommended)

#### Step 1: Access Extensions Tab
1. Launch WebUI (`launch_webui.bat`)
2. Open http://localhost:7860
3. Click **"Extensions"** tab
4. Click **"Available"** sub-tab

#### Step 2: Load Extension List
1. Click **"Load from"** button
2. Wait for extension list to load (~30 seconds)

#### Step 3: Find AnimateDiff
1. Search for: `animatediff`
2. Look for: **"sd-webui-animatediff"**
3. Click **"Install"** button
4. Wait for installation (~2 minutes)

### Method 2: Install from URL

**Official GitHub Repository:**  
https://github.com/continue-revolution/sd-webui-animatediff

1. Go to **Extensions** tab → **Install from URL** sub-tab
2. Paste: `https://github.com/continue-revolution/sd-webui-animatediff.git`
3. Click **"Install"**
4. Wait for installation

### Step 4: Restart WebUI
1. Close WebUI terminal
2. Run `launch_webui.bat` again
3. Wait for startup

### Step 5: Verify Installation
1. Check for new **"AnimateDiff"** tab in WebUI
2. If present, installation successful ✅

## Phase 2: Download Motion Module

> [!IMPORTANT]
> Motion modules enable the animation effects in AnimateDiff. These are separate from the base SD 1.5 model.

### Step 1: Download Motion Module

**Official Motion Module for SD 1.5:**  
https://huggingface.co/conrevo/AnimateDiff-A1111/blob/main/motion_module/mm_sd15_v3.safetensors

**Download Details:**
- **File:** mm_sd15_v3.safetensors
- **Direct Link:** https://huggingface.co/conrevo/AnimateDiff-A1111/resolve/main/motion_module/mm_sd15_v3.safetensors
- **File size:** ~1.8 GB
- **Version:** v3 (latest stable for SD 1.5)

### Step 2: Install to Correct Location

Place the downloaded file here:
```
d:\IMAGE BOT\stable-diffusion-webui\extensions\sd-webui-animatediff\model\mm_sd15_v3.safetensors
```

**Full installation path structure:**
```
stable-diffusion-webui/
├── models/
│   └── Stable-diffusion/
│       └── v1-5-pruned-emaonly.safetensors  ← SD 1.5 base model
├── extensions/
    └── sd-webui-animatediff/
        └── model/
            └── mm_sd15_v3.safetensors  ← Motion module
```

### Step 3: Verify File Location
Check that file exists:
```
d:\IMAGE BOT\stable-diffusion-webui\extensions\sd-webui-animatediff\model\mm_sd15_v3.safetensors
```

### Step 3: Restart WebUI
Restart WebUI to load the motion module.

## Phase 3: Generate Base Image First

> [!IMPORTANT]
> Always generate a high-quality base image BEFORE creating video.

### Step 1: Create Your Image
Use the image generation workflow to create:
- Resolution: 512×512
- High quality prompt
- Good composition
- Clear subject

### Step 2: Lock the Seed
1. Note the seed number from generation
2. Copy it to the Seed field
3. This ensures consistency

### Step 3: Save the Image
Save the image - you'll use it as the base for video.

## Phase 4: Configure AnimateDiff Settings

### Step 1: Access AnimateDiff Tab
Click **"AnimateDiff"** tab in WebUI

### Step 2: GTX 1650 Safe Settings

| Setting | Value | Why |
|---------|-------|-----|
| **Enable AnimateDiff** | ✅ Checked | Activates video mode |
| **Number of frames** | 16 | Conservative frame count |
| **FPS** | 8 | Smooth enough, VRAM safe |
| **Motion module** | mm_sd15_v3 | SD 1.5 compatible (latest) |
| **Context batch size** | 4 | Low VRAM optimization |

### Step 3: Advanced Settings (If Available)

| Setting | Value |
|---------|-------|
| **Motion scale** | 0.5-0.8 |
| **Closed loop** | Off |

## Phase 5: Generate Video

### Step 1: Return to txt2img/img2img Tab

**For img2img (Recommended):**
1. Click **"img2img"** tab
2. Upload your base image
3. Set denoising strength: 0.3-0.5
4. Use same prompt as the image

**For txt2img:**
1. Use same prompt as base image
2. Use same seed
3. Same generation settings

### Step 2: Start Generation
1. Click **"Generate"**
2. Wait 3-6 minutes (be patient!)
3. GPU at 100% is normal
4. Do NOT interrupt the process

### Step 3: Monitor Progress
- Check terminal/console for progress
- Look for frame generation messages
- Errors will appear if VRAM insufficient

## Phase 6: Review and Export

### Step 1: Preview Result
- AnimateDiff generates a GIF or MP4
- Preview will appear in output folder

### Step 2: Check Output Location
Default location:
```
d:\IMAGE BOT\stable-diffusion-webui\outputs\txt2img-images\
```

Or:
```
d:\IMAGE BOT\stable-diffusion-webui\outputs\img2img-images\
```

### Step 3: Review Quality
Check for:
- Smooth motion (not flickery)
- Consistent character/object
- No major distortions

## Phase 7: Troubleshooting

### "Out of memory" Error
**Fix:**
1. Reduce frames to 12
2. Use `launch_webui_lowvram.bat`
3. Close all background apps
4. Restart WebUI and try again

### Video is Very Flickery
**Fix:**
1. Use img2img instead of txt2img
2. Lower denoising strength (0.3)
3. Use same seed throughout
4. Reduce motion scale to 0.5

### Generation Takes >10 Minutes
**Fix:**
1. Reduce frames to 12
2. This is somewhat expected on GTX 1650
3. Consider shorter clips

### Character/Object Changes Between Frames
**Fix:**
1. Start from high-quality base image
2. Use img2img with low denoising (0.3-0.4)
3. Lock seed
4. Reduce motion scale

### No Video Output
**Fix:**
1. Check AnimateDiff is enabled
2. Verify motion module is loaded
3. Check output folder
4. Review console for errors

## Performance Expectations

| Frames | FPS | Duration | Expected Time |
|--------|-----|----------|---------------|
| 12 | 8 | 1.5 sec | 2-4 min |
| 16 | 8 | 2 sec | 3-6 min |
| 24 | 8 | 3 sec | 5-10 min |

> [!WARNING]
> 24+ frames may fail on GTX 1650 due to VRAM constraints.

## Best Practices

### DO:
✅ Start with high-quality base image  
✅ Use img2img workflow  
✅ Keep frames 12-16 for stability  
✅ Lock seed for consistency  
✅ Close background apps  
✅ Be patient (3-6 min per clip)

### DON'T:
❌ Skip image generation mastery  
❌ Use >24 frames  
❌ Try complex motion on first attempt  
❌ Generate multiple videos in batch  
❌ Use high denoising strength (>0.6)  
❌ Interrupt generation mid-process

## Motion Prompt Tips

Add motion-related terms to your prompt:

**Subtle motion:**
```
gentle breeze, swaying, floating, drifting
```

**Camera motion:**
```
zoom in, pan left, dolly shot, tracking shot
```

**Character motion:**
```
walking, turning head, blinking, smiling
```

**Nature motion:**
```
flowing water, blowing leaves, moving clouds
```

## Video Upscaling (Post-Processing)

After generating video:

### Option 1: Topaz Video AI (Paid)
- Best quality
- AI upscaling
- Frame interpolation

### Option 2: ESRGAN (Free)
- Upscale frame-by-frame
- Export as image sequence
- Reassemble in video editor

### Option 3: FFmpeg (Free)
Simple upscale without AI:
```powershell
ffmpeg -i input.mp4 -vf scale=1024:1024 output.mp4
```

> [!TIP]
> Always upscale AFTER generation, not during. Upscaling during generation will crash on GTX 1650.

## Official Resources

### AnimateDiff Repositories
- **WebUI Extension:** https://github.com/continue-revolution/sd-webui-animatediff
- **Core AnimateDiff:** https://github.com/guoyww/AnimateDiff
- **Motion Modules:** https://huggingface.co/conrevo/AnimateDiff-A1111

### Base Model
- **SD 1.5:** https://huggingface.co/stable-diffusion-v1-5/stable-diffusion-v1-5
- **License:** https://github.com/Stability-AI/stablediffusion

> [!NOTE]
> Always check model licenses before use. AnimateDiff works specifically with SD 1.5 models, not SDXL.

## Next Steps

Once comfortable with basic AnimateDiff:
1. Experiment with different motion scales
2. Try ControlNet + AnimateDiff (advanced)
3. Explore different motion modules
4. Consider ComfyUI for better control

---

**Remember:** GTX 1650 video generation requires patience. 3-6 minutes per 2-second clip is normal. Focus on quality over quantity.
