#!/usr/bin/bash

MVT_MACVLAN_NAME="macvlan-test"
HOST_SUBNET_IP_SUFFIX="0"
CONTAINER_SUBNET_IP_SUFFIX="128"
CONTAINER_IP_SUFFIX="129"
CONTAINER_SUBNET_CIDR_NOTATION="26"
MVT_TEST_PORT="3000"

echo "MVT_MACVLAN_NAME=$MVT_MACVLAN_NAME"
echo "MVT_TEST_PORT=$MVT_TEST_PORT"

## Resolve physical host interface
# Try to find an active interface with a carrier (i.e. physically connected)
iface=$(ip -o link show up | awk -F': ' '{print $2}' | grep -E '^(en|eth|wl)' | head -n1)

# If not found, fall back to any ethernet/wifi interface
if [[ -z "$iface" ]]; then
    iface=$(ip -o link show | awk -F': ' '{print $2}' | grep -E '^(en|eth|wl)' | head -n1)
fi

if [[ -n "$iface" ]]; then
    MVT_HOST_INTERFACE="$iface"
    echo "MVT_HOST_INTERFACE=$MVT_HOST_INTERFACE"
else
    echo "No Ethernet or Wi-Fi interface found" >&2
    exit 1
fi

## Resolve host ip address
MVT_HOST_IP_ADDRESS=$(ip -4 addr show "$iface" 2>/dev/null | awk '/inet / {print $2}' | cut -d'/' -f1 | head -n1)
echo "MVT_HOST_IP_ADDRESS=$MVT_HOST_IP_ADDRESS"

## Resolve host gateway
MVT_HOST_GATEWAY=$(ip route | awk '/default/ {print $3}')
echo "MVT_HOST_GATEWAY=$MVT_HOST_GATEWAY"

## Resolve derived ip addresses for container
HOST_SUBNET_PREFIX="$(echo "$MVT_HOST_IP_ADDRESS" | awk -F. '{OFS="."; $NF=""; print $1,$2,$3}' | sed 's/ $//')"

MVT_HOST_SUBNET_START="$HOST_SUBNET_PREFIX.$HOST_SUBNET_IP_SUFFIX"
echo "MVT_HOST_SUBNET_START=$MVT_HOST_SUBNET_START"

MVT_CONTAINER_SUBNET_START="$HOST_SUBNET_PREFIX.$CONTAINER_SUBNET_IP_SUFFIX"
echo "MVT_CONTAINER_SUBNET_START=$MVT_CONTAINER_SUBNET_START"

MVT_CONTAINER_SUBNET_RANGE="$HOST_SUBNET_PREFIX.$CONTAINER_SUBNET_IP_SUFFIX/$CONTAINER_SUBNET_CIDR_NOTATION"
echo "MVT_CONTAINER_SUBNET_RANGE=$MVT_CONTAINER_SUBNET_RANGE"

MVT_CONTAINER_IP_ADDRESS="$HOST_SUBNET_PREFIX.$CONTAINER_IP_SUFFIX"
echo "MVT_CONTAINER_IP_ADDRESS=$MVT_CONTAINER_IP_ADDRESS"
