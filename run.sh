#!/bin/bash
podman rm -f homelab-dashboard 2>/dev/null
podman run -d \
  --name homelab-dashboard \
  -p 8080:80 \
  -v ~/homelab-dashboard/site:/usr/share/nginx/html:Z \
  docker.io/library/nginx:latest
