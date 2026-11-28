#!/usr/bin/env bash
# Neden Kötü Şeyleri Daha Çok Düşünürüz? — 1080x1920, 30fps render + ses miksajı
# Kullanım: ./build.sh            (kareleri render et + MP4 üret)
#           SKIP_RENDER=1 ./build.sh   (var olan frames/ ile sadece encode)
set -euo pipefail
cd "$(dirname "$0")"

# ---- ffmpeg'i bul (sistemde yoksa imageio-ffmpeg kopyasını kullan) ----
if command -v ffmpeg >/dev/null 2>&1; then FF=ffmpeg;
elif [ -x tools/ffmpeg ]; then FF=tools/ffmpeg;
else FF=$(python3 -c "import imageio_ffmpeg; print(imageio_ffmpeg.get_ffmpeg_exe())"); fi
echo "ffmpeg: $FF"

OUT="output/neden-kotu-seyleri-daha-cok-dusunuruz_1080x1920.mp4"
mkdir -p output frames

# ---- 1) Kareler: headless Chrome, her kare window.seek(t) ----
if [ "${SKIP_RENDER:-0}" != "1" ]; then
  node render.mjs --out frames
fi
N=$(ls frames/f*.png | wc -l); echo "frames: $N"

# ---- 2) Ses efektleri: Openverse CC0 asılları varsa onları, yoksa sentez karşılıkları ----
pick(){ # pick <openverse-name> <synth-name>
  if [ -f "sfx/openverse/$1" ]; then echo "sfx/openverse/$1"; else echo "sfx/$2"; fi
}
WHOOSH=$(pick whoosh_deep.mp3 whoosh.wav)
CLOCK=$(pick clock_ticking.mp3 clock.wav)
PHONE=$(pick phone_vibration.mp3 phone.wav)
PAPER=$(pick paper_flip.mp3 paper.wav)
echo "sfx: $WHOOSH | $CLOCK | $PHONE | $PAPER"

# ---- 3) Miks + encode ----
# Anlatım loudnorm ile -15 LUFS'ye çekilir; efektler altında, az ve yerinde.
"$FF" -y -hide_banner \
  -framerate 30 -i frames/f%05d.png \
  -i assets/narration.mp3 \
  -i "$WHOOSH" -i "$CLOCK" -i "$PHONE" -i "$PAPER" -i "$PAPER" \
  -filter_complex "\
[1:a]loudnorm=I=-15:TP=-1.5:LRA=8,aresample=44100[voice];\
[2:a]adelay=10550|10550,atrim=0:2.6,afade=t=in:st=10.55:d=0.12,afade=t=out:st=12.65:d=0.45,volume=0.45[fx1];\
[3:a]adelay=8850|8850,atrim=0:2.2,afade=t=out:st=10.75:d=0.30,volume=0.13[fx2];\
[4:a]adelay=39550|39550,volume=0.50[fx3];\
[5:a]adelay=32250|32250,volume=0.35[fx4];\
[6:a]adelay=61850|61850,volume=0.30[fx5];\
[voice][fx1][fx2][fx3][fx4][fx5]amix=inputs=6:duration=first:dropout_transition=0:normalize=0,alimiter=limit=0.95,aresample=44100[aout]" \
  -map 0:v -map "[aout]" \
  -c:v libx264 -preset medium -crf 17 -pix_fmt yuv420p -r 30 \
  -c:a aac -b:a 192k -ar 44100 -t 63.87 -movflags +faststart \
  "$OUT"

# Poster karesi (t=2,90)
"$FF" -y -hide_banner -loglevel error -i frames/f00087.png output/poster.jpg
echo "DONE -> $OUT"
"$FF" -hide_banner -i "$OUT" 2>&1 | grep -E "Duration|Stream" || true
