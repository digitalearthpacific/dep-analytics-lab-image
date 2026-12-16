build-python:
	cd python && \
	docker build --target base --tag=ghcr.io/digitalearthpacific/dep-python:2024.03.22 .

build-pytorch:
	cd python && \
	docker build --target pytorch --tag=ghcr.io/digitalearthpacific/dep-analytics-lab-image-pytorch:latest .

lock-python:
	cd python && \
	conda-lock -f environment.yml --lockfile conda-lock.yml -p linux-64
