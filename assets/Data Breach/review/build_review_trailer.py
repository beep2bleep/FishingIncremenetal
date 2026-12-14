"""Rebuild the review cut without modifying the original MP4 or VEGAS project.

Requires Python, Pillow and imageio-ffmpeg. Run from any directory.
"""
from pathlib import Path
import json
import subprocess
import imageio_ffmpeg
from PIL import Image, ImageDraw, ImageFont

HERE = Path(__file__).resolve().parent
SOURCE = HERE.parent
FFMPEG = imageio_ffmpeg.get_ffmpeg_exe()
WORK = HERE / "render_parts"
WORK.mkdir(exist_ok=True)
FONT = Path("C:/Windows/Fonts/bahnschrift.ttf")
if not FONT.exists():
    FONT = Path("C:/Windows/Fonts/arial.ttf")


def run(args):
    subprocess.run([FFMPEG, "-hide_banner", "-loglevel", "error", "-y", *map(str, args)], check=True)


def text(draw, xy, message, size, fill, anchor="mm"):
    draw.text(xy, message, font=ImageFont.truetype(str(FONT), size), fill=fill, anchor=anchor)


def card(name, lines):
    image = Image.new("RGB", (1920, 1080), "#050d18")
    draw = ImageDraw.Draw(image)
    for x in range(0, 1920, 64):
        draw.line((x, 0, x, 1080), fill="#0a1d29")
    for y in range(0, 1080, 64):
        draw.line((0, y, 1920, y), fill="#0a1d29")
    draw.line((270, 290, 1650, 290), fill="#49f3c7", width=4)
    draw.line((270, 800, 1650, 800), fill="#49f3c7", width=4)
    for y, message, size, color in lines:
        text(draw, (960, y), message, size, color)
    path = WORK / (name + ".png")
    image.save(path)
    return path


def overlay(name, caption=None, rebrand=False, block_count=False):
    image = Image.new("RGBA", (1920, 1080))
    draw = ImageDraw.Draw(image)
    if rebrand:
        draw.rectangle((540, 115, 1380, 163), fill="#050d18")
        text(draw, (960, 140), "DATA BREACH INC.: HACKING INCREMENTAL", 31, "#f5c861")
    if block_count:
        draw.rounded_rectangle((24, 135, 440, 203), radius=8, fill="#050d18ed", outline="#49f3c7")
        text(draw, (48, 169), "167,648 BLOCKS TO BREACH", 27, "#a4f4e3", anchor="lm")
    if caption:
        draw.rectangle((0, 962, 1920, 1080), fill="#050d18e8")
        text(draw, (960, 1020), caption, 47, "#d9fff3")
    path = WORK / (name + ".png")
    image.save(path)
    return path


reset = card("reset", [(485, "BACK TO THE FIRST BREACH", 68, "#e5fff7"), (605, "Start small. Build something ridiculous.", 42, "#49f3c7")])
ending = card("ending", [(405, "DATA BREACH INC.:", 100, "#e5fff7"), (520, "HACKING INCREMENTAL", 76, "#49f3c7"), (675, "PLAY THE DEMO  /  WISHLIST ON STEAM", 46, "#f5c861")])
segments = [
    # start, duration, source, crop, caption, rebrand, small block count
    (258.0, 4.0, "2026-06-04 18-39-30.mp4", True, "BUILD AN OVERPOWERED BREACH RIG", False, False),
    (0, 1.0, reset, False, None, False, False),
    (35.0, 4.0, "2026-06-04 18-39-30.mp4", False, "MINE THE FIREWALL", False, True),
    (70.0, 3.0, "2026-06-04 18-39-30.mp4", False, "BANK YOUR HAUL. BUY PERMANENT UPGRADES.", True, False),
    (9.0, 4.0, "trailerveg.mp4", True, "CUT DEEPER", False, False),
    (248.0, 4.0, "2026-06-04 18-39-30.mp4", True, "CRACK DAEMON CORES", False, False),
    (27.0, 2.5, "trailerveg.mp4", False, "UNLOCK CONNECTED SIDE OPERATIONS", False, False),
    (24.0, 2.0, "trailerveg.mp4", True, "ONE MORE BREACH", False, False),
    (0, 4.0, ending, False, None, False, False),
]
manifest = []
cursor = 0.0
for index, (start, duration, source, crop, caption, rebrand, block_count) in enumerate(segments):
    output = WORK / f"part_{index:02d}.mp4"
    still = isinstance(source, Path)
    args = ["-loop", "1", "-i", source] if still else ["-ss", start, "-i", SOURCE / source]
    if caption or rebrand or block_count:
        args += ["-i", overlay(f"overlay_{index}", caption, rebrand, block_count)]
        vf = "crop=1360:765:20:150,scale=1920:1080,setsar=1" if crop else "scale=1920:1080,setsar=1"
        args += ["-filter_complex", f"[0:v]{vf}[base];[base][1:v]overlay=0:0[v]", "-map", "[v]"]
    else:
        args += ["-vf", "scale=1920:1080,setsar=1"]
    args += ["-t", duration, "-an", "-r", "30", "-c:v", "libx264", "-preset", "fast", "-crf", "19", "-pix_fmt", "yuv420p", "-threads", "4", output]
    run(args)
    manifest.append({"output_start": cursor, "duration": duration, "source": str(source), "source_start": start, "caption": caption})
    cursor += duration
    print(f"Rendered {index+1}/{len(segments)}", flush=True)
concat = WORK / "concat.txt"
concat.write_text("\n".join(f"file 'part_{i:02d}.mp4'" for i in range(len(segments))), encoding="utf-8")
run(["-f", "concat", "-safe", "0", "-i", concat, "-i", SOURCE / "trailerveg.mp4", "-map", "0:v:0", "-map", "1:a:0", "-c:v", "copy", "-af", f"afade=t=out:st={cursor-2}:d=2", "-c:a", "aac", "-b:a", "192k", "-t", cursor, "-movflags", "+faststart", HERE / "Data Breach Inc - Hacking Incremental - review cut.mp4"])
(HERE / "edit_decisions.json").write_text(json.dumps(manifest, indent=2), encoding="utf-8")
print(f"Finished {cursor:.1f}s review cut", flush=True)
