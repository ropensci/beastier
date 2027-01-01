# Recipe for the Docker image of beastier, with BEAST2 installed.
# GitHub Actions builds and uploads it, see
# .github/workflows/create_docker_image.yaml
#
# Build:
#   ./scripts/build_docker_image.sh
# Test:
#   ./scripts/test_docker_image.sh beastier
# Run the uploaded image:
#   docker run --rm --interactive --tty richelbilderbeek314/beastier

FROM ubuntu:24.04

LABEL org.opencontainers.image.title="beastier" \
  org.opencontainers.image.description="The beastier and beastierinstall R packages, with BEAST2 installed" \
  org.opencontainers.image.authors="Richel Bilderbeek" \
  org.opencontainers.image.source="https://github.com/ropensci/beastier" \
  org.opencontainers.image.url="https://docs.ropensci.org/beastier" \
  org.opencontainers.image.licenses="GPL-3.0"

# The R packages that beautier, beastier and beastierinstall need
RUN apt-get update \
  && apt-get install --yes --no-install-recommends \
    ca-certificates \
    default-jre-headless \
    git \
    r-base-core \
    r-cran-ape \
    r-cran-knitr \
    r-cran-phangorn \
    r-cran-purrr \
    r-cran-rappdirs \
    r-cran-readr \
    r-cran-rjava \
    r-cran-rlang \
    r-cran-seqinr \
    r-cran-sessioninfo \
    r-cran-stringr \
    r-cran-tibble \
    r-cran-xml2 \
  && rm -rf /var/lib/apt/lists/*

ENV LANG=C.UTF-8

# BEAST2 is installed in, and found at, the default folder of beastier,
# which is the R user data folder. Here, that folder is the same for all users
ENV XDG_DATA_HOME=/opt/beastier

COPY . /tmp/beastier
RUN git clone --depth 1 --branch develop https://github.com/ropensci/beautier /tmp/beautier \
  && git clone --depth 1 https://github.com/richelbilderbeek/beastierinstall /tmp/beastierinstall \
  && R CMD INSTALL /tmp/beautier \
  && R CMD INSTALL /tmp/beastier \
  && R CMD INSTALL /tmp/beastierinstall \
  && Rscript -e 'beastierinstall::install_beast2()' \
  && rm -rf /tmp/beautier /tmp/beastier /tmp/beastierinstall /opt/beastier/*.tgz

CMD ["R"]
