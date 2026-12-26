# wgkex broker for the lab broker plane. LAB PROTOTYPE.
# Build context: the patched wgkex source (gateway/packer/wgkex-src), see build.sh.
FROM python:3.13-slim@sha256:8ecf205d1da0963036b80808e1d91b2a92c6eb305ecf9e663b5b4934e33d0f1f
RUN apt-get update && apt-get install -y --no-install-recommends iproute2 \
	&& rm -rf /var/lib/apt/lists/*
COPY . /opt/wgkex/src
WORKDIR /opt/wgkex/src
RUN pip install --no-cache-dir -r requirements.txt
ENV PYTHONUNBUFFERED=1 WGKEX_CONFIG_FILE=/tmp/wgkex.yaml
CMD ["python", "-m", "wgkex.broker.app"]
