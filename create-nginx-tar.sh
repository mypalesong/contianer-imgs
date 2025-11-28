#!/bin/bash
# Script to create nginx docker image tar file
# Usage: ./create-nginx-tar.sh [tag]
# Example: ./create-nginx-tar.sh latest
#          ./create-nginx-tar.sh 1.25-alpine

set -e

TAG="${1:-latest}"
OUTPUT_FILE="nginx-${TAG}.tar"

echo "Pulling nginx:${TAG}..."
docker pull nginx:${TAG}

echo "Saving to ${OUTPUT_FILE}..."
docker save nginx:${TAG} -o "${OUTPUT_FILE}"

echo "Done! Created ${OUTPUT_FILE}"
ls -lh "${OUTPUT_FILE}"

echo ""
echo "To load this image on another machine:"
echo "  docker load < ${OUTPUT_FILE}"
