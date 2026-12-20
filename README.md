# ACC telemetry

Assetto Corsa Competizione telemetry: a live dashboard on the phone and a desktop app that records
laps, analyses them corner by corner and, on request, asks an AI for advice.

| Desktop: track analysis | Phone: live dashboard |
|---|---|
| ![Track](docs/desktop_track.png) | ![Dashboard](docs/dashboard.png) |

```
ACC ──shared memory──▶ acc_core (Rust) ──WebSocket, protobuf Frames──▶ phone app (Flutter, Android/iOS)
                          │
                          ├── desktop app (Flutter Windows, flutter_rust_bridge)
                          │     recording · analysis · reference laps · AI
                          └── acc-bridge.exe (CLI, no UI)
```

| Path | What |
|---|---|
| [`proto/telemetry.proto`](proto/telemetry.proto) | Live protocol `acc.telemetry.v1`, single source of truth |
| [`proto/lap.proto`](proto/lap.proto) | Recorded laps (`acc.lap.v1`): sample blobs and the `.acclap` file |
| [`crates/acc_core/`](crates/acc_core) | Rust core: shared memory, phone WebSocket server, recorder, SQLite store, analysis, `.acclap`, AI |
| [`crates/acc_core/tracks/`](crates/acc_core/tracks) | Corner configs per track (JSON) |
| [`bridge/`](bridge) | `acc-bridge.exe`: command line front end of `acc_core` |
| [`apps/desktop/`](apps/desktop) | Desktop app (Windows; Linux for development) |
| [`apps/mobile/`](apps/mobile) | Phone dashboard (Android, iOS) |
| [`packages/acc_shared/`](packages/acc_shared) | Domain models and CustomPaint charts shared by both apps |
| [`fixtures/`](fixtures) | Protocol frames + expected JSON; a recorded session log |
| [`docs/shared-memory.md`](docs/shared-memory.md) | Shared memory field table, offsets, sources |

## Desktop app

| Home | History | Settings |
|---|---|---|
| ![Home](docs/desktop_home.png) | ![History](docs/desktop_history.png) | ![Settings](docs/desktop_settings.png) |

The desktop app runs the core in-process: no separate bridge is needed.

### Home

The home screen shows:
- the ACC connection status;
- the phone server, with the address to type on the phone and a **QR code** to scan;
- the best lap of the selected track + car, with its map and sectors;
- the **theoretical best** (best sectors / best corners and straights of different laps) and the gap
  to it;
- the last session;
- live values while you drive, with the car on the track in close-up (see below).

### Recording

Every live tick is a sample. The rate is 100 Hz by default and can be set from 10 to 500 Hz.

- **Lap boundaries.** A lap closes when `completedLaps` grows. Its time is ACC's `iLastTime`.
- **Lap flags:**
  - out lap: started in the pit lane;
  - in lap: ended in the pit lane;
  - pit: stopped in the box;
  - invalid: `isValidLap` dropped;
  - incomplete: recording started mid-lap, or the position jumped.
- **Laps ACC does not count.** The line after leaving the box (session start, or after returning to
  the pits from the menu) only restarts the lap timer. That out lap is stored without a time, under
  the number of the lap before it (0 at the start). A lap abandoned by returning to the pits is dropped.

  Only valid, complete laps without out, in or pit count for the best lap and the theoretical best.
- **Stored with each lap:**
  - air and track temperature, grip and rain;
  - time of day and session time left;
  - your setup name and note.
- **Storage.** SQLite holds the metadata, with versioned migrations. Samples are stored as
  zstd(protobuf) blobs. The best lap is kept per **track + car**.

### Track screen

The track screen compares a lap against a reference:
- **Delta by distance.** Both laps are resampled onto a 2000-point grid of track position, which
  handles the 0/1 wrap at the finish line.
- **Track map** (X/Z of the reference lap), coloured by the time lost or gained on each corner and
  straight. Clicking a segment highlights it on every chart.
- **Close-up with the car.** The asphalt with its real edges, both driven lines and both cars at
  scale. The reference car is where it was at the same lap time. The map travels with the car, so a
  slide shows as the car standing askew, with its angle in degrees. Play the lap at ×0.1 to ×4, drag
  the slider, or hover over a chart. On the home screen the same view follows the live car against
  your best lap.
  - The slide is the angle between the nose and the way the rear axle goes.
  - The nose and the wheels come from the tyre contact points of the shared memory. Laps recorded
    before this have no car angle: there the car points where it goes.
  - The edges come from **your own ACC installation** (`AC2/Content/Cache/<track>/fastlane.ai`, 25
    tracks), found through Steam or chosen in Settings. The files belong to Kunos: the app reads them
    in place and never copies or ships them. Without them the map has no edges. They cover the
    asphalt only (no kerbs, gravel or pit lane), to about a metre.
- **Corner metrics**, lap against reference:
  - braking start, peak brake pressure and release;
  - minimum speed and where it happens;
  - full throttle (gas > 0.95 sustained);
  - entry and exit speed;
  - time in the segment and its delta.
