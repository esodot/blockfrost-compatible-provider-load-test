# Cardano Provider Load Test

JMeter load test for Cardano API providers **Blockfrost**, **Demeter**, **Iagon**, and **GeroWallet Nexus**.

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

# Available values: blockfrost, demeter, iagon, nexus
cardanoProvider=blockfrost

dmtrApiKey=ADD_HERE
bfApiKey=ADD_HERE
iagonApiKey=ADD_HERE
nexusApiKey=ADD_HERE
```

Make sure `run.sh` is executable:

```bash
chmod +x run.sh
```

The runner checks that `jmeter.properties` exists, that `cardanoProvider` is
`blockfrost`, `demeter`, `iagon`, or `nexus`, and that the selected provider's API key is
set instead of left as `ADD_HERE`.

## Test configuration

The **Performance Test** thread group uses 10 users, a 4-second ramp-up, and
5 loops, without an intentional pause between requests. Each provider runs the
same 15 GET requests per loop, for 750 requests per run (50 per endpoint),
including failed requests.

Nexus uses its [Blockfrost-compatible API](https://nexus.gerowallet.io/docs/blockfrost-compatibility)
at `https://nexus.gerowallet.io/api/v0` with a Cardano mainnet API key. Nexus
currently documents the account-root endpoint (`/accounts/{stake_address}`) as
unsupported, so that request is expected to fail. Other endpoints can also
return errors depending on the provider and data availability.

The ramp-up starts approximately 2 to 3 users per second; it does not limit
concurrency to 2 or 3 users. This is a sustained load test rather than a model of
a single wallet-add action, and it may trigger provider rate limits.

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

The script runs JMeter in non-GUI mode. Each run gets a new directory under
`results/`, containing a JTL file and an HTML report. Existing runs are not
overwritten or mixed together.

For example:

```text
Cardano provider: blockfrost
Running CLI performance test...
Results: results/blockfrost-20261205-155900-AbCd12/results.jtl
HTML report: results/blockfrost-20261205-155900-AbCd12/report/index.html
```

Open the printed HTML report path in a browser after the run completes. The
`results/` directory is ignored by Git.