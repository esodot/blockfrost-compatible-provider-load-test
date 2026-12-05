#!/bin/bash

PROVIDER=$(grep '^cardanoProvider=' jmeter.properties | cut -d= -f2)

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