# ACC telemetry dashboard

Live Assetto Corsa Competizione telemetry on a phone. The game runs on a Windows PC; a small
bridge reads its shared memory and streams protobuf frames over WebSocket to a Flutter app.

![Dashboard](docs/dashboard.png)

```
ACC ──shared memory──▶ acc-bridge.exe ──WebSocket, 1 protobuf Frame per message──▶ phone app
                       (Rust, Windows)                                          (Flutter, Android/iOS)
```

| Path | What |
|---|---|
| [`proto/telemetry.proto`](proto/telemetry.proto) | The contract: package `acc.telemetry.v1`, single source of truth |
| [`bridge/`](bridge) | Rust bridge: shared memory reader, mock generator, WebSocket server |
| [`app/`](app) | Flutter client |
| [`fixtures/`](fixtures) | Binary frames + expected JSON, decoded by both the Rust and the Dart tests |
| [`docs/shared-memory.md`](docs/shared-memory.md) | Shared memory field table, offsets, sources |
| [`tools/make_synthetic_dump.py`](tools/make_synthetic_dump.py) | Independent layout check: builds a memory dump from the documented field list |

## Bridge

Download `acc-bridge.exe` from the CI artifacts, or build it on Windows:

```bash
cargo build --release
```

The result is `target/release/acc-bridge.exe`: one file, static C runtime, no installer.

```bash
acc-bridge.exe
```

At start it prints the addresses to type on the phone, for example
`connect the phone to  192.168.1.20:9100`. Allow it through the Windows firewall (private networks)
when asked.

| Flag | |
|---|---|
| `--port 9100` | WebSocket port (default 9100) |
| `--bind 0.0.0.0` | Listen address |
| `--mock` | Plausible simulated telemetry without the game; works on any OS |
| `--json` | Also log every frame as proto3 JSON |
| `--dump DIR` | Once the game is live, write the raw pages (`physics.bin`, `graphics.bin`, `static.bin`) to `DIR` |

Behaviour:
* **Rates.** Physics at 30 Hz, graphics at 10 Hz. `StaticInfo` goes to every new client and again on
  every session change. `BridgeStatus` is sent on every change and to every new client.
* **No game.** When ACC is not running, or its status is not LIVE (menu, replay, pause), the bridge
  sends a `BridgeStatus` once a second and reopens the shared memory every second. It never exits
  because of the game.
* **Stalled data.** Live data whose packet id stops moving for 3 s counts as stalled, and the mapping
  is reopened.
* **Clients.** Any number of clients can connect; frames fan out through a broadcast channel.
  Pings are answered with pongs, which the app uses as its heartbeat.
* **Unsafe code.** All of it is in `bridge/src/shm/`. Pages are copied out of the mapping (volatile
  word copies, re-read when `packetId` moved mid-copy). Nothing outside that module touches the live
  mapping.

## App

Requires Flutter ≥ 3.38 / Dart ≥ 3.10.

```bash
cd app
flutter pub get
flutter run
```

1. Start the bridge on the PC. `--mock` works without the game.
2. In the app, enter the IP and port the bridge printed and tap **Connect**. The address is
   remembered.
3. The dashboard is landscape, full screen and keeps the screen on.

What the dashboard shows:
* rev bar with a shift light, which blinks at 97 % of `maxRpm`;
* gear and speed;
* delta to the best lap (green when faster, red when slower);
* current, last and best lap;
* fuel and laps left (fuel ÷ fuel per lap);
* tyre pressure, coloured against the 26–27 psi window, with core and brake temperatures;
* TC and ABS levels, highlighted while they intervene;
* position, lap and flag;
* the connection indicator.

### Architecture

Feature-first: `lib/src/feature/{connection,telemetry}/{data,domain,service,controller,widget}`.

* **DataSource** (`telemetry_datasource.dart`) owns the `ws` client:
  * `WebSocketClient.binary()`;
  * reconnect backoff and heartbeat configured in `WebSocketOptions`;
  * decodes each `Uint8List` into a protobuf `Frame`;
  * maps `states` to the domain `LinkState`.

  Neither `ws` nor the generated protobuf classes are imported anywhere else, except the mapper the
  repository uses. `test/architecture_test.dart` enforces this.
