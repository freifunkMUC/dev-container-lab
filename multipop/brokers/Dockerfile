# wgkex broker for the lab broker plane. LAB PROTOTYPE.
# Build context: the patched wgkex source (gateway/packer/wgkex-src), see build.sh.
FROM python:3.15-slim@sha256:08a4c22c92b79ec821a7ad49768480039ee5b7accac3955228e75366e30abc8e
RUN apt-get update && apt-get install -y --no-install-recommends iproute2 \
	&& rm -rf /var/lib/apt/lists/*
COPY . /opt/wgkex/src
WORKDIR /opt/wgkex/src
RUN pip install --no-cache-dir -r requirements.txt
ENV PYTHONUNBUFFERED=1 WGKEX_CONFIG_FILE=/tmp/wgkex.yaml
CMD ["python", "-m", "wgkex.broker.app"]
