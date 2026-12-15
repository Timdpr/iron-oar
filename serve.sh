#!/bin/sh
# Run the app locally at http://localhost:8377
cd "$(dirname "$0")" && exec python3 -m http.server 8377 --bind 127.0.0.1
