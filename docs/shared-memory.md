# ACC shared memory layout used by the bridge

Source: Kunos, *ACC Shared Memory Documentation* v1.8.12 (`ACCSharedMemoryDocumentationV1.8.12.pdf`,
published in the official ACC forum). The C++ header that ships with it (`SharedFileOut.h`) declares
the structs under `#pragma pack(4)`; `wchar_t` is 2 bytes (UTF-16) on Windows.

The Rust definitions are in [`crates/acc_core/src/shm/layout.rs`](../crates/acc_core/src/shm/layout.rs). They declare
**every** documented field in documented order, so that the sizes can be checked at compile time:

| Page | Mapping name | Size (bytes) |
|---|---|---|
| `SPageFilePhysics` | `Local\acpmf_physics` | 800 |
| `SPageFileGraphic` | `Local\acpmf_graphics` | 1588 |
| `SPageFileStatic` | `Local\acpmf_static` | 820 |

The document lists fields but no sizes or offsets. The numbers below come from its field list with
4-byte packing. They were computed three independent ways that agree: by a C compiler (`gcc`,
`#pragma pack(4)`, `uint16_t` for `wchar_t`), by `tools/make_synthetic_dump.py` (pure Python from the
documented field list), and by `offset_of!` assertions in `layout.rs`.

## Fields the bridge reads

| Page | Field (document name) | Offset | Type | Unit / meaning | Protocol field |
|---|---|---|---|---|---|
| Physics | `packetId` | 0 | `int` | step counter | `Physics.packet_id` |
| | `gas` | 4 | `float` | 0..1 | `gas` |
| | `brake` | 8 | `float` | 0..1 | `brake` |
| | `fuel` | 12 | `float` | fuel left, litres ¹ | `fuel` |
| | `gear` | 16 | `int` | 0 = R, 1 = N, 2 = 1st | `gear` (−1 = R, 0 = N, 1 = 1st) |
| | `rpms` | 20 | `int` | rpm | `rpm` |
| | `speedKmh` | 28 | `float` | km/h | `speed_kmh` |
| | `wheelsPressure[4]` | 88 | `float[4]` | psi, FL FR RL RR | `tyre_pressure` |
| | `tyreCoreTemperature[4]` | 152 | `float[4]` | °C | `tyre_core_temp` |
| | `tc` | 204 | `float` | TC in action | `tc_active` |
| | `abs` | 252 | `float` | ABS in action | `abs_active` |
| | `brakeTemp[4]` | 348 | `float[4]` | °C | `brake_temp` |
| | `tyreContactPoint[4]` | 420 | `float[4][3]` | where each tyre touches the ground, m (world), FL FR RL RR; gives the nose direction | `wheel_contact` |
| Graphics | `packetId` | 0 | `int` | step counter | `Graphics.packet_id` |
| | `status` | 4 | `ACC_STATUS` | OFF 0, REPLAY 1, LIVE 2, PAUSE 3 | `status` |
| | `session` | 8 | `ACC_SESSION_TYPE` | UNKNOWN −1 … HOTSTINTSUPERPOLE 8 | `session` |
| | `completedLaps` | 132 | `int` | | `completed_laps` |
| | `position` | 136 | `int` | | `position` |
| | `iCurrentTime` | 140 | `int` | ms | `current_lap_ms` |
| | `iLastTime` | 144 | `int` | ms (`INT_MAX` = none) | `last_lap_ms` (0 = none) |
| | `iBestTime` | 148 | `int` | ms (`INT_MAX` = none) | `best_lap_ms` (0 = none) |
| | `normalizedCarPosition` | 248 | `float` | 0..1 | `normalized_car_position` |
| | `flag` | 1224 | `ACC_FLAG_TYPE` | NO 0 … ORANGE 8 | `flag` |
| | `TC` | 1268 | `int` | TC level | `tc_level` |
| | `ABS` | 1280 | `int` | ABS level | `abs_level` |
| | `fuelXLap` | 1284 | `float` ² | litres per lap | `fuel_per_lap` |
| | `sessionIndex` | 1320 | `int` | | `session_index` |
| | `iDeltaLapTime` | 1360 | `int` | ms | `delta_lap_ms` |
| | `isDeltaPositive` | 1400 | `int` | 1 = slower than best | `delta_positive` |
| Static | `smVersion` | 0 | `wchar_t[15]` | | `StaticInfo.sm_version` |
| | `carModel` | 68 | `wchar_t[33]` | | `car_model` |
| | `track` | 134 | `wchar_t[33]` | | `track` |
| | `maxRpm` | 412 | `int` | rpm | `max_rpm` |
| | `maxFuel` | 416 | `float` | litres | `max_fuel` |

Enum values are shifted by the bridge so that 0 means `UNSPECIFIED` in the protocol (see
`proto/telemetry.proto`).

## Notes and discrepancies

1. **`fuel` unit: litres.** The document says "Amount of fuel remaining in kg", but a recorded
   session (shared memory 1.9, BMW M4 GT3) shows litres: `fuel` drops by exactly `fuelXLap` ("in liters") per
   lap (14.48 → 11.20, `fuelXLap` = 3.28), and a car in the pits has the whole litres of its setup
   (21.0).
2. **`fuelXLap` type.** The document says `float`; some community copies of `SharedFileOut.h` say `int`.
   The size is the same; the bridge follows the document.
3. **`trackConfiguration`.** The text extracted from the document lost the array length;
   every copy of the Kunos header declares `wchar_t[33]`. It lies after every field read here,
   but it determines the size of `SPageFileStatic` (820).
4. **Other spelling differences** between the document tables and the header (`rpm`/`rpms`,
   `wheelPressure`/`wheelsPressure`, `TyreCoreTemp`/`tyreCoreTemperature`, `P2PActivation(s)`,
   `secondaryDisplyIndex`, `mfdTyrePressureLF`/`FL`) do not affect the layout.
5. **Verification status.** The original PDF could not be downloaded from the build environment (the
   ACC forum host was not reachable). The field list was taken from a text extraction of v1.8.12 and
   cross-checked against four independent copies of the Kunos `SharedFileOut.h`. All agree on
   order, types and array lengths. A dump recorded from the game (`acc-bridge --dump`) is the final
   check: `crates/acc_core/tests/shm_dump.rs` validates it automatically.