- **Charts**: delta, speed, gas, brake and steering, sharing one cursor. CustomPaint, decimated per
  pixel, so 2000+ points draw without lag.
- **Tyres**: pressure and temperature over the lap against the working window (26.0–27.5 psi by
  default, configurable), plus the conditions.
- **Reference**: your own best lap (default), any of your laps, or an imported one.
- **Export and import** of a lap as `.acclap`. The file is the bytes `ACCLAP`, a `u16` format
  version, then zstd(protobuf `LapFile`). Import checks the format version and the track, and warns
  when the car differs. Imported laps never count as your own best.

### AI ("Анализ с ИИ")

A request is sent **only** when you press the button. A dialog first shows exactly what will be
sent:
- only a summary: track, car, conditions, lap and reference times, per-segment metrics with deltas,
  tyres;
- never raw samples.

The answer:
- is strict JSON: an overall conclusion, the top 3 places where time is lost, and advice per corner;
- is checked against the data; an invalid answer is retried once, then a clear error is shown;
- is cached per (lap, reference, prompt version, provider, model). Pressing the button again shows
  the cached answer; **Обновить** asks again.

You can also ask a free-form question with the same summary as context.

Providers:
- **Gemini** (Flash by default);
- **OpenAI-compatible**: OpenRouter, Groq, or a local Ollama via `base_url`.

The API key is stored in the OS credential store (Windows Credential Manager), never in SQLite or the
logs. Errors for rate limits (429, with retry time), rejected keys, timeouts and no network are
shown as separate messages.

### Building

Windows needs Flutter ≥ 3.38, Rust and the Visual Studio C++ build tools.

```bash
cd apps/desktop
flutter build windows --release
```

The Rust core is compiled by cargokit during the Flutter build.

Regenerate the bindings after changing `apps/desktop/rust/src/api/`:

```bash
cd apps/desktop && flutter_rust_bridge_codegen generate
```

Regenerate the freezed models (JIT mode, because a dependency uses build hooks):

```bash
cd apps/desktop && dart run build_runner build --delete-conflicting-outputs --force-jit
```

Demo data for trying the screens without driving (7 laps of the simulated session):

```bash
cargo run -p acc_core --example seed_db -- "%APPDATA%\dev.acctelemetry\acc_desktop\acc_telemetry.sqlite"
```

## Phone app

```bash
cd apps/mobile
flutter pub get
flutter run
```

1. Start the desktop app or `acc-bridge` on the PC.
2. Tap **Scan QR code** and point the camera at the QR code on the PC: the desktop home screen, or
   the console of `acc-bridge`. The app connects and opens the dashboard. You can also type the IP
   and port; the last address is remembered.
3. The dashboard is landscape, full screen and keeps the screen on.

## Bridge (CLI)

```bash
cargo build --release -p acc-bridge
```

This builds `target/release/acc-bridge.exe`: one file, static C runtime.

