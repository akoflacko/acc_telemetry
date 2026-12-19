//! Shared memory pages -> protocol messages.
//!
//! All game-specific encodings (gear numbering, enum offsets, UTF-16 strings,
//! "no lap time" sentinels) are resolved here, so the client sees clean values.

use crate::pb;
use crate::shm::{SPageFileGraphic, SPageFilePhysics, SPageFileStatic};

/// Shared memory gear (0 = R, 1 = N, 2 = first) -> protocol gear
/// (-1 = R, 0 = N, 1 = first).
#[must_use]
pub fn gear(raw: i32) -> i32 {
    raw.saturating_sub(1).max(-1)
}

/// `ACC_STATUS` (0..=3) -> [`pb::AccStatus`].
#[must_use]
pub fn acc_status(raw: i32) -> pb::AccStatus {
    match raw {
        0 => pb::AccStatus::Off,
        1 => pb::AccStatus::Replay,
        2 => pb::AccStatus::Live,
        3 => pb::AccStatus::Pause,
        _ => pb::AccStatus::Unspecified,
    }
}

/// `ACC_SESSION_TYPE` (-1..=8) -> [`pb::SessionType`].
#[must_use]
pub fn session_type(raw: i32) -> pb::SessionType {
    use pb::SessionType as S;
    match raw {
        -1 => S::Unknown,
        0 => S::Practice,
        1 => S::Qualify,
        2 => S::Race,
        3 => S::Hotlap,
        4 => S::TimeAttack,
        5 => S::Drift,
        6 => S::Drag,
        7 => S::Hotstint,
        8 => S::HotstintSuperpole,
        _ => S::Unspecified,
    }
}

/// `ACC_FLAG_TYPE` (0..=8) -> [`pb::FlagType`].
#[must_use]
pub fn flag(raw: i32) -> pb::FlagType {
    use pb::FlagType as F;
    match raw {
        0 => F::None,
        1 => F::Blue,
        2 => F::Yellow,
        3 => F::Black,
        4 => F::White,
        5 => F::Checkered,
        6 => F::Penalty,
        7 => F::Green,
        8 => F::Orange,
        _ => F::Unspecified,
    }
}

/// `ACC_TRACK_GRIP_STATUS` (0..=6) -> [`pb::TrackGrip`].
#[must_use]
pub fn track_grip(raw: i32) -> pb::TrackGrip {
    use pb::TrackGrip as G;
    match raw {
        0 => G::Green,
        1 => G::Fast,
        2 => G::Optimum,
        3 => G::Greasy,
        4 => G::Damp,
        5 => G::Wet,
        6 => G::Flooded,
        _ => G::Unspecified,
    }
}

/// `ACC_RAIN_INTENSITY` (0..=5) -> [`pb::RainIntensity`].
#[must_use]
pub fn rain_intensity(raw: i32) -> pb::RainIntensity {
    use pb::RainIntensity as R;
    match raw {
        0 => R::None,
        1 => R::Drizzle,
        2 => R::Light,
        3 => R::Medium,
        4 => R::Heavy,
        5 => R::Thunderstorm,
        _ => R::Unspecified,
    }
}

/// World position of the player car: `carCoordinates[i]` where
/// `carID[i] == playerCarID` (among the first `activeCars` entries).
/// `None` when the player car is not in the list.
#[must_use]
pub fn player_position(g: &SPageFileGraphic) -> Option<[f32; 3]> {
    let SPageFileGraphic { carID, carCoordinates, playerCarID, activeCars, .. } = *g;
    let active = usize::try_from(activeCars).unwrap_or(0).clamp(1, carID.len());
    let index = carID[..active].iter().position(|&id| id == playerCarID)?;
    Some(carCoordinates[index].map(finite))
}

/// A NUL-terminated UTF-16 `wchar_t[N]` -> `String` (invalid code units are
/// replaced with U+FFFD).
#[must_use]
pub fn wide_str(raw: &[u16]) -> String {
    let len = raw.iter().position(|&c| c == 0).unwrap_or(raw.len());
    String::from_utf16_lossy(&raw[..len])
}

