#!/usr/bin/bash

if [[ ! -f ".env" ]]; then
    ./generate-environment-variables.sh > ".env"
fi

set -a
source ".env"
set +a

./create-macvlan-bridge.sh
docker compose run --remove-orphans network-test &
sleep 1
echo "Test message from host" | ncat -tv "$MVT_CONTAINER_IP_ADDRESS" "$MVT_TEST_PORT" 2>&1 | sed -u 's/^/[Host] - /g'
ncat -ltv 0.0.0.0 -p "$MVT_TEST_PORT" 2>&1 | sed -u 's/^/[Host] - /g'
docker compose down --remove-orphans
