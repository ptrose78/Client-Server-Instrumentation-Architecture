# Client-Server Instrumentation Architecture

A LabVIEW proof of concept for integrating standalone instruments with a
centralized client, acquiring measurement data, and transporting it over
TCP/IP using a common JSON message format.

## Table of Contents

-   [Overview](#overview)
-   [Objectives](#objectives)
-   [Demonstration Videos](#demonstration-videos)
-   [Quick start: using the
    application](#quick-start-using-the-application)
-   [High-level architecture](#high-level-architecture)
-   [Database persistence](#database-persistence)
-   [Configuration](#configuration)
-   [Communication design](#communication-design)
-   [Connection monitoring and error
    handling](#connection-monitoring-and-error-handling)
-   [Instrument server examples](#instrument-server-examples)
-   [User interface](#user-interface)
-   [Technology](#technology)
-   [Current proof-of-concept scope](#current-proof-of-concept-scope)
-   [Potential extensions](#potential-extensions)
-   [Relevance to laboratory instrument
    integration](#relevance-to-laboratory-instrument-integration)
-   [Status](#status)

## Overview

This project explores a reusable approach to instrument integration.
Each instrument is managed by an independent LabVIEW server application.
A server owns instrument-specific configuration, communication, and
acquisition. It exposes measurement data and status information to a
central client through a common TCP/IP protocol.

The project includes separate Agilent and Modbus server examples, along
with a central `Client.vi`. The Agilent server and Modbus servers are
structured around VISA communication and Modbus communication
respectively. Each includes simulated data acquisition for exercising
the application data flow without requiring live instrument
measurements.

The client is being developed to manage multiple independently
configured instrument servers. Each server can be started independently;
the client uses its configuration to determine which servers to connect
to. The architecture separates each instrument connection from the
client-level measurement display and routing.

This remains a proof of concept. Simulated acquisition demonstrates
software behavior and message transport; it does not establish that
physical instrument communication has been validated.

[↑ Back to Table of Contents](#table-of-contents)

## Demonstration Videos

### Demonstration 1 -- Independent Instrument Servers

Demonstrates the Modbus and Agilent 34401A server applications operating
independently, including their configurations and simulated data
acquisition.

[Watch Video: LabVIEW Instrument Integration \| Demonstrating
Independent Instrument
Servers](https://www.youtube.com/watch?v=2vNbPRN7fHU)

### Demonstration 2 -- Centralized Client and Data Acquisition

Demonstrates the centralized LabVIEW client connecting to both
instrument servers and receiving measurement data from each application.

[Watch Video: LabVIEW Instrument Integration \| Centralized Client and
Data Acquisition](https://www.youtube.com/watch?v=U1DVDq1SoUw)

[↑ Back to Table of Contents](#table-of-contents)

## Objectives

-   Run instrument servers independently of the central client.
-   Separate instrument-specific acquisition from centralized data
    handling.
-   Establish persistent TCP/IP connections between the client and
    instrument servers.
-   Support multiple configured instrument servers through independently
    managed connections.
-   Use a common JSON structure for single measurements and batches of
    measurements.
-   Frame messages so complete application messages can be reconstructed
    from TCP's byte stream.
-   Monitor connection health with heartbeat messages and
    acknowledgments.
-   Coordinate connection setup, communication loops, shutdown, and
    recovery.
-   Provide straightforward server and client user interfaces.
-   Create a foundation that can be extended to additional instruments
    and communication interfaces.

[↑ Back to Table of Contents](#table-of-contents)

## Quick start: using the application

The proof of concept includes Agilent and Modbus server examples and a
separate client application. Exact front-panel controls depend on the
selected server.

1.  **Configure the servers and client.** Review the relevant server
    configuration and the client's instrument connection configuration.
    Confirm that each configured server address and listening port
    matches the server being used.
2.  **Launch an instrument server.** Open and run the appropriate server
    VI, such as the Agilent server or Modbus server. The server
    initializes its instrument-side communication/configuration and its
    application-level TCP listening endpoint.
3.  **Select the acquisition mode.** Where supported, use simulation to
    exercise the acquisition and client data path without live
    instrument measurements. For hardware operation, configure the
    appropriate instrument interface and communication settings.
4.  **Launch the client.** Run `Client.vi`. The client uses its
    configuration to attempt connections to enabled instrument servers.
5.  **Start acquisition.** Use the server's acquisition control. The
    server acquires or simulates measurements, updates its local display
    where implemented, and sends measurement messages to the client.
6.  **Exit the applications.** Use the front-panel exit controls.
    Connection-manager shutdown and coordinated termination are part of
    the application lifecycle design.

Start the server before the client for the simplest initial test. The
server is designed to start independently and wait for a client
connection.

[↑ Back to Table of Contents](#table-of-contents)

## High-level architecture

### Instrument server

Each instrument server is an independent application. It owns the
instrument-specific responsibilities:

-   Load its server configuration.
-   Initialize and manage its instrument communication interface.
-   Acquire or simulate measurements.
-   Provide local configuration and acquisition controls.
-   Display local measurements and server connection status.
-   Convert instrument data into the common JSON message format.
-   Listen for a client connection and exchange framed messages over
    TCP.

The server's application-level TCP listener is separate from the
connection it uses to communicate with the physical instrument. For
example, a Modbus server can connect to a Modbus TCP instrument or
gateway on its instrument-side endpoint while separately listening for
the central client on its configured application port. Similarly, an
Agilent server can use a VISA resource for the instrument while exposing
a separate TCP listener to the client.

### Central client

The central client is responsible for:

-   Load the client configuration.
-   Determine which instrument servers are enabled.
-   Initiate and monitor a separate TCP connection to each configured
    server.
-   Receive and decode framed TCP messages.
-   Parse JSON and route messages according to their type.
-   Display measurements received from connected servers.
-   Route received measurements to a dedicated database loop for
    centralized SQLite persistence.
-   Use the separately maintained Universal Database Access Library
    (UDAL) for database operations.

The client-side design uses an asynchronous
`Instrument Connection Manager.vi` for each instrument connection. Each
manager is intended to own its own connection lifecycle and
communication resources, including its Connection Manager loop, TCP Read
loop, TCP Write loop, and heartbeat scheduler. The manager instances use
separate message queues so that commands and data for one instrument do
not interfere with another instrument's connection.

The client-level message handler retains the configuration and runtime
information needed to communicate with the individual managers.
Multi-instance lifecycle behavior and coordinated shutdown remain areas
of active development and testing.

[↑ Back to Table of Contents](#table-of-contents)

## Database persistence

The central client includes an initial SQLite persistence
implementation. Database operations are handled by a dedicated Database
Loop rather than being performed directly by the Message Handling Loop.
This keeps database work separate from the processing of incoming
instrument messages.

### Database architecture

The database data path is:

``` text
Instrument server
       |
       v
Client TCP communication
       |
       v
Message Handling Loop
       |
       +----> Update client measurement indicators
       |
       v
Database request queue
       |
       v
Database Loop
       |
       v
Universal Database Access Library (UDAL)
       |
       v
SQLite database
```

When the client receives a `Measurement Received` message, the Message
Handling Loop extracts the measurement data and routes it to the
Database Loop. The Database Loop processes the request independently and
uses UDAL to execute the SQLite operation.

### Database Loop

The Database Loop is an application-level component of the Client. Its
responsibilities currently include:

-   Initialize the SQLite database connection.
-   Create the `ServerRecords` table if it does not already exist.
-   Process measurement insertion requests.
-   Close the database connection during shutdown.

The loop separates database lifecycle and persistence operations from
instrument communication and UI/message handling.

### SQLite implementation

The initial `ServerRecords` table uses the following schema:

``` sql
CREATE TABLE IF NOT EXISTS ServerRecords (
    ID INTEGER PRIMARY KEY,
    Name TEXT NOT NULL,
    Value INTEGER NOT NULL,
    Unit TEXT
);
```

SQLite generates the `ID` value automatically when a row is inserted
without an explicit ID. The initial insertion operation uses a
parameterized statement:

``` sql
INSERT INTO ServerRecords (Name, Value, Unit)
VALUES (?, ?, ?);
```

Measurement values are passed to UDAL as parameter data rather than
being concatenated into the SQL statement. The current implementation
uses `DB Execute Non-Query.vi` from UDAL to execute the insertion.

The database is stored during development at `Data/Data.sqlite` in the
architecture project directory. The database file is runtime data and is
not part of the UDAL source library.

### UDAL dependency

The Client uses the Universal Database Access Library (UDAL), maintained
in its own GitHub repository and included in this project as a Git
submodule under `Shared/Database`.

This keeps the database library independently maintainable while
allowing the architecture project to pin and update the specific UDAL
revision it uses. The Client calls UDAL's public database API; database
implementation details remain within the library.

### Current database scope

The current implementation demonstrates creation of the SQLite table and
insertion of received measurement records. It is an initial persistence
path, not yet a complete data-management or production data-preservation
system. Query workflows, richer measurement metadata and relationships,
batch-oriented persistence, backup/retention policies, and
data-integrity requirements remain areas for further development and
verification.

[↑ Back to Table of Contents](#table-of-contents)

## Configuration

Configuration is separated by application responsibility.

### Client configuration

The client configuration is read from `ClientConfig.ini`. It includes
client communication/monitoring settings and an array of instrument
connection entries. Each instrument entry identifies the server to
connect to and includes fields such as:

-   Instrument ID
-   Instrument name
-   Instrument type
-   Server address
-   Server port
-   Enabled state

The server address and port refer to the instrument server's
application-level TCP listener. They are not necessarily the physical
instrument's address and port.

For example, a client may connect to a local Modbus server at
`127.0.0.1` on application port `5001` and an Agilent server at
`127.0.0.1` on application port `5002`. These are example development
settings, not fixed protocol requirements.

### Server configuration

Each server loads its own `ServerConfig.ini` through
`Read Server Configuration.vi`. The VI reads and populates the server
configuration data, including:

-   Server network settings, such as instrument identity and application
    listening port.
-   Instrument communication settings, such as communication type,
    instrument address/port, VISA resource, unit ID, and instrument
    timeout as applicable.
-   Acquisition settings, such as acquisition interval and other
    server-specific acquisition parameters.

The server configuration distinguishes the application's listening
endpoint from the physical instrument communication endpoint. The exact
instrument communication fields depend on the server and interface being
used.

[↑ Back to Table of Contents](#table-of-contents)

## Communication design

### TCP connection model

The client initiates the TCP connection. The server maintains a
listening endpoint and accepts the incoming client connection. Once
connected, communication is bidirectional:

-   **Server to client:** measurements, status messages, and heartbeat
    acknowledgments.
-   **Client to server:** heartbeat messages and supported control
    messages.

A persistent connection is used rather than opening a new connection for
every measurement. The server's listener reference and accepted
client-connection reference have separate lifecycles. The listener
remains available to accept a client connection; the accepted connection
reference is used for the active TCP data exchange.

Each instrument server has its own application listening port. The
client uses the corresponding configured server address and port to
connect to each server.

### Message framing

TCP is a byte stream. The application must implement its own
message-framing mechanism to identify and reconstruct complete messages
using a length-prefixed format:

``` text
[4-byte payload length][UTF-8 JSON payload]
```

The four-byte length is an unsigned, big-endian integer representing the
payload byte count only. It excludes the header.

The sender constructs one frame per application message. The receiver:

1.  Reads exactly four bytes for the header.
2.  Decodes the big-endian payload length.
3.  Reads exactly that many payload bytes.
4.  Passes only the JSON payload---not the header---to the JSON parser.

The exact-byte read logic accounts for partial TCP reads by accumulating
received bytes until the requested count is reached or a timeout/error
condition occurs. Header construction must occur exactly once per
message; the payload length must be based on the UTF-8 payload byte
count, not the character count.

### JSON message format

Messages use a common envelope with a `type` field. Other fields depend
on the message type.

Example measurement message:

``` json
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

A measurement message can contain one reading or an array of readings.
This supports instruments that return a single value as well as
instruments that return multiple channels or batches.

Example heartbeat messages:

``` json
{
  "type": "HEARTBEAT"
}
```

``` json
{
  "type": "HEARTBEAT_ACK"
}
```

The common envelope is intended to remain consistent across instrument
servers. Each server translates its instrument's native response into
the shared measurement representation. Message-specific fields can vary
while the common message type and framing convention remain consistent.

[↑ Back to Table of Contents](#table-of-contents)

## Connection monitoring and error handling

The communication design includes heartbeat-based connection monitoring:

-   The client periodically sends a `HEARTBEAT`.
-   The server responds with `HEARTBEAT_ACK`.
-   The client monitors elapsed time since the last valid
    acknowledgment.
-   A watchdog timeout indicates that communication should be treated as
    unhealthy and that the connection manager should coordinate
    recovery.

TCP read timeouts and heartbeat timeouts are different. A TCP read
timeout can occur while the connection remains valid; it does not, by
itself, prove that the peer disconnected. A heartbeat timeout is an
application-level indication that an expected response was not received
within the configured interval.

Communication responsibilities are separated into:

-   **Connection Manager loop:** owns connection setup and coordinates
    connection state, worker-loop lifecycle, shutdown, and reconnection.
-   **TCP Read loop:** receives and reconstructs complete framed
    messages.
-   **TCP Write loop:** serializes outgoing messages and performs TCP
    writes.
-   **Heartbeat scheduler:** periodically requests heartbeat
    transmission through the write path and participates in watchdog
    timing.

The Connection Manager is intended to be the authority for connection
lifecycle decisions. Individual read and write operations report errors;
they do not independently create competing connection lifecycles.
Recoverable read timeouts must be distinguished from errors that
indicate a closed or aborted connection.

The client uses separate manager/queue resources per instrument
connection. This isolates each server's read, write, heartbeat, and
connection-control activity. Reconnection and coordinated shutdown
behavior continue to be tested.

[↑ Back to Table of Contents](#table-of-contents)

## Instrument server examples

### Agilent server

The Agilent server example uses LabVIEW VISA for instrument
communication. Its server configuration includes the VISA resource and
instrument timeout, while the application-level TCP listener is
configured separately. The server supports simulated operation as well
as a hardware-oriented configuration path. Physical instrument behavior
must be verified with the actual instrument and interface.

### Modbus server

The Modbus server example separates its instrument-side Modbus
communication settings from its application-level TCP listener settings.
Its configuration can include the instrument address, Modbus port, unit
ID, and instrument timeout, along with the server's own listening port
for the central client.

A simulated acquisition mode has been added to the Modbus server. It
generates simulated pressure measurements, updates the local **Pressure
(psig) vs. Sample Number** graph, and makes the simulated acquisition
data available to the client through the server communication path. This
provides a way to exercise the acquisition/display/transport workflow
without relying on a live Modbus instrument.

Simulated data is test data. It should not be interpreted as a
measurement from a physical pressure instrument.

[↑ Back to Table of Contents](#table-of-contents)

## User interface

### Instrument server UI

Server front panels provide instrument-specific configuration and
operation controls, connection status, and local measurement display.
The available controls vary by server.

The Modbus server front panel includes Modbus connection controls and
register/object views, a connection status indicator, a
pressure-versus-sample-number graph, and an **Acquire Simulated Data**
control. The Agilent server front panel provides VISA-oriented
configuration and measurement controls, along with acquisition and
display functions.

### Client UI

The client front panel provides a centralized view of measurements
received from instrument servers and an exit control. The client-side
connection architecture is being extended to support multiple
independently configured servers. The user interface is intended to
remain focused on instrument connection and measurement status rather
than exposing each manager's internal communication loops.

[↑ Back to Table of Contents](#table-of-contents)

## Technology

-   **LabVIEW:** application development, instrument integration,
    acquisition, UI, and TCP communication.
-   **NI-VISA:** instrument I/O abstraction for supported interfaces and
    drivers.
-   **Modbus:** instrument communication for compatible Modbus devices
    and gateways.
-   **TCP/IP:** persistent client/server transport.
-   **JSON:** structured, instrument-independent message payloads.
-   **LabVIEW queues and asynchronous VIs:** coordination and isolation
    of client-side instrument connection managers and communication
    loops.

Physical interfaces, instrument commands, and measurement capabilities
must be verified for each instrument model and configuration. Simulated
demonstrations are not evidence that a particular physical connection or
measurement function has been validated.

[↑ Back to Table of Contents](#table-of-contents)

## Current proof-of-concept scope

The project currently demonstrates or is being developed around:

-   Separate client and instrument-server LabVIEW applications.
-   Independent server startup and server-side configuration loading
    through `Read Server Configuration.vi`.
-   Separate server network, instrument communication, and acquisition
    configuration.
-   Agilent/VISA and Modbus server examples.
-   Modbus and Agilent simulated data acquisition, local graphing, and
    delivery of simulated data to the client.
-   Client configuration for multiple instrument server endpoints.
-   Asynchronous instrument connection-manager architecture, with
    separate queue resources and communication loops intended for each
    instrument.
-   TCP client/server communication using persistent connections.
-   JSON message construction and parsing for measurement and heartbeat
    messages.
-   Four-byte big-endian message-length framing.
-   Exact-byte reads that account for partial TCP delivery.
-   Heartbeat-based connection monitoring and connection lifecycle
    coordination.
-   A dedicated Client Database Loop for SQLite initialization,
    measurement insertion, and connection shutdown.
-   Initial measurement persistence through UDAL into a SQLite
    `ServerRecords` table.

The multi-instrument asynchronous lifecycle, framing/read/write
integration, reconnection behavior, and coordinated shutdown are still
under active development and testing. The project should not be
represented as having fully verified simultaneous multi-server operation
until those scenarios have been tested end to end.

This is a proof of concept, not a production-ready enterprise
data-preservation system. The current SQLite implementation provides an
initial measurement-persistence path. It is not a production-ready
data-preservation system. Enterprise backup integration,
authentication/authorization, audit trails, formal validation, retention
policies, and regulated-record controls are not represented as completed
capabilities.

[↑ Back to Table of Contents](#table-of-contents)

## Potential extensions

1.  **Additional instrument servers:** add instrument-specific server
    applications while retaining shared transport and message
    conventions.
2.  **Additional interfaces:** assess and implement VISA, RS-232/RS-485,
    GPIB, USB, Ethernet, or serial-to-Ethernet gateways where supported
    by the instrument.
3.  **Expanded centralized persistence:** extend the initial SQLite
    measurement-persistence implementation with richer measurement
    metadata, query/retrieval workflows, batch insertion, and
    appropriate data relationships.
4.  **Data preservation:** transfer original instrument-generated files
    where available, preserve source timestamps and metadata, and
    deliver files to approved centralized storage.
5.  **Operational monitoring:** add structured logs, error history,
    connection-health reporting, and notifications for failed
    acquisition or transfer.
6.  **Multi-instrument management:** complete and verify lifecycle
    management for multiple independent server connections through the
    central client.
7.  **Deployment and security:** define configuration management,
    network security, access controls, backup, and operational support
    requirements.

These are potential next steps, not claims that the current proof of
concept already implements them.

[↑ Back to Table of Contents](#table-of-contents)

## Relevance to laboratory instrument integration

This project explores technical problems relevant to legacy laboratory
and manufacturing instrument integration:

-   Separating instrument-specific communication from centralized data
    handling.
-   Connecting standalone instruments to a networked application.
-   Normalizing different instrument outputs into a common data
    structure.
-   Handling asynchronous communication and TCP stream framing.
-   Detecting communication failures and coordinating recovery.
-   Supporting multiple instruments through independently managed
    servers.
-   Providing a foundation for automated acquisition and centralized
    preservation.

A production deployment would still require instrument-by-instrument
feasibility assessment, verification against vendor documentation and
physical hardware, evaluation of data-integrity and retention
requirements, and agreement with the client's IT and Quality
organizations.

[↑ Back to Table of Contents](#table-of-contents)

## Status

Proof of concept / active development.

The project now includes Agilent and Modbus server examples, server
configuration loading, Modbus and Agilent simulated acquisition,
development of a configuration-driven multi-instrument client
architecture, and an initial SQLite persistence path in the Client using
a dedicated Database Loop and the UDAL library.

This repository is an engineering demonstration of a client/server
architecture and communication approach. Hardware-specific capabilities,
supported instrument functions, deployment requirements, and production
data-preservation controls must be verified and documented before
operational use.

[↑ Back to Table of Contents](#table-of-contents)
