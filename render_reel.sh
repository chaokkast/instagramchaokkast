#!/bin/sh
# Uso: ./render_reel.sh AAAA-MM-DD_faltan_NNNN   -> reels/AAAA-MM-DD_faltan_NNNN.mp4
# Imagen 1080x1080 centrada en lienzo vertical 1080x1920 (fondo #0e0e0e) + audio "Votaste Mal".
set -e
cd "$(dirname "$0")"
n="$1"
ffmpeg -y -loglevel error -loop 1 -framerate 30 -i "$n.png" -i audio/votaste_mal.mp3 \
  -filter_complex "[0:v]pad=1080:1920:0:420:color=0x0e0e0e,format=yuv420p[v]" \
  -map "[v]" -map 1:a -c:v libx264 -preset medium -tune stillimage -crf 20 -r 30 -g 30 \
  -c:a aac -b:a 192k -ar 48000 -shortest -movflags +faststart "reels/$n.mp4"
