#!/bin/bash
# Build Astral Age: render frames + synth audio, assemble the vertical MP4,
# then make the 8-still keyframes sheet with the competition's exact commands.
set -e
cd "$(dirname "$0")"

python3 make_video.py
ffmpeg -y -v error -framerate 24 -i frames/frame_%04d.jpg -i audio.wav \
  -vf scale=1080:1920 -c:v libx264 -pix_fmt yuv420p -crf 20 -preset medium \
  -c:a aac -b:a 128k -shortest video.mp4
ffprobe -v error -show_entries format=duration,size -of default=nw=1 video.mp4

# keyframes.jpg: exactly the competition's commands (see README)
D=$(ffprobe -v error -show_entries format=duration -of csv=p=0 video.mp4)
for i in 0 1 2 3 4 5 6 7; do
  T=$(awk -v i=$i -v d="$D" 'BEGIN { printf "%.3f", (i + 0.5) * d / 8 }')
  ffmpeg -v error -y -ss "$T" -i video.mp4 -frames:v 1 \
    -vf "scale=248:441:force_original_aspect_ratio=decrease,pad=248:441:(ow-iw)/2:(oh-ih)/2:black" still-$i.png
done
ffmpeg -v error -y -i still-%d.png -vf "tile=4x2:padding=4:color=black" -frames:v 1 -q:v 3 keyframes.jpg
rm -f still-*.png
ls -la video.mp4 keyframes.jpg
python3 -c "
from PIL import Image
im = Image.open('keyframes.jpg')
print('keyframes:', im.size, 'bytes:', __import__('os').path.getsize('keyframes.jpg'))
"
