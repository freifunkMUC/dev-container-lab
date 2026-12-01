#!/bin/bash
# VerneMQ node of the broker plane, as in production (ffmuc-salt-public,
# stacks/docker04/wgkex). Runs as vernemq after net.sh set up eth1.
# Env: ADDR (a.b.c.d/28 of eth1), SEED (address of a cluster node to join).
set -eu
export HOME=/vernemq
ip=${ADDR%/*}

# Lab only, public on purpose. Keep in sync with wgkex.yaml and the overlay
# (gateway/packer/multipop/vars.yml).
cookie=ffmuc-lab-cookie
broker_password=lab-broker-password
worker_password=lab-worker-password

# The node name is the address the other nodes reach (clustering listener
# on eth1). 1883 on all addresses: the workers use the anycast on lo.
export DOCKER_VERNEMQ_NODENAME=$ip
export DOCKER_NET_INTERFACE=eth1
export DOCKER_VERNEMQ_LISTENER__TCP__DEFAULT=0.0.0.0:1883
export DOCKER_VERNEMQ_LISTENER__HTTP__METRICS=$ip:8888
export ERL_EPMD_ADDRESS="$ip,127.0.0.1"
export DOCKER_VERNEMQ_ALLOW_ANONYMOUS=off
export DOCKER_VERNEMQ_ALLOW_REGISTER_DURING_NETSPLIT=on
export DOCKER_VERNEMQ_ALLOW_PUBLISH_DURING_NETSPLIT=on
export DOCKER_VERNEMQ_ALLOW_SUBSCRIBE_DURING_NETSPLIT=on
export DOCKER_VERNEMQ_ALLOW_UNSUBSCRIBE_DURING_NETSPLIT=on
export DOCKER_VERNEMQ_PLUGINS__VMQ_PASSWD=on
export DOCKER_VERNEMQ_PLUGINS__VMQ_ACL=off
export DOCKER_VERNEMQ_PLUGINS__VMQ_DIVERSITY=on
export DOCKER_VERNEMQ_VMQ_DIVERSITY__WGKEX_ACL__FILE=/lab/wgkex-acl.lua

# start_vernemq edits vm.args, so render a copy. The cookie goes into a file
# (0400), not into vm.args or the environment: the command line stays clean.
(umask 077 && sed -e "s|@ADDR_TUPLE@|${ip//./,}|" /lab/vm.args.tpl > /vernemq/etc/vm.args)
(umask 277 && printf %s "${cookie}" > /vernemq/.erlang.cookie.new) && mv -f /vernemq/.erlang.cookie.new /vernemq/.erlang.cookie

# A node joins only once, at start: wait until the seed accepts cluster traffic.
if [ -n "${SEED:-}" ]; then
	export DOCKER_VERNEMQ_DISCOVERY_NODE=${SEED}
	until (exec 3<>"/dev/tcp/${SEED}/44053") 2>/dev/null; do sleep 2; done
fi
# Users are rewritten at every start. The names have a "-": use env, not export.
exec env "DOCKER_VERNEMQ_USER_WGKEX-BROKER=${broker_password}" \
	"DOCKER_VERNEMQ_USER_WGKEX-WORKER=${worker_password}" start_vernemq
