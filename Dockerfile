FROM rocker/r-ver:4.5.3
ARG CRAN_DATE=2026-03-28
ARG QUARTO_VERSION=1.9.36
ARG PYTHON_VERSION=3.14.3
WORKDIR /app
COPY pyproject.toml pyproject.toml
RUN <<EOF
    set -e
    ARCH=$(dpkg --print-architecture)
    apt-get update -y; apt-get upgrade -y; apt-get install wget time
    cd /tmp
    wget -nv https://github.com/quarto-dev/quarto-cli/releases/download/v${QUARTO_VERSION}/quarto-${QUARTO_VERSION}-linux-${ARCH}.deb
    dpkg -i quarto-${QUARTO_VERSION}-linux-${ARCH}.deb
    cd /app
    echo 'options(repos = c(CRAN = sprintf("https://packagemanager.posit.co/cran/'"${CRAN_DATE}"'/bin/linux/noble-%s/%s", R.version["arch"], substr(getRversion(), 1, 3))))' > ~/.Rprofile
    R -e "options(Ncpus = 4L); install.packages(c('SEQTaRget', 'tidyverse', 'quarto', 'tictoc', 'data.table.threads', 'remotes')); remotes::install_github('CausalInference/SEQTaRget', subdir = 'SEQTaRget')"
    wget -qO- https://astral.sh/uv/install.sh | sh
    export PATH="$HOME/.local/bin:$PATH"
    uv venv --python $PYTHON_VERSION
    uv pip install -r pyproject.toml
EOF
