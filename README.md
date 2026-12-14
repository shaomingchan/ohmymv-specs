# ohmymv-specs

> **Open Cinematography, Shot-Pacing, and Broadcast Audio Specifications for Directed AI Music Videos.**

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
[![Master Output: 1080p @ 24fps](https://img.shields.io/badge/Master-1080p%20%40%2024fps-green.svg)](https://ohmymv.com)
[![Cinema Aspect: 21:9 / 16:9 / 9:16](https://img.shields.io/badge/Aspect-21%3A9%20%7C%2016%3A9%20%7C%209%3A16-purple.svg)](https://ohmymv.com/showcase)
[![Audio Standard: EBU R128 (-16 LUFS)](https://img.shields.io/badge/Audio-EBU%20R128%20(-16%20LUFS)-orange.svg)](https://ohmymv.com)

---

## 🎬 Full-Length Showcase Demos (21:9 CinemaScope)

Unlike clip-only tools that stop at 5–15 seconds, **OHMYMV** directs **complete, full-length songs from start to finish**. All three full-song master demos below (3:43 to 4:17) were generated end-to-end with **[OHMYMV](https://ohmymv.com)** following the shot-pacing, optical consistency, and EBU R128 loudness specifications in this repository:

| Full-Song Demo | Visual Style | Format & Structure | Watermarked Full-Song MP4 | Full Showcase |
| :--- | :--- | :--- | :--- | :--- |
| **Not Your Juliet** | Dark Academia Gothic · 35mm Film | 21:9 · 23 shots · **04:10 full song** | [Download MP4 (41.6 MB)](https://github.com/shaomingchan/ohmymv-specs/releases/download/v1.0.0/01-not-your-juliet-full-demo.mp4) | [Watch on OHMYMV](https://ohmymv.com/showcase) |
| **First Love** | 90s Japanese Nostalgic · 16mm Film | 21:9 · 22 shots · **04:17 full song** | [Download MP4 (44.5 MB)](https://github.com/shaomingchan/ohmymv-specs/releases/download/v1.0.0/02-first-love-full-demo.mp4) | [Watch on OHMYMV](https://ohmymv.com/showcase) |
| **Good Goodbye** | Nordic Minimalism · Cold Cinema | 21:9 · 22 shots · **03:43 full song** | [Download MP4 (43.3 MB)](https://github.com/shaomingchan/ohmymv-specs/releases/download/v1.0.0/03-good-goodbye-full-demo.mp4) | [Watch on OHMYMV](https://ohmymv.com/showcase) |

> Browse all three full-song master demos in the [**v1.0.0 Release**](https://github.com/shaomingchan/ohmymv-specs/releases/tag/v1.0.0), or explore interactive storyboards at **[ohmymv.com/mv/demo](https://ohmymv.com/mv/demo)**.

<p align="center">
  <a href="https://github.com/shaomingchan/ohmymv-specs/releases/download/v1.0.0/01-not-your-juliet-full-demo.mp4"><img src="previews/01-not-your-juliet.jpg" alt="Not Your Juliet (21:9 Dark Academia 35mm)" width="32%" /></a>
  <a href="https://github.com/shaomingchan/ohmymv-specs/releases/download/v1.0.0/02-first-love-full-demo.mp4"><img src="previews/02-first-love.jpg" alt="First Love (21:9 90s Japanese 16mm)" width="32%" /></a>
  <a href="https://github.com/shaomingchan/ohmymv-specs/releases/download/v1.0.0/03-good-goodbye-full-demo.mp4"><img src="previews/03-good-goodbye.jpg" alt="Good Goodbye (21:9 Nordic Minimalism)" width="32%" /></a>
</p>

---

## 🎯 Why This Specification Exists

Most DIY generative AI music video workflows break down across a full 3–4 minute track:

1. **Visual Drift Between Cuts:** Without shared optical and lighting constraints, every 5-second clip resets the camera lens, color temperature, and character identity.
2. **Beat-Cutting Fatigue:** Cutting mechanically on every kick-drum transient produces a chaotic slideshow instead of a cohesive narrative film.
3. **Vague Prompt Buzzwords:** Generic modifiers like `"8K hyperrealistic cinematic"` yield synthetic plastic highlights instead of physically plausible cinematography.

`ohmymv-specs` documents the **open production specifications**—cinematography schemas, musical-structure shot formulas, and broadcast loudness targets—used to turn full songs into coherent 1080p / 24fps music films.

---

## 📽️ The 5-Dimension Optical Bible Schema

Instead of ad-hoc style adjectives, an **Optical Bible** defines five physical production dimensions shared across every shot of a music video:

1. **Optical Basis:** Camera sensor / film stock, focal length, lens physics, and highlight roll-off.
2. **Color Palette:** Primary and secondary tones, shadow temperature, and color grade restraint.
3. **Lighting Topology:** Physically motivated light sources, contrast ratios, and atmospheric falloff.
4. **Motion Dynamics:** Camera rig velocity (dolly, steadicam, handheld breathing) and pacing restraint.
5. **Negative Guardrails:** Visual artifacts explicitly excluded from the aesthetic.

### 13 Optical Profiles (Reference Matrix)

| Profile ID | Style Name | Camera / Lens Reference | Lighting Topology | Typical Genres |
| :--- | :--- | :--- | :--- | :--- |
| `realistic_cinema` | Cinematic Realism | ARRI Alexa 35, 35mm spherical prime | Motivated natural daylight, soft bounce | Indie drama, singer-songwriter |
| `nordic_minimalism` | Nordic Minimal | Medium format, 80mm prime | Diffused cold northern daylight | Melancholic indie, ambient, art pop |
| `western_pop_editorial` | Pop Editorial | 85mm portrait prime | High-contrast studio strobe, beauty dish | Mainstream pop, high-fashion |
| `kpop_idol_stage` | K-pop Idol Stage | High-speed broadcast zoom | Volumetric stage spotlights, rim backlight | K-pop, EDM, choreography |
| `noir_rainy_city` | Neon Rain Noir | 50mm anamorphic, blue streak flares | Chiaroscuro streetlamps, neon wet reflections | Synthwave, lo-fi, dark neo-noir |
| `cyberpunk_neon` | Cyberpunk Neon | 28mm wide digital cinema | Volumetric holograms, cyan/magenta split | Electro, industrial, dark synth |
| `retro_vintage_35mm` | Retro 35mm Film | 35mm warm negative stock, 50mm prime | Golden-hour side light, tungsten halation | Indie folk, classic rock, ballads |
| `vintage_film` | 90s Retro Film | 1990s color reversal stock, 28mm lens | Direct flash, dusty daylight shafts | Y2K retro, shoegaze, dream pop |
| `anime_sketch` | Hand-Drawn Anime | Theatrical 2D cel aesthetic | Sunbeams through clouds, high bloom | J-pop, anime OST, vocaloid |
| `folk_golden_hour` | Golden Hour Folk | 50mm f/1.4 vintage glass | Low-angle sunset backlight, warm haze | Country, acoustic, folk |
| `dark_rock` | Monochrome Rock | 24mm wide cinema prime, silver-gelatin | High-contrast single spotlight, stage smoke | Post-punk, grunge, alternative rock |
| `ethereal_oriental` | New Oriental Aesthetic | Large format lens, silk diffusion | Soft diffused screen light, river mist | Guofeng, guzheng fusion, ambient |
| `grammy_studio_minimal` | Studio Close-Up | 85mm T1.5 portrait prime | Single overhead beauty dish, dark fill | R&B, soul, acoustic vocal solo |

> **Reference Samples & JSON Schema:** Three sanitized machine-readable JSON examples (`realistic_cinema`, `nordic_minimalism`, and `retro_vintage_35mm`) live in [`/samples`](samples/), validated against [`schema/optical-bible.schema.json`](schema/optical-bible.schema.json) (JSON Schema Draft 2020-12).

---

## 🎵 Musical Structure-to-Shot Pacing Formula

A cinema-grade music video cuts on **lyrical phrases and musical sections**, not every drum transient.

### Shot Duration Window

Clamping continuous shots to **7–15 seconds** prevents visual fatigue and gives each performance or narrative beat room to breathe:

```text
Typical 3:00–4:00 song  ->  ~18 to 26 phrase-aligned shots (7–15s each)
```

### Section Responsibility Matrix

```text
[Song Flow]   Intro ───> Verse 1 ───> Chorus 1 ───> Verse 2 ───> Chorus 2 ───> Bridge ───> Final Chorus ───> Outro
[Shot Role]   B-Roll     A-Roll       A/B Mix       A-Roll       Wide A/B      Contrast    Kinetic A/B       B-Roll
[Duration]    10–15s     8–12s        7–10s         8–12s        7–10s         12–15s      7–9s              12–15s
[Pacing]      Establish  Intimate     Phrase Cuts   Narrative    Expansive     Stillness   Peak Energy       Resolve
```

- **Intro (10–15s · B-Roll):** World-building exposition—architecture, weather, and color palette before vocals enter.
- **Verse (8–12s · A-Roll):** Tighter framing (50mm–85mm) anchoring vocalist identity and emotional tone.
- **Chorus (7–10s · Dynamic A/B):** Peak visual energy, wider framing, cuts snapped strictly to vocal phrase boundaries.
- **Bridge (12–15s · Contrast):** Visual shift—alternative lighting temperature, location, or deliberate stillness.
- **Outro (12–15s · B-Roll):** Slow pull-out or lingering hold to close the emotional arc.

---

## 🔊 Broadcast Audio Master Specification (EBU R128)

Streaming platforms penalize overly loud or clipping mixes. Master exports follow **EBU R128** targets for clean playback across YouTube, Spotify, and mobile devices:

| Audio Metric | Target Specification | Purpose |
| :--- | :--- | :--- |
| **Integrated Loudness** | **-16.0 LUFS** (±0.5 LUFS) | Balanced streaming level without harsh limiter pumping |
| **Maximum True Peak** | **-1.5 dBTP** | Prevents inter-sample clipping during AAC/Opus transcoding |
| **Loudness Range (LRA)** | **4.0 – 9.0 LU** | Preserves musical dynamics between quiet verses and loud choruses |
| **Audio Stream** | **48 kHz / Stereo** | Standard broadcast video container alignment |

### Quick Tool: Two-Pass FFmpeg Loudness Script

Use the included [`tools/ebu-r128-loudnorm.sh`](tools/ebu-r128-loudnorm.sh) script to normalize any rendered MV to `-16 LUFS / -1.5 dBTP` without re-encoding video:

```bash
chmod +x tools/ebu-r128-loudnorm.sh
./tools/ebu-r128-loudnorm.sh raw-mv.mp4 master-mv-r128.mp4
```

---

## 🛠️ Delivery & Post-Production Compatibility

- **Master Video:** 1080p (`1920×1080`, `1080×1920`, or `21:9` CinemaScope) at **24.00 fps**, H.264 `yuv420p` with `faststart`.
- **Pre-Render Keyframe Gate:** Reviewing generated still keyframes before committing GPU video compute avoids wasting credits on broken compositions.
- **NLE Ready:** Phrase-aligned master MP4 and individual shot assets drop cleanly into CapCut, Premiere Pro, or DaVinci Resolve for optional title cards, color LUTs, or lyric captions.

---

## 🔗 Explore OHMYMV

- **Interactive Live Demo:** [ohmymv.com/mv/demo](https://ohmymv.com/mv/demo)
- **Full Showcase Gallery:** [ohmymv.com/showcase](https://ohmymv.com/showcase)
- **Suno-to-Video Pipeline:** [ohmymv.com/suno-to-video](https://ohmymv.com/suno-to-video)
- **AI Music Video Cost Guide:** [ohmymv.com/blog/ai-music-video-cost](https://ohmymv.com/blog/ai-music-video-cost)

---

## 📄 License

The specifications and sample schemas in this repository are released under the [MIT License](LICENSE).
