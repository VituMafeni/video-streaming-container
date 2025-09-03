FROM ubuntu:24.04

# Install FFmpeg + Nginx
RUN apt-get update && \
    DEBIAN_FRONTEND=noninteractive apt-get install -y ffmpeg nginx && \
    rm -rf /var/lib/apt/lists/*

# Create media folder
RUN mkdir -p /opt/media
WORKDIR /opt/media

# Copy video
COPY /video/kubecon.mp4 /opt/media/

# Configure Nginx to serve HLS
RUN echo "server { \
    listen 8080; \
    location / { \
        root /opt/media; \
        types { application/vnd.apple.mpegurl m3u8; video/mp2t ts; } \
        add_header Cache-Control no-cache; \
    } \
}" > /etc/nginx/sites-available/default

# Expose HTTP port
EXPOSE 8080

# Use a script to start FFmpeg and Nginx in the foreground
COPY start.sh /start.sh
RUN chmod +x /start.sh

CMD ["/start.sh"]
