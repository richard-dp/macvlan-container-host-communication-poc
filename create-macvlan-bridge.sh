#!/usr/bin/bash

if [[ ! -f ".env" ]]; then
    ./generate-environment-variables.sh > ".env"
fi

set -a
source ".env"
set +a

sudo bash <<EOF
ip link delete "$MVT_MACVLAN_NAME" 2> /dev/null

# Create a macvlan interface on the host and assign it an IP address from the same subnet as the containers
ip link add "$MVT_MACVLAN_NAME" link "$MVT_HOST_INTERFACE" type macvlan mode bridge
ip addr add "$MVT_CONTAINER_SUBNET_START/32" dev "$MVT_MACVLAN_NAME"
ip link set "$MVT_MACVLAN_NAME" up

# Set up the necessary routes to ensure traffic to the macvlan subnet is directed through the new interface.
ip route add "$MVT_CONTAINER_SUBNET_RANGE" dev "$MVT_MACVLAN_NAME"
EOF
