# wgkex broker for the lab broker plane. LAB PROTOTYPE.
# Build context: the patched wgkex source (gateway/packer/wgkex-src), see build.sh.
FROM python:3.13-slim@sha256:168d3a5d10f2152f8e8d77b6843ac82c22a846cfefeef7afdf9aa630404e82a7
RUN apt-get update && apt-get install -y --no-install-recommends iproute2 \
	&& rm -rf /var/lib/apt/lists/*
COPY . /opt/wgkex/src
WORKDIR /opt/wgkex/src
RUN pip install --no-cache-dir -r requirements.txt
ENV PYTHONUNBUFFERED=1 WGKEX_CONFIG_FILE=/tmp/wgkex.yaml
CMD ["python", "-m", "wgkex.broker.app"]
