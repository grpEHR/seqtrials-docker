FROM rocker/r-ver:4.6.0
ARG CRAN_DATE=2026-04-23
ARG QUARTO_VERSION=1.9.37
RUN <<EOF
    ARCH=$(dpkg --print-architecture)
    apt-get update -y; apt-get upgrade -y; apt-get install -y --no-install-recommends wget time gocryptfs fuse3
    cd tmp
    wget -nv https://github.com/quarto-dev/quarto-cli/releases/download/v${QUARTO_VERSION}/quarto-${QUARTO_VERSION}-linux-${ARCH}.deb
    dpkg -i quarto-${QUARTO_VERSION}-linux-${ARCH}.deb
    echo 'options(repos = c(CRAN = sprintf("https://packagemanager.posit.co/cran/'"${CRAN_DATE}"'/bin/linux/noble-%s/%s", R.version["arch"], substr(getRversion(), 1, 3))))' > ~/.Rprofile
    R -e "options(Ncpus = 4L); install.packages(c('SEQTaRget', 'tidyverse', 'quarto', 'tictoc', 'data.table.threads', 'remotes')); remotes::install_github('CausalInference/SEQTaRget', subdir = 'SEQTaRget')"
EOF
