#!/bin/bash
# Generate HLS files continuously
ffmpeg -re -i /opt/media/kubecon.mp4 -c:v libx264 -c:a aac -f hls \
  -hls_time 10 -hls_list_size 5 -hls_flags delete_segments index.m3u8 &

# Start nginx in foreground
nginx -g 'daemon off;'
