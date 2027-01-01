#!/bin/bash
#
# Build the Docker image called `beastier`
# from the recipe `Dockerfile`
#
# Usage:
#
# ./scripts/build_docker_image.sh
#
#
docker build --tag beastier .
