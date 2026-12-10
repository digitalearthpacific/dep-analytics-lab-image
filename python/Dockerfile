FROM pangeo/base-image:2024.03.22

USER root

RUN wget https://code-server.dev/install.sh -O /tmp/install.sh && \
    sh /tmp/install.sh --version 4.149.1 && \
    rm /tmp/install.sh

USER $NB_USER

RUN code-server --install-extension ms-python.python && \
    code-server --install-extension ms-toolsai.jupyter && \
    code-server --install-extension charliermarsh.ruff

# Install dep-tools@v0.6.3 with --no-deps (runtime deps are in conda-lock.yml / requirements.txt;
# avoids botocore>=1.44 vs aiobotocore conflict and keeps numpy 1.26 / pandas 2.3 / xarray 2025.7 intact)
RUN ${NB_PYTHON_PREFIX}/bin/pip install --no-cache-dir --no-deps \
    git+https://github.com/digitalearthpacific/dep-tools.git@v0.6.3
