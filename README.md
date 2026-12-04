# Client–Server Instrumentation Architecture

A LabVIEW proof of concept for integrating standalone instruments with a centralized client, acquiring measurement data, and transporting it over TCP/IP using a common JSON message format.

## Table of Contents

* [Overview](#overview)
* [Objectives](#objectives)
* [Quick start: using the application](#quick-start-using-the-application)
* [High-level architecture](#high-level-architecture)
* [Communication design](#communication-design)
* [Connection monitoring and error handling](#connection-monitoring-and-error-handling)
* [User interface](#user-interface)
* [Technology](#technology)
* [Current proof-of-concept scope](#current-proof-of-concept-scope)
* [Potential extensions](#potential-extensions)
* [Relevance to laboratory instrument integration](#relevance-to-laboratory-instrument-integration)
* [Status](#status)

## Overview

This project explores a reusable approach to instrument integration. Each instrument is managed by an independent server application. The server handles instrument-specific communication and acquisition, then exposes measurement data to a central client through a consistent network protocol.

The initial example consists of an Agilent 34401A instrument-server application and a separate `Client.vi`. The server front panel provides instrument configuration, acquisition controls, connection status, and a local measurement graph. The client front panel displays measurements received from the server.

The Client.vi and Agilent 34401 Server.vi demonstrate the application layout and data flow, not verification of every displayed measurement function against physical hardware.

[↑ Back to Table of Contents](#table-of-contents)

## Objectives

* Run instrument servers independently of the central client.
* Separate instrument-specific acquisition from centralized data handling.
* Establish persistent TCP/IP connections between the client and instrument servers.
* Use a common JSON structure for single measurements and batches of measurements.
* Frame messages so complete application messages can be reconstructed from TCP's byte stream.
* Monitor connection health and coordinate communication recovery.
* Provide straightforward server and client user interfaces.
* Create a foundation that can be extended to additional instruments and communication interfaces.

[↑ Back to Table of Contents](#table-of-contents)

## Quick start: using the application

The current proof of concept uses an Agilent 34401A server and a separate client application.

1. **Launch the instrument server.** Open and run `Agilent 34401 Server.vi`. The server initializes its communication endpoint and waits for a client connection.
2. **Choose the operating mode.** Select **Simulation** mode to exercise the application without a connected instrument. For hardware operation, select the **Real** mode and choose the instrument's VISA resource.
3. **Configure the measurement.** If using **Real** mode, select the measurement function and set the acquisition parameters available on the server front panel, such as trigger count, samples per trigger, range, slope, and trigger delay.
4. **Launch the client.** Run `Client.vi`. The client initiates the connection to the server. Confirm that the server indicates **Connected**.
5. **Start acquisition.** Click **Acquire** on the server front panel. The server acquires or simulates the measurements, displays them locally, and sends measurement messages to the client for display.
6. **Exit the applications.** Stop or exit the client and server using their front-panel controls when finished.

> **Tip:** Start the server before the client for the simplest first-time test. The server is designed to wait for the client, so it does not need the client to be running when it starts.

[↑ Back to Table of Contents](#table-of-contents)

## High-level architecture

```mermaid
flowchart LR
    subgraph S["Instrument Server (Independent App)"]
        direction TB
        SUI["Server UI"]
        INST["Instrument I/O<br/>(NI-VISA / SCPI)"]
        SQMH["QMH Execution &<br/>Acquisition Loop"]
        SJSON["JSON Serializer"]
        STX["TCP Write Loop"]
        SRX["TCP Read Loop"]
        SCM["Server Connection<br/>Manager"]

        SUI -->|"User commands"| SQMH
        INST <-->|"Hardware I/O"| SQMH
        SQMH -->|"Measurement data"| SJSON --> STX
        SRX -->|"Incoming commands"| SQMH
        SRX <--> SCM
        STX <--> SCM
    end

    subgraph C["Central Client"]
        direction TB
        CTX["TCP Write Loop"]
        CRX["TCP Read Loop"]
        CCM["Client Connection<br/>Manager"]
        PARSE["JSON Parser &<br/>Message Router"]
        CQMH["Client QMH /<br/>UI Display"]

        CTX <--> CCM
        CCM <--> CRX
        CRX --> PARSE --> CQMH
        CQMH -->|"Heartbeat / commands"| CTX
    end

    STX -->|"Persistent TCP Stream<br/>(Length-Prefixed JSON)"| CRX
    CTX -->|"Heartbeat / Control<br/>(Length-Prefixed JSON)"| SRX
```

### Instrument server

Each server owns its instrument-specific responsibilities:

* Manage the instrument communication session and configuration.
* Acquire measurements and handle instrument responses.
* Provide local configuration and acquisition controls.
* Display local measurement data and server connection status.
* Convert instrument data into the common message format.
* Send measurements and status messages to the client.

The server is designed to start independently, initialize its listening endpoint, and wait for a client connection.

### Central client

The client initiates a connection to each instrument server. It is responsible for:

* Establishing and monitoring server connections.
* Receiving and decoding framed TCP messages.
* Parsing JSON and routing messages according to their type.
* Displaying measurements received from connected servers.
* Providing a foundation for future multi-instrument aggregation, storage, and monitoring.

This separation allows additional instrument servers to be added without moving their instrument-specific acquisition logic into the client.

[↑ Back to Table of Contents](#table-of-contents)

## Communication design

### TCP connection model

The client initiates the connection. The server maintains a listening endpoint and accepts the incoming client connection. Once connected, communication is bidirectional:

* **Server to client:** measurements, status messages, and heartbeat acknowledgments.
* **Client to server:** heartbeat messages and potential future commands or configuration requests.

A persistent connection is used rather than opening a new connection for every measurement. The server's listener reference and accepted client-connection reference have separate lifecycles.

### Message framing

TCP is a byte stream; it does not preserve application message boundaries. The application uses a length-prefixed format:

```text
[4-byte payload length][UTF-8 JSON payload]
```

The four-byte length is an unsigned, big-endian integer representing the payload byte count only. It excludes the header.

The receiver:

1. Reads exactly four bytes for the header.
2. Decodes the big-endian payload length.
3. Validates the length against an application-defined maximum.
4. Reads exactly that many payload bytes.
5. Passes the complete JSON payload to the parser.

The read logic accounts for partial TCP reads by accumulating received bytes until the requested count is reached or a timeout/error condition occurs.

Each application message is framed separately. Multiple TCP writes may be delivered together at the socket level; the length header allows the receiver to identify and separate each message.

### JSON message format

Messages use a common envelope with a `type` field. Other fields depend on the message type.

Example measurement message:

```json
{
  "type": "MEASUREMENT",
  "instrument_id": "ENVIRONMENTAL_01",
  "timestamp": "2026-11-30T14:30:00.125Z",
  "measurements": [
    {
      "name": "Temperature",
      "channel_id": "TC_01",
      "value": 92.5,
      "unit": "degC"
    },
    {
      "name": "Temperature",
      "channel_id": "TC_02",
      "value": 1.7,
      "unit": "degC"
    }
  ]
}
```

A measurement message can contain one reading or an array of readings. This supports instruments that return a single value as well as instruments that return multiple channels or batches.

Example heartbeat messages:

```json
{
  "type": "HEARTBEAT"
}
```

```json
{
  "type": "HEARTBEAT_ACK"
}
```

The common envelope is intended to remain consistent across instrument servers. Each server translates its instrument's native response into the shared measurement representation. A `channel_id` can distinguish channels that share the same measurement name.

[↑ Back to Table of Contents](#table-of-contents)

## Connection monitoring and error handling

The proof of concept includes heartbeat-based connection monitoring:

* The client periodically sends a `HEARTBEAT`.
* The server responds with `HEARTBEAT_ACK`.
* The client monitors elapsed time since the last valid acknowledgment.
* The server can monitor elapsed time since the last valid heartbeat.
* A watchdog timeout indicates that the connection should be treated as unhealthy and that the connection manager should coordinate recovery.

TCP read timeouts and heartbeat timeouts are different. A TCP read timeout can occur while the connection remains valid; it does not, by itself, prove that the peer disconnected. Connection lifecycle decisions belong to the connection manager rather than individual read or write operations.

Communication responsibilities are separated into:

* **Read loop:** receives and reconstructs complete framed messages.
* **Write loop:** serializes outgoing messages and performs TCP writes.
* **Connection manager:** owns connection setup, monitoring, shutdown, and reconnection coordination.

The loops use queue-driven coordination. Read operations are repeated deliberately through the queue/state mechanism. Write operations wait for outgoing messages rather than continuously transmitting.

[↑ Back to Table of Contents](#table-of-contents)

## User interface

### Instrument server UI

The server front panel provides:

* Instrument identity and operating mode, including the current Simulation mode.
* VISA resource selection and measurement-function configuration.
* Acquisition settings such as trigger count, samples per trigger, slope, and timeout.
* Range and trigger-delay settings.
* Server connection status.
* A local measurement graph and acquisition control.

The server UI is focused on operating and monitoring the instrument locally.

### Client UI

The client front panel provides a simplified view of measurements received from the server. The current example displays temperature values and provides an exit control. This interface can be expanded into a centralized operator view for multiple connected instruments.

[↑ Back to Table of Contents](#table-of-contents)

## Technology

* **LabVIEW:** application development, instrument integration, acquisition, UI, and TCP communication.
* **VISA:** instrument I/O abstraction for supported interfaces and drivers.
* **TCP/IP:** persistent client/server transport.
* **JSON:** structured, instrument-independent message payloads.
* **LabVIEW queues:** coordination of communication-loop work and outgoing messages.

Physical interfaces, instrument commands, and measurement capabilities must be verified for each instrument model and configuration. The simulated demonstration is not evidence that a particular physical connection or measurement function has been validated.

[↑ Back to Table of Contents](#table-of-contents)

## Current proof-of-concept scope

The project demonstrates or is being developed around:

* Separate client and instrument-server LabVIEW applications.
* A server-side instrument configuration and acquisition UI.
* A client-side measurement display.
* TCP client/server communication.
* Separate message construction and transmission for measurement and heartbeat acknowledgment messages.
* Four-byte big-endian message-length framing.
* Exact-byte reads that account for partial TCP delivery.
* JSON message parsing and routing.
* Heartbeat-based connection monitoring and connection lifecycle handling.

This is a proof of concept, not a production-ready enterprise data-preservation system. Central database persistence, enterprise backup integration, authentication/authorization, audit trails, formal validation, and regulated-record controls are not represented as completed capabilities.

[↑ Back to Table of Contents](#table-of-contents)

## Potential extensions

1. **Additional instrument servers:** add instrument-specific server applications while retaining shared transport and message conventions.
2. **Additional interfaces:** assess and implement VISA, RS-232/RS-485, GPIB, USB, Ethernet, or serial-to-Ethernet gateways where supported by the instrument.
3. **Centralized persistence:** add client-side storage for measurement records and associated metadata.
4. **Data preservation:** transfer original instrument-generated files where available, preserve source timestamps and metadata, and deliver files to approved centralized storage.
5. **Operational monitoring:** add structured logs, error history, connection-health reporting, and notifications for failed acquisition or transfer.
6. **Multi-instrument management:** manage multiple independent server connections through the central client.
7. **Deployment and security:** define configuration management, network security, access controls, backup, and operational support requirements.

These are potential next steps, not claims that the current proof of concept already implements them.

[↑ Back to Table of Contents](#table-of-contents)

## Relevance to laboratory instrument integration

This project explores technical problems relevant to legacy laboratory and manufacturing instrument integration:

* Separating instrument-specific communication from centralized data handling.
* Connecting standalone instruments to a networked application.
* Normalizing different instrument outputs into a common data structure.
* Handling asynchronous communication and TCP stream framing.
* Detecting communication failures and coordinating recovery.
* Supporting multiple instruments through independently managed servers.
* Providing a foundation for automated acquisition and centralized preservation.

A production deployment would still require instrument-by-instrument feasibility assessment, verification against vendor documentation and physical hardware, evaluation of data-integrity and retention requirements, and agreement with the client's IT and Quality organizations.

[↑ Back to Table of Contents](#table-of-contents)

## Status

Proof of concept / active development.

This repository is an engineering demonstration of a client/server architecture and communication approach. Hardware-specific capabilities, supported instrument functions, deployment requirements, and production data-preservation controls must be verified and documented before operational use.

[↑ Back to Table of Contents](#table-of-contents)