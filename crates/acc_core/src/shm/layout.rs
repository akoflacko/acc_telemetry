//! Shared memory page layouts.
//!
//! Field order, types and array lengths follow the Kunos
//! "ACC Shared Memory Documentation" v1.8.12 (tables `SPageFilePhysics`,
//! `SPageFileGraphic`, `SPageFileStatic`); the C++ header shipped with it
//! (`SharedFileOut.h`) is compiled with `#pragma pack(4)`, hence
//! `packed(4)`. Names keep the documented spelling so they can be grepped
//! against the document.
//!
//! * `wchar_t` is 2 bytes on Windows: strings are `[u16; N]` UTF-16.
//! * Enum-typed fields (`ACC_STATUS`, ...) are plain `i32` here so that any
//!   bit pattern coming from the game is a valid value.
//! * Every type in this file is plain old data: integers, floats and arrays
//!   of them, no padding-sensitive invariants. Any byte pattern is a valid
//!   value, which is what makes the copy in `snapshot.rs` sound.
//!
//! The document does not state structure sizes; the sizes asserted at the
//! bottom are the ones that follow from its field list with 4-byte packing.

#![allow(non_snake_case, clippy::struct_field_names)]

/// `wchar_t[15]`
pub type WStr15 = [u16; 15];
/// `wchar_t[33]`
pub type WStr33 = [u16; 33];

/// `SPageFilePhysics`, mapped as `Local\acpmf_physics`.
#[repr(C, packed(4))]
#[derive(Clone, Copy, Debug)]
pub struct SPageFilePhysics {
    pub packetId: i32,
    pub gas: f32,
    pub brake: f32,
    pub fuel: f32,
    /// 0 = R, 1 = N, 2 = first gear.
    pub gear: i32,
    pub rpms: i32,
    pub steerAngle: f32,
    pub speedKmh: f32,
    pub velocity: [f32; 3],
    pub accG: [f32; 3],
    pub wheelSlip: [f32; 4],
    pub wheelLoad: [f32; 4],
    pub wheelsPressure: [f32; 4],
    pub wheelAngularSpeed: [f32; 4],
    pub tyreWear: [f32; 4],
    pub tyreDirtyLevel: [f32; 4],
    pub tyreCoreTemperature: [f32; 4],
    pub camberRAD: [f32; 4],
    pub suspensionTravel: [f32; 4],
    pub drs: f32,
    pub tc: f32,
    pub heading: f32,
    pub pitch: f32,
    pub roll: f32,
    pub cgHeight: f32,
    pub carDamage: [f32; 5],
    pub numberOfTyresOut: i32,
    pub pitLimiterOn: i32,
    pub abs: f32,
    pub kersCharge: f32,
    pub kersInput: f32,
    pub autoshifterOn: i32,
    pub rideHeight: [f32; 2],
    pub turboBoost: f32,
    pub ballast: f32,
    pub airDensity: f32,
    pub airTemp: f32,
    pub roadTemp: f32,
    pub localAngularVel: [f32; 3],
    pub finalFF: f32,
    pub performanceMeter: f32,
    pub engineBrake: i32,
    pub ersRecoveryLevel: i32,
    pub ersPowerLevel: i32,
    pub ersHeatCharging: i32,
    pub ersIsCharging: i32,
    pub kersCurrentKJ: f32,
    pub drsAvailable: i32,
    pub drsEnabled: i32,
    pub brakeTemp: [f32; 4],
    pub clutch: f32,
    pub tyreTempI: [f32; 4],
    pub tyreTempM: [f32; 4],
    pub tyreTempO: [f32; 4],
    pub isAIControlled: i32,
    pub tyreContactPoint: [[f32; 3]; 4],
    pub tyreContactNormal: [[f32; 3]; 4],
    pub tyreContactHeading: [[f32; 3]; 4],
    pub brakeBias: f32,
    pub localVelocity: [f32; 3],
    pub P2PActivation: i32,
    pub P2PStatus: i32,
    pub currentMaxRpm: f32,
    pub mz: [f32; 4],
    pub fx: [f32; 4],
    pub fy: [f32; 4],
    pub slipRatio: [f32; 4],
    pub slipAngle: [f32; 4],
    pub tcinAction: i32,
    pub absInAction: i32,
    pub suspensionDamage: [f32; 4],
    pub tyreTemp: [f32; 4],
    pub waterTemp: f32,
    pub brakePressure: [f32; 4],
    pub frontBrakeCompound: i32,
    pub rearBrakeCompound: i32,
    pub padLife: [f32; 4],
    pub discLife: [f32; 4],
    pub ignitionOn: i32,
    pub starterEngineOn: i32,
    pub isEngineRunning: i32,
    pub kerbVibration: f32,
    pub slipVibrations: f32,
    pub gVibrations: f32,
    pub absVibrations: f32,
}

