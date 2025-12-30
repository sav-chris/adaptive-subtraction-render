#!/bin/sh
set -e

povray /src/waterblocks.pov +O/data/waterblocks.png -D +W1920 +H1080 +Q11 +KFI0 +KFF200 +KI0.0 +KF1.0

ffmpeg -framerate 30 -i /data/waterblocks%03d.png -c:v libx264 -pix_fmt yuv420p /data/output.mp4

povray /src/waterblocks-frame.pov +O/data/waterblocks.png -D +W1920 +H1080 +Q11 