/// Lap time in ms; ACC uses `i32::MAX` (and sometimes negatives) for "no time".
#[must_use]
pub fn lap_time_ms(raw: i32) -> i32 {
    if raw <= 0 || raw == i32::MAX { 0 } else { raw }
}

/// Non-finite floats are replaced with 0 so the client never sees NaN.
#[must_use]
pub fn finite(v: f32) -> f32 {
    if v.is_finite() { v } else { 0.0 }
}

fn wheels(v: [f32; 4]) -> pb::Wheels {
    pb::Wheels {
        front_left: finite(v[0]),
        front_right: finite(v[1]),
        rear_left: finite(v[2]),
        rear_right: finite(v[3]),
    }
}

fn vector3(v: [f32; 3]) -> pb::Vector3 {
    pb::Vector3 { x: finite(v[0]), y: finite(v[1]), z: finite(v[2]) }
}

/// `tyreContactPoint`; `None` while the game has not filled it (all zeros).
fn wheel_contacts(v: [[f32; 3]; 4]) -> Option<pb::WheelContacts> {
    v.iter().flatten().any(|c| *c != 0.0).then(|| pb::WheelContacts {
        front_left: Some(vector3(v[0])),
        front_right: Some(vector3(v[1])),
        rear_left: Some(vector3(v[2])),
        rear_right: Some(vector3(v[3])),
    })
}

/// `SPageFilePhysics` -> [`pb::Physics`].
#[must_use]
pub fn physics(p: &SPageFilePhysics) -> pb::Physics {
    // Copy packed fields to locals: references into packed structs are not allowed.
    let SPageFilePhysics {
        packetId,
        speedKmh,
        rpms,
        gear: raw_gear,
        gas,
        brake,
        fuel,
        wheelsPressure,
        tyreCoreTemperature,
        brakeTemp,
        tc,
        abs,
        steerAngle,
        accG,
        airTemp,
        roadTemp,
        tyreContactPoint,
        ..
    } = *p;
    pb::Physics {
        packet_id: packetId,
        speed_kmh: finite(speedKmh).max(0.0),
        rpm: rpms.max(0),
        gear: gear(raw_gear),
        gas: finite(gas).clamp(0.0, 1.0),
        brake: finite(brake).clamp(0.0, 1.0),
        fuel: finite(fuel).max(0.0),
        tyre_pressure: Some(wheels(wheelsPressure)),
        tyre_core_temp: Some(wheels(tyreCoreTemperature)),
        brake_temp: Some(wheels(brakeTemp)),
        tc_active: finite(tc),
        abs_active: finite(abs),
        steer_angle: finite(steerAngle).clamp(-1.0, 1.0),
        acc_g: Some(pb::Vector3 { x: finite(accG[0]), y: finite(accG[1]), z: finite(accG[2]) }),
        air_temp: finite(airTemp),
        road_temp: finite(roadTemp),
        wheel_contact: wheel_contacts(tyreContactPoint),
    }
}

