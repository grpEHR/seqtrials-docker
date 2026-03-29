R -e "sessionInfo(); library(SEQTaRget); packageVersion('SEQTaRget'); quarto::quarto_version(); getOption('repos')"
quarto --version

if [ -d /app/.venv ]; then
    source /app/.venv/bin/activate
    python --version
    python -c "from importlib.metadata import version; print(version('pySEQTarget'))"
fi