| Flag | |
|---|---|
| `--port 9100` | WebSocket port for phones |
| `--mock` | Simulated session (pit exit, laps, an invalid lap, a pit stop); works on any OS |
| `--json` | Log every frame as proto3 JSON |
| `--dump DIR` | Write the raw shared memory pages once the game is live |
| `--record-session FILE` | Log every live sample to a session log (zstd + protobuf) |
| `--db FILE` | Save finished laps into this SQLite database (the desktop app's format) |
| `--rate HZ` | Polling and recording rate (default 100) |
| `--no-qr` | Do not print the QR code |

Phones get physics at 30 Hz and graphics at 10 Hz, static info on connect and on every session
change, and a status frame every second while ACC is not live. Any number of phones can connect.

## Tools

| Command | |
|---|---|
| `cargo run -p acc_core --example detect_corners -- session.acclog` | Corner boundaries from recorded laps → `tracks/<track>.json` |
| `cargo run -p acc_core --example seed_db -- DB [session.acclog]` | Fill a database with the laps of a session log |
| `cargo run -p acc_core --example inspect_log -- session.acclog` | Summary of a session log |
| `cargo run -p acc_core --example record_mock_session` | Regenerate `fixtures/sessions/mock_session.acclog` |
| `cargo run -p acc_core --example gen_fixtures` | Regenerate the protocol fixtures from their JSON |

## Architecture

- **Rust.**
  - `unsafe` code is written by hand only in `crates/acc_core/src/shm/`. The only other `unsafe` is
    the FFI glue generated by flutter_rust_bridge.
  - Analysis is deterministic. All thresholds are constants in
    `crates/acc_core/src/analysis/metrics.rs`.
- **Flutter, both apps.** The code is organised feature-first, with layers DataSource → Repository →
  Service.
  - flutter_rust_bridge types, `ws` and protobuf stay in the data layer. Repositories map them to
    freezed domain models from `acc_shared`. Repositories do not import each other.
  - Logic that spans repositories lives in services, for example the selected track + car, reference
    candidates, settings with engine restart.
  - Controllers are `StateController`s from `control`, with Droppable or Sequential handlers.
  - DI is manual: `Dependencies` is passed down through an InheritedWidget.
  - `test/architecture_test.dart` enforces these rules in each app.

## Protocol rules

- Every message is one `Frame`.
- Every enum has `*_UNSPECIFIED = 0`.
- Units are given in the field comments.
- Fields are only added. Removed numbers go to `reserved`, and a breaking change means a new
  package version.
- Rust code is generated at build time (prost-build + protox, no `protoc`).
- Dart code is generated into `apps/mobile/lib/src/generated/` by `apps/mobile/tool/generate_proto.sh`
  and committed.

## Tests

```bash
cargo test --workspace
```

```bash
cargo clippy --workspace --all-targets -- -D warnings
```

```bash
cd packages/acc_shared && flutter test
```

```bash
cd apps/mobile && flutter test
```

```bash
cargo build -p acc_desktop_api && cd apps/desktop && flutter test
```

| Test | Checks |
|---|---|
| `crates/acc_core/tests/recorder_session.rs` | Lap detection on the recorded session log: out lap, pit, invalid lap, finish-line crossing; storage, best lap per track + car |
| `crates/acc_core/src/analysis/*` | Resampling and delta on synthetic laps with a known difference; corner metrics on synthetic gas/brake traces; corner detection; theoretical best; tyres |
| `crates/acc_core/src/track_edges.rs` | Track edges from `fastlane.ai`: sides, damaged and unknown files, Steam libraries; every installed track with `cargo test -p acc_core installed_game -- --ignored` |
| `crates/acc_core/src/acclap.rs` | `.acclap` round trip, version and track checks |
| `crates/acc_core/tests/ai.rs` | AI requests against a mock HTTP server: valid answer, invalid then valid (retry), invalid twice, 429, rejected key, offline; summary without samples; cache |
| `crates/acc_core/tests/{shm_dump,fixtures,engine,server}.rs` | Shared memory parsing on a synthetic and a real dump; protocol fixtures; engine recording; phone server |
| `apps/desktop/rust/tests/api.rs` | Desktop API over a real database: overview, analysis, settings, notes, import/export, AI without a key |
| `apps/desktop/test/*` | FRB → domain mapping, StateControllers on fake DataSources, screens, architecture, the real core through FRB |
| `apps/mobile/test/*` | Protocol fixtures in Dart, mapping, `ws` DataSource on its fake server, QR connection, dashboard |

## Checking on the real game (Monza)

1. **Bridge without the game.** Run `acc-bridge.exe --json`. It should log `WAITING_FOR_GAME` once a
   second and keep running.
2. **Record a session.** Start the desktop app, open ACC at **Monza**, and drive 5 or more clean
   laps, an out lap, an in lap with a pit stop, and one lap cut on purpose. Laps appear on the home
   screen as they are saved.

   For a session log, run instead:
   ```bash
   acc-bridge.exe --record-session monza.acclog --db acc.sqlite
   ```
3. **Classification.** On the history screen, check that out, in, pit and invalid laps are marked as
   in the game, and that the lap times match ACC.
4. **Corners from data.** Detect the corners from your clean laps:
   ```bash
   cargo run -p acc_core --example detect_corners -- monza.acclog
   ```
   Save the output to `crates/acc_core/tracks/monza.json`. Corners taken flat out (Curva Biassono)
   have no speed minimum and are kept from the current config.
5. **Analysis.** On the track screen, compare a lap with your best. Check that the delta adds up to
   the difference in lap times, and that braking points and minimum speeds match what you drove.
6. **Phone.** Scan the QR code with the phone and check the dashboard against the in-game HUD,
   including the fuel units (litres).
7. **AI.** Add a Gemini key in Settings. Press **Анализ с ИИ**, read the preview, send it. Press the
   button again: the cached answer must appear without a new request.

## Not done / limits

- **MoTeC `.ld` import** is not implemented: the format is not officially documented, and the plan
  leaves it until after agreement.
- **Monza corner boundaries** come from 3 clean laps of one car (BMW M4 GT3, dry). More laps and
  other cars would refine them: rerun `detect_corners` on a longer recording.
- **Checked on the real game** (Monza, BMW M4 GT3, 2026-12-20): recording at 100 Hz, lap times and
  flags, corners, the desktop screens with laps appearing at the line, `.acclap` export and import,
  the phone dashboard (Galaxy S24, Wi-Fi) against the in-game HUD, fuel in litres,
  the live close-up (the nose within 0.05° of the game on average). **Not checked
  yet:** the AI analysis with a real key.
- **A lap that starts with a real pit stop** was not finished on track; only the in lap and the stop
  are confirmed on real data.
- **Windows-only checks.** The Windows desktop build, Windows Credential Manager and the real ACC
  session are checked on Windows: in CI and on your PC. The development container has no session
  keyring, so the keyring test there is `#[ignore]`.
