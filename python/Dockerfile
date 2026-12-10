FROM pangeo/base-image:2026.12.03

USER root

RUN wget https://code-server.dev/install.sh -O /tmp/install.sh && \
    sh /tmp/install.sh --version 4.149.1 && \
    rm /tmp/install.sh

USER $NB_USER

RUN code-server --install-extension ms-python.python && \
    code-server --install-extension ms-toolsai.jupyter && \
    code-server --install-extension charliermarsh.ruff

# Install dep-tools@v0.6.3 with --no-deps (runtime deps are in conda-lock.yml / requirements.txt;
# avoids botocore>=1.44 vs aiobotocore<1.43.118 conflict and re-introducing stackstac)
RUN ${NB_PYTHON_PREFIX}/bin/pip install --no-cache-dir --no-deps \
    git+https://github.com/digitalearthpacific/dep-tools.git@v0.6.3

# Install PyTorch with CUDA 12.9 wheels (works on CUDA 12/13 GPU nodes and falls back to CPU)
RUN ${NB_PYTHON_PREFIX}/bin/pip install --no-cache-dir \
    --index-url https://download.pytorch.org/whl/cu129 \
    --extra-index-url https://pypi.org/simple \
    torch==2.13.0+cu129 \
    torchvision==0.28.0+cu129
