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
    nexus)
        API_KEY_NAME=nexusApiKey
        ;;
    *)
        echo "Error: cardanoProvider must be blockfrost, demeter, iagon, or nexus." >&2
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
    if ! mkdir -p results; then
        echo "Error: could not create results directory." >&2
        exit 1
    fi
    RUN_DIR=$(mktemp -d "results/${PROVIDER}-$(date +%Y%m%d-%H%M%S)-XXXXXX") || {
        echo "Error: could not create a directory for this run." >&2
        exit 1
    }

    echo "Running CLI performance test..."
    echo "Results: ${RUN_DIR}/results.jtl"
    echo "HTML report: ${RUN_DIR}/report/index.html"

    jmeter \
      -n \
      -q jmeter.properties \
      -t Cardano-BF-Compatible-Providers-Test.jmx \
      -l "${RUN_DIR}/results.jtl" \
      -e \
      -o "${RUN_DIR}/report"
else
    echo "Starting JMeter UI..."

    jmeter \
      -q jmeter.properties \
      -t Cardano-BF-Compatible-Providers-Test.jmx
fi