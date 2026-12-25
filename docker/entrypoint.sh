#!/bin/sh
# Starts the core. The data folder is the volume /var/lib/amir-vpn.
# The first start opens the panel and the proxy to the network
# (amir-vpn-core -setup-server) and prints the logins.
set -eu

data=/var/lib/amir-vpn
mkdir -p "$data"
if [ ! -f "$data/config.json" ]; then
  amir-vpn-core -data-dir "$data" -setup-server=-
fi
exec amir-vpn-core -plain -data-dir "$data"
