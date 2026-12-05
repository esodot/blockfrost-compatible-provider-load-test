# Cardano Provider Load Test

JMeter load test for comparing the Cardano API providers **Blockfrost**, **Demeter**, and **Iagon** using the same API requests and test configuration.

## Requirements

- Apache JMeter 5.6.3
- Java 17
- JMeter available in your `PATH`

Check the installed versions:

```bash
java -version
jmeter --version
```

> Java 17 is recommended for this test setup. Java 26 is not compatible with the Groovy version bundled with JMeter 5.6.3.

## Setup

Run the following commands from the repository root. Create your local JMeter
configuration from the provided example:

```bash
cp jmeter.properties.example jmeter.properties
```

Edit `jmeter.properties`:

```properties
resultcollector.action_if_file_exists=APPEND

# Available values: blockfrost, demeter, iagon
cardanoProvider=blockfrost

dmtrApiKey=ADD_HERE
bfApiKey=ADD_HERE
iagonApiKey=ADD_HERE
```

Make sure `run.sh` is executable:

```bash
chmod +x run.sh
```

The runner checks that `jmeter.properties` exists, that `cardanoProvider` is
`blockfrost`, `demeter`, or `iagon`, and that the selected provider's API key is
set instead of left as `ADD_HERE`.

## Start JMeter UI

Run:

```bash
./run.sh
```

The script:

1. Reads the selected `cardanoProvider` from `jmeter.properties`
2. Prints the selected provider
3. Loads the local properties
4. Opens the JMeter test plan in the JMeter UI

Example:

```text
Cardano provider: iagon
Starting JMeter UI...
```

The test can then be started using the JMeter **Start** button.

## Run Load Test from CLI

Run:

```bash
./run.sh cli
```

The script runs JMeter in non-GUI mode and writes the measurements to a provider-specific result file.

For example:

```text
Cardano provider: blockfrost
Running CLI performance test...
Results: blockfrost-results.jtl
```

Depending on the configured provider, the result file is:

```text
blockfrost-results.jtl
demeter-results.jtl
iagon-results.jtl
```