/// `SPageFileGraphic`, mapped as `Local\acpmf_graphics`.
#[repr(C, packed(4))]
#[derive(Clone, Copy, Debug)]
pub struct SPageFileGraphic {
    pub packetId: i32,
    /// `ACC_STATUS`
    pub status: i32,
    /// `ACC_SESSION_TYPE`
    pub session: i32,
    pub currentTime: WStr15,
    pub lastTime: WStr15,
    pub bestTime: WStr15,
    pub split: WStr15,
    pub completedLaps: i32,
    pub position: i32,
    pub iCurrentTime: i32,
    pub iLastTime: i32,
    pub iBestTime: i32,
    pub sessionTimeLeft: f32,
    pub distanceTraveled: f32,
    pub isInPit: i32,
    pub currentSectorIndex: i32,
    pub lastSectorTime: i32,
    pub numberOfLaps: i32,
    pub tyreCompound: WStr33,
    pub replayTimeMultiplier: f32,
    pub normalizedCarPosition: f32,
    pub activeCars: i32,
    pub carCoordinates: [[f32; 3]; 60],
    pub carID: [i32; 60],
    pub playerCarID: i32,
    pub penaltyTime: f32,
    /// `ACC_FLAG_TYPE`
    pub flag: i32,
    /// `ACC_PENALTY_TYPE`
    pub penalty: i32,
    pub idealLineOn: i32,
    pub isInPitLane: i32,
    pub surfaceGrip: f32,
    pub mandatoryPitDone: i32,
    pub windSpeed: f32,
    pub windDirection: f32,
    pub isSetupMenuVisible: i32,
    pub mainDisplayIndex: i32,
    pub secondaryDisplyIndex: i32,
    pub TC: i32,
    pub TCCUT: i32,
    pub EngineMap: i32,
    pub ABS: i32,
    /// Documented as `float` (some community headers say `int`).
    pub fuelXLap: f32,
    pub rainLights: i32,
    pub flashingLights: i32,
    pub lightsStage: i32,
    pub exhaustTemperature: f32,
    pub wiperLV: i32,
    pub driverStintTotalTimeLeft: i32,
    pub driverStintTimeLeft: i32,
    pub rainTyres: i32,
    pub sessionIndex: i32,
    pub usedFuel: f32,
    pub deltaLapTime: WStr15,
    pub iDeltaLapTime: i32,
    pub estimatedLapTime: WStr15,
    pub iEstimatedLapTime: i32,
    pub isDeltaPositive: i32,
    pub iSplit: i32,
    pub isValidLap: i32,
    pub fuelEstimatedLaps: f32,
    pub trackStatus: WStr33,
    pub missingMandatoryPits: i32,
    pub Clock: f32,
    pub directionLightsLeft: i32,
    pub directionLightsRight: i32,
    pub GlobalYellow: i32,
    pub GlobalYellow1: i32,
    pub GlobalYellow2: i32,
    pub GlobalYellow3: i32,
    pub GlobalWhite: i32,
    pub GlobalGreen: i32,
    pub GlobalChequered: i32,
    pub GlobalRed: i32,
    pub mfdTyreSet: i32,
    pub mfdFuelToAdd: f32,
    pub mfdTyrePressureLF: f32,
    pub mfdTyrePressureRF: f32,
    pub mfdTyrePressureLR: f32,
    pub mfdTyrePressureRR: f32,
    /// `ACC_TRACK_GRIP_STATUS`
    pub trackGripStatus: i32,
    /// `ACC_RAIN_INTENSITY`
    pub rainIntensity: i32,
    pub rainIntensityIn10min: i32,
    pub rainIntensityIn30min: i32,
    pub currentTyreSet: i32,
    pub strategyTyreSet: i32,
    pub gapAhead: i32,
    pub gapBehind: i32,
}

