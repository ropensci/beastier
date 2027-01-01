#!/bin/bash
#
# Test a Docker image of beastier:
# do a BEAST2 run in it, using both beastier and beastierinstall
#
# Usage:
#
# ./scripts/test_docker_image.sh [image_name]
#
# For example:
#
# ./scripts/test_docker_image.sh beastier
# ./scripts/test_docker_image.sh richelbilderbeek314/beastier
#
#
image_name="${1:-beastier}"
docker run --rm --interactive "${image_name}" Rscript - < scripts/test_docker_image.R
