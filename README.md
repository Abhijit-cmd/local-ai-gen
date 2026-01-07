# AI Image Generation Bot

**Local Stable Diffusion setup optimized for GTX 1650 (4GB VRAM)**

Generate high-quality images and videos for creative projects without cloud dependencies or content restrictions.

---

## About

This is a configured **AUTOMATIC1111 Stable Diffusion WebUI** setup optimized for budget GPUs. I built this to generate custom images and video content for my projects without relying on expensive cloud services.

**Features:**
- ✅ Offline-first (run everything locally)
- ✅ Low VRAM optimized (4GB GPUs)
- ✅ Video generation (AnimateDiff)
- ✅ No content moderation

---

## Quick Start

### Prerequisites
- Windows 10/11
- NVIDIA GTX 1650 (4GB VRAM) or better
- ~10GB storage
- Git installed

### Installation

1. **Clone this repository**
   ```powershell
   git clone https://github.com/Abhijit-cmd/local-ai-gen.git
   cd local-ai-gen
   ```

2. **Run the installer**
   ```powershell
   .\install_webui.bat
   ```

3. **Download SD 1.5 model** (4.27 GB)
   - Get: [v1-5-pruned-emaonly.safetensors](https://huggingface.co/stable-diffusion-v1-5/stable-diffusion-v1-5/resolve/main/v1-5-pruned-emaonly.safetensors)
   - Place in: `stable-diffusion-webui\models\Stable-diffusion\`

4. **Launch**
   ```powershell
   .\launch_webui.bat
   ```
   - Access: http://localhost:7860

---

## Usage

### Generate Images

**Settings for GTX 1650:**
- Resolution: 512×512
- Steps: 20
- Sampler: DPM++ 2M Karras
- CFG Scale: 7

**Example:**
- Prompt: `a beautiful landscape with mountains and lake, golden hour, highly detailed, 8k`
- Negative: `ugly, blurry, low quality, distorted, bad anatomy`

### Generate Videos

1. Install AnimateDiff extension (Extensions → Available → "animatediff")
2. Download [motion module](https://huggingface.co/conrevo/AnimateDiff-A1111/resolve/main/motion_module/mm_sd15_v3.safetensors) (~1.8 GB)
3. Place in: `stable-diffusion-webui\extensions\sd-webui-animatediff\model\`
4. Use img2img tab with AnimateDiff enabled

---

## Workflows

See `.agent/workflows/` for detailed guides:
- `generate-image.md` - Image generation workflow
- `generate-video.md` - Video generation workflow

---

## Troubleshooting

**"Repository not found" error:**
```powershell
.\fix_repository_error.bat
```

**"Out of memory" error:**
```powershell
.\launch_webui_lowvram.bat
```

**Black/green images:**
- Check SD 1.5 model is selected
- Try different sampler

---

## Performance

| Task | Resolution | Time |
|------|-----------|------|
| Image | 512×512 | 20-30 sec |
| Image | 512×768 | 30-45 sec |
| Video | 512×512, 16 frames | 3-6 min |

---

## Resources

- **AUTOMATIC1111 WebUI**: https://github.com/AUTOMATIC1111/stable-diffusion-webui
- **SD 1.5 Models**: https://huggingface.co/stable-diffusion-v1-5
- **AnimateDiff**: https://github.com/continue-revolution/sd-webui-animatediff
- **More Models**: https://civitai.com

---

## Contributing

Contributions are welcome! If you have improvements, optimizations, or fixes:

1. **Fork the repository**
2. **Create a feature branch** (`git checkout -b feature/improvement`)
3. **Make your changes** (test on 4GB GPU if possible)
4. **Submit a pull request**

**Ideas for contributions:**
- Performance optimizations for low VRAM
- Additional workflow guides
- Better error handling
- Model recommendations
- Troubleshooting tips

Found a bug or have suggestions? Open an issue!

---

## License

Setup provided as-is for personal use. Check individual licenses:
- AUTOMATIC1111 WebUI: AGPL-3.0
- Stable Diffusion: CreativeML OpenRAIL-M

---

**Built for**: Personal content generation on budget hardware (GTX 1650)

Generate unlimited content. Run locally. Own your creations.
