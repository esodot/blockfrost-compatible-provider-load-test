#!/bin/bash

if [ ! -f jmeter.properties ]; then
    echo "Error: jmeter.properties not found. Copy jmeter.properties.example to jmeter.properties and add your API key." >&2
    exit 1
fi

PROVIDER=$(sed -n 's/^cardanoProvider=//p' jmeter.properties)

case "$PROVIDER" in
    blockfrost)
        API_KEY_NAME=bfApiKey
        ;;
    demeter)
        API_KEY_NAME=dmtrApiKey
        ;;
    iagon)
        API_KEY_NAME=iagonApiKey
        ;;
    *)
        echo "Error: cardanoProvider must be blockfrost, demeter, or iagon." >&2
        exit 1
        ;;
esac

API_KEY=$(sed -n "s/^${API_KEY_NAME}=//p" jmeter.properties)
if [ -z "$API_KEY" ] || [ "$API_KEY" = "ADD_HERE" ]; then
    echo "Error: ${API_KEY_NAME} must be set in jmeter.properties." >&2
    exit 1
fi

echo "Cardano provider: $PROVIDER"

if [ "$1" = "cli" ]; then
    echo "Running CLI performance test..."
    echo "Results: ${PROVIDER}-results.jtl"

    jmeter \
      -n \
      -q jmeter.properties \
      -t Cardano-BF-Compatible-Providers-Test.jmx \
      -l "${PROVIDER}-results.jtl"
else
    echo "Starting JMeter UI..."

    jmeter \
      -q jmeter.properties \
      -t Cardano-BF-Compatible-Providers-Test.jmx
fi