* **Repository** maps frames into freezed domain models (`TelemetryEvent`, `PhysicsSample`, …).
  Repositories do not import each other.
* **Service** (`TelemetryService`) holds the cross-cutting logic:
  * connecting also saves the address (two repositories);
  * fuel laps left combine physics and graphics;
  * the shift light combines physics and static info.
* **Controllers** are `StateController`s from `control`: `ConnectionController` uses
  `SequentialControllerHandler`, `DashboardController` uses `DroppableControllerHandler`.
* **DI** is manual: `Dependencies` is built in `main`, and the `DependenciesScope` InheritedWidget
  passes it down.
* **Rendering.** The gauges are `CustomPainter`s. Each one listens to its own slice of the state
  (`controller.select` with value equality) inside a `RepaintBoundary`. A physics frame that only
  changes rpm repaints only the rev bar; `test/dashboard_screen_test.dart` checks this.

## Protocol rules

* Every message is one `Frame` with a `oneof` payload.
* Every enum has `*_UNSPECIFIED = 0`.
* Units are given in the field comments.
* Fields are only ever added, never renumbered. Removed numbers go to `reserved`. A breaking change
  means `acc.telemetry.v2`.
* Rust code is generated at build time: `bridge/build.rs` uses prost-build with protox, so `protoc`
  is not needed.
* Dart code is generated by `app/tool/generate_proto.sh` (protoc + `protoc_plugin` from
  `pubspec.yaml`) into `app/lib/src/generated/`, and the result is committed.

Regenerating after editing the `.proto`:

```bash
app/tool/generate_proto.sh
```

```bash
cargo run -p acc-bridge --example gen_fixtures
```

`gen_fixtures` rebuilds the `.bin` files in `fixtures/` from the JSON files next to them.

## Tests

```bash
cargo test
```

```bash
cargo clippy --all-targets -- -D warnings
```

```bash
cd app && flutter test
```

| Test | Checks |
|---|---|
| `bridge/tests/shm_dump.rs` | Parsing of a memory dump. The synthetic dump is built from the documented field list by Python. An optional real dump goes in `bridge/tests/data/real/`. |
| `bridge/tests/fixtures.rs`, `app/test/fixtures_test.dart` | The same binary fixtures decode to the same JSON in Rust and Dart, re-encode byte for byte, and skip unknown fields. |
| `app/test/telemetry_mapper_test.dart` | protobuf → domain mapping |
| `app/test/telemetry_datasource_test.dart` | DataSource on `FakeWebSocketServer` from `package:ws/testing.dart`: decoding, garbage, reconnect, backoff |
| `bridge/src/pump.rs` (unit), `bridge/tests/server.rs` | Rates, status and reconnect logic, stall detection, fan-out, ping/pong, shutdown |
| `app/test/bridge_e2e_test.dart` | Real bridge ↔ real client. Run with `ACC_BRIDGE_URL=ws://127.0.0.1:9100/` |

## Checking against the real game (Windows)

1. Run `acc-bridge.exe --json --dump bridge\tests\data\real`. Without ACC it should log
   `WAITING_FOR_GAME` once a second and keep running.
2. Start ACC and open a session. In the menu the status should be `NOT_LIVE`.
3. Drive out of the pits. The status should turn `LIVE`, and the dump is written once.
4. Compare the app with the in-game HUD:
   * gear, including R and N;
   * speed and rpm;
   * the shift light at the limiter;
   * tyre pressures and temperatures;
   * fuel (check that it is in litres);
   * fuel per lap;
   * lap times and delta;
   * position;
   * TC and ABS levels, and their lights while they intervene;
   * flags.
5. Run `cargo test --test shm_dump`. `real_dump_is_plausible_if_present` now checks the recorded
   dump.
6. Pause the game (`NOT_LIVE`), quit to the menu, and close ACC (`WAITING_FOR_GAME`). The bridge must
   keep running.
7. Turn Wi-Fi off and on, or put the app in the background and back. The app should reconnect on
   its own.
