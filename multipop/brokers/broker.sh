#!/bin/sh
# wgkex broker: write its config, then run it. Env: MQTT (its VerneMQ node).
set -eu
key=$(sed -n 2p /sec/lab-node-config.sec)
sed -e "s|@MQTT@|${MQTT}|" -e "s|@SIGNING_KEY@|${key}|" /lab/wgkex.yaml > /tmp/wgkex.yaml
# The broker exits if MQTT is down at start. VerneMQ starts slowly and
# a node restarts its listeners when it joins the cluster. Thus wait for MQTT
# and start the broker again when it exits (as prod: restart always).
while :; do
	until python -c "import socket; socket.create_connection(('${MQTT}', 1883), 2)" 2>/dev/null; do
		sleep 2
	done
	python -m wgkex.broker.app || echo "broker.sh: broker exited ($?), start again in 2 s" >&2
	sleep 2
done