/// `SPageFileStatic`, mapped as `Local\acpmf_static`.
#[repr(C, packed(4))]
#[derive(Clone, Copy, Debug)]
pub struct SPageFileStatic {
    pub smVersion: WStr15,
    pub acVersion: WStr15,
    pub numberOfSessions: i32,
    pub numCars: i32,
    pub carModel: WStr33,
    pub track: WStr33,
    pub playerName: WStr33,
    pub playerSurname: WStr33,
    pub playerNick: WStr33,
    pub sectorCount: i32,
    pub maxTorque: f32,
    pub maxPower: f32,
    pub maxRpm: i32,
    pub maxFuel: f32,
    pub suspensionMaxTravel: [f32; 4],
    pub tyreRadius: [f32; 4],
    pub maxTurboBoost: f32,
    pub deprecated_1: f32,
    pub deprecated_2: f32,
    pub penaltiesEnabled: i32,
    pub aidFuelRate: f32,
    pub aidTireRate: f32,
    pub aidMechanicalDamage: f32,
    pub AllowTyreBlankets: f32,
    pub aidStability: f32,
    pub aidAutoclutch: i32,
    pub aidAutoBlip: i32,
    pub hasDRS: i32,
    pub hasERS: i32,
    pub hasKERS: i32,
    pub kersMaxJ: f32,
    pub engineBrakeSettingsCount: i32,
    pub ersPowerControllerCount: i32,
    pub trackSplineLength: f32,
    pub trackConfiguration: WStr33,
    pub ersMaxJ: f32,
    pub isTimedRace: i32,
    pub hasExtraLap: i32,
    pub carSkin: WStr33,
    pub reversedGridPositions: i32,
    pub PitWindowStart: i32,
    pub PitWindowEnd: i32,
    pub isOnline: i32,
    pub dryTyresName: WStr33,
    pub wetTyresName: WStr33,
}

/// Documented page sizes (4-byte packing, 2-byte `wchar_t`).
pub const PHYSICS_SIZE: usize = 800;
pub const GRAPHICS_SIZE: usize = 1588;
pub const STATIC_SIZE: usize = 820;

const _: () = assert!(size_of::<SPageFilePhysics>() == PHYSICS_SIZE);
const _: () = assert!(size_of::<SPageFileGraphic>() == GRAPHICS_SIZE);
const _: () = assert!(size_of::<SPageFileStatic>() == STATIC_SIZE);
const _: () = assert!(align_of::<SPageFilePhysics>() == 4);
const _: () = assert!(align_of::<SPageFileGraphic>() == 4);
const _: () = assert!(align_of::<SPageFileStatic>() == 4);

// Offsets of every field the bridge reads, against the table in docs/shared-memory.md.
macro_rules! assert_offset {
    ($t:ty, $f:ident, $off:expr) => {
        const _: () = assert!(std::mem::offset_of!($t, $f) == $off);
    };
}
assert_offset!(SPageFilePhysics, packetId, 0);
assert_offset!(SPageFilePhysics, gas, 4);
assert_offset!(SPageFilePhysics, brake, 8);
assert_offset!(SPageFilePhysics, fuel, 12);
assert_offset!(SPageFilePhysics, gear, 16);
assert_offset!(SPageFilePhysics, rpms, 20);
assert_offset!(SPageFilePhysics, speedKmh, 28);
assert_offset!(SPageFilePhysics, wheelsPressure, 88);
assert_offset!(SPageFilePhysics, tyreCoreTemperature, 152);
assert_offset!(SPageFilePhysics, tc, 204);
assert_offset!(SPageFilePhysics, abs, 252);
assert_offset!(SPageFilePhysics, brakeTemp, 348);
assert_offset!(SPageFileGraphic, packetId, 0);
assert_offset!(SPageFileGraphic, status, 4);
assert_offset!(SPageFileGraphic, session, 8);
assert_offset!(SPageFileGraphic, completedLaps, 132);
assert_offset!(SPageFileGraphic, position, 136);
assert_offset!(SPageFileGraphic, iCurrentTime, 140);
assert_offset!(SPageFileGraphic, iLastTime, 144);
assert_offset!(SPageFileGraphic, iBestTime, 148);
assert_offset!(SPageFileGraphic, normalizedCarPosition, 248);
assert_offset!(SPageFileGraphic, flag, 1224);
assert_offset!(SPageFileGraphic, TC, 1268);
assert_offset!(SPageFileGraphic, ABS, 1280);
assert_offset!(SPageFileGraphic, fuelXLap, 1284);
assert_offset!(SPageFileGraphic, sessionIndex, 1320);
assert_offset!(SPageFileGraphic, iDeltaLapTime, 1360);
assert_offset!(SPageFileGraphic, isDeltaPositive, 1400);
assert_offset!(SPageFileStatic, smVersion, 0);
assert_offset!(SPageFileStatic, carModel, 68);
assert_offset!(SPageFileStatic, track, 134);
assert_offset!(SPageFileStatic, maxRpm, 412);
assert_offset!(SPageFileStatic, maxFuel, 416);