/// `SPageFileGraphic` -> [`pb::Graphics`].
#[must_use]
pub fn graphics(g: &SPageFileGraphic) -> pb::Graphics {
    let SPageFileGraphic {
        packetId,
        status,
        session,
        iCurrentTime,
        iLastTime,
        iBestTime,
        iDeltaLapTime,
        isDeltaPositive,
        position,
        completedLaps,
        fuelXLap,
        flag: raw_flag,
        TC,
        ABS,
        normalizedCarPosition,
        sessionIndex,
        isValidLap,
        currentSectorIndex,
        isInPit,
        isInPitLane,
        trackGripStatus,
        rainIntensity,
        lastSectorTime,
        sessionTimeLeft,
        Clock,
        ..
    } = *g;
    let car_position = player_position(g).map(|[x, y, z]| pb::Vector3 { x, y, z });
    pb::Graphics {
        packet_id: packetId,
        status: acc_status(status).into(),
        session: session_type(session).into(),
        current_lap_ms: iCurrentTime.max(0),
        last_lap_ms: lap_time_ms(iLastTime),
        best_lap_ms: lap_time_ms(iBestTime),
        delta_lap_ms: iDeltaLapTime,
        position,
        completed_laps: completedLaps,
        fuel_per_lap: finite(fuelXLap).max(0.0),
        flag: flag(raw_flag).into(),
        tc_level: TC,
        abs_level: ABS,
        normalized_car_position: finite(normalizedCarPosition).clamp(0.0, 1.0),
        session_index: sessionIndex,
        delta_positive: isDeltaPositive != 0,
        is_valid_lap: isValidLap != 0,
        current_sector: currentSectorIndex.max(0),
        in_pit: isInPit != 0,
        in_pit_lane: isInPitLane != 0,
        track_grip: track_grip(trackGripStatus).into(),
        rain_intensity: rain_intensity(rainIntensity).into(),
        car_position,
        last_sector_ms: lastSectorTime.max(0),
        session_time_left_ms: if sessionTimeLeft.is_finite() {
            f64::from(sessionTimeLeft).clamp(-1.0, f64::from(i32::MAX)) as i32
        } else {
            -1
        },
        clock_s: finite(Clock),
    }
}

/// `SPageFileStatic` -> [`pb::StaticInfo`].
#[must_use]
pub fn static_info(s: &SPageFileStatic) -> pb::StaticInfo {
    let SPageFileStatic { smVersion, carModel, track, maxRpm, maxFuel, sectorCount, .. } = *s;
    pb::StaticInfo {
        sm_version: wide_str(&smVersion),
        car_model: wide_str(&carModel),
        track: wide_str(&track),
        max_rpm: maxRpm,
        max_fuel: finite(maxFuel),
        sector_count: sectorCount.max(0),
    }
}

/// Encodes `s` as a NUL-padded UTF-16 `wchar_t[N]` (used by mock and tests).
/// Truncates to N-1 code units so the result is always NUL-terminated.
#[must_use]
pub fn to_wide<const N: usize>(s: &str) -> [u16; N] {
    let mut out = [0u16; N];
    for (dst, src) in out.iter_mut().take(N - 1).zip(s.encode_utf16()) {
        *dst = src;
    }
    out
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn gear_mapping() {
        assert_eq!(gear(0), -1, "R");
        assert_eq!(gear(1), 0, "N");
        assert_eq!(gear(2), 1, "first");
        assert_eq!(gear(7), 6);
        assert_eq!(gear(-5), -1, "garbage clamps to R");
        assert_eq!(gear(i32::MIN), -1);
    }

    #[test]
    fn enum_mapping() {
        assert_eq!(acc_status(2), pb::AccStatus::Live);
        assert_eq!(acc_status(9), pb::AccStatus::Unspecified);
        assert_eq!(session_type(-1), pb::SessionType::Unknown);
        assert_eq!(session_type(2), pb::SessionType::Race);
        assert_eq!(session_type(8), pb::SessionType::HotstintSuperpole);
        assert_eq!(flag(0), pb::FlagType::None);
        assert_eq!(flag(8), pb::FlagType::Orange);
        assert_eq!(flag(42), pb::FlagType::Unspecified);
    }

    #[test]
    fn strings_and_sentinels() {
        let w: [u16; 33] = to_wide("monza");
        assert_eq!(wide_str(&w), "monza");
        let full: [u16; 4] = to_wide("abcdef");
        assert_eq!(wide_str(&full), "abc");
        assert_eq!(wide_str(&[0x41, 0xD800, 0x42, 0]), "A\u{FFFD}B");
        assert_eq!(lap_time_ms(i32::MAX), 0);
        assert_eq!(lap_time_ms(-1), 0);
        assert_eq!(lap_time_ms(101_234), 101_234);
        assert!(finite(f32::NAN).abs() < f32::EPSILON);
    }
}
