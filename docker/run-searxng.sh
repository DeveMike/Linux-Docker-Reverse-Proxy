#!/bin/bash
# Run SearXNG in Docker
mkdir -p "$HOME/searxng/config" "$HOME/searxng/data"
sudo docker run --name searxng --restart unless-stopped -d \
  -p 127.0.0.1:8080:8080 \
  -v "$HOME/searxng/config:/etc/searxng" \
  -v "$HOME/searxng/data:/var/cache/searxng" \
  -e SEARXNG_BASE_URL=http://195.148.21.19/salainenhakukone/ \
  docker.io/searxng/searxng:latest
