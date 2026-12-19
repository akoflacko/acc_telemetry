#!/usr/bin/env python3
"""Writes a synthetic ACC shared memory dump for crates/acc_core/tests/shm_dump.rs.

Independent of the Rust structs on purpose: the field lists below are copied
from the tables of the Kunos "ACC Shared Memory Documentation" v1.8.12 (names
as written there), and offsets are computed here with the rules of
`#pragma pack(4)` (alignment = min(natural, 4); wchar_t = 2 bytes on Windows).
If the Rust layout drifts from the document, the test reading this dump fails.

    python3 tools/make_synthetic_dump.py [out_dir]
"""
import struct
import sys
from pathlib import Path

PHYSICS = """
int packetId; float gas; float brake; float fuel; int gear; int rpm; float steerAngle;
float speedKmh; float velocity[3]; float accG[3]; float wheelSlip[4]; float wheelLoad[4];
float wheelPressure[4]; float wheelAngularSpeed[4]; float tyreWear[4]; float tyreDirtyLevel[4];
float TyreCoreTemp[4]; float camberRAD[4]; float suspensionTravel[4]; float drs; float tc;
float heading; float pitch; float roll; float cgHeight; float carDamage[5]; int numberOfTyresOut;
int pitLimiterOn; float abs; float kersCharge; float kersInput; int autoshifterOn;
float rideHeight[2]; float turboBoost; float ballast; float airDensity; float airTemp;
float roadTemp; float localAngularVel[3]; float finalFF; float performanceMeter; int engineBrake;
int ersRecoveryLevel; int ersPowerLevel; int ersHeatCharging; int ersIsCharging;
float kersCurrentKJ; int drsAvailable; int drsEnabled; float brakeTemp[4]; float clutch;
float tyreTempI[4]; float tyreTempM[4]; float tyreTempO[4]; int isAIControlled;
float tyreContactPoint[12]; float tyreContactNormal[12]; float tyreContactHeading[12];
float brakeBias; float localVelocity[3]; int P2PActivation; int P2PStatus; float currentMaxRpm;
float mz[4]; float fx[4]; float fy[4]; float slipRatio[4]; float slipAngle[4]; int tcinAction;
int absInAction; float suspensionDamage[4]; float tyreTemp[4]; float waterTemp;
float brakePressure[4]; int frontBrakeCompound; int rearBrakeCompound; float padLife[4];
float discLife[4]; int ignitionOn; int starterEngineOn; int isEngineRunning; float kerbVibration;
float slipVibrations; float gVibrations; float absVibrations;
"""

GRAPHIC = """
int packetId; int status; int session; wchar_t currentTime[15]; wchar_t lastTime[15];
wchar_t bestTime[15]; wchar_t split[15]; int completedLaps; int position; int iCurrentTime;
int iLastTime; int iBestTime; float sessionTimeLeft; float distanceTraveled; int isInPit;
int currentSectorIndex; int lastSectorTime; int numberOfLaps; wchar_t tyreCompound[33];
float replayTimeMultiplier; float normalizedCarPosition; int activeCars; float carCoordinates[180];
int carID[60]; int playerCarID; float penaltyTime; int flag; int penalty; int idealLineOn;
int isInPitLane; float surfaceGrip; int mandatoryPitDone; float windSpeed; float windDirection;
int isSetupMenuVisible; int mainDisplayIndex; int secondaryDisplyIndex; int TC; int TCCUT;
int EngineMap; int ABS; float fuelXLap; int rainLights; int flashingLights; int lightsStage;
float exhaustTemperature; int wiperLV; int driverStintTotalTimeLeft; int driverStintTimeLeft;
int rainTyres; int sessionIndex; float usedFuel; wchar_t deltaLapTime[15]; int iDeltaLapTime;
wchar_t estimatedLapTime[15]; int iEstimatedLapTime; int isDeltaPositive; int iSplit;
int isValidLap; float fuelEstimatedLaps; wchar_t trackStatus[33]; int missingMandatoryPits;
float Clock; int directionLightsLeft; int directionLightsRight; int GlobalYellow;
int GlobalYellow1; int GlobalYellow2; int GlobalYellow3; int GlobalWhite; int GlobalGreen;
int GlobalChequered; int GlobalRed; int mfdTyreSet; float mfdFuelToAdd; float mfdTyrePressureLF;
float mfdTyrePressureRF; float mfdTyrePressureLR; float mfdTyrePressureRR; int trackGripStatus;
int rainIntensity; int rainIntensityIn10min; int rainIntensityIn30min; int currentTyreSet;
int strategyTyreSet; int gapAhead; int gapBehind;
"""

STATIC = """
wchar_t smVersion[15]; wchar_t acVersion[15]; int numberOfSessions; int numCars;
wchar_t carModel[33]; wchar_t track[33]; wchar_t playerName[33]; wchar_t playerSurname[33];
wchar_t playerNick[33]; int sectorCount; float maxTorque; float maxPower; int maxRpm;
float maxFuel; float suspensionMaxTravel[4]; float tyreRadius[4]; float maxTurboBoost;
float deprecated_1; float deprecated_2; int penaltiesEnabled; float aidFuelRate;
float aidTireRate; float aidMechanicalDamage; float AllowTyreBlankets; float aidStability;
int aidAutoclutch; int aidAutoBlip; int hasDRS; int hasERS; int hasKERS; float kersMaxJ;
int engineBrakeSettingsCount; int ersPowerControllerCount; float trackSplineLength;
wchar_t trackConfiguration[33]; float ersMaxJ; int isTimedRace; int hasExtraLap;
wchar_t carSkin[33]; int reversedGridPositions; int PitWindowStart; int PitWindowEnd;
int isOnline; wchar_t dryTyresName[33]; wchar_t wetTyresName[33];
"""

SIZE = {"int": 4, "float": 4, "wchar_t": 2}
FMT = {"int": "<i", "float": "<f"}


def layout(decls):
    """name -> (type, offset, count); plus total size, pack(4)."""
    fields, off = {}, 0
    for decl in filter(None, (d.strip() for d in decls.split(";"))):
        ctype, rest = decl.split()
        name, _, count = rest.partition("[")
        count = int(count.rstrip("]")) if count else 1
        align = min(SIZE[ctype], 4)
        off = (off + align - 1) // align * align
        fields[name] = (ctype, off, count)
        off += SIZE[ctype] * count
    return fields, (off + 3) // 4 * 4


def page(decls, values):
    fields, size = layout(decls)
    buf = bytearray(size)
    for name, value in values.items():
        ctype, off, count = fields[name]
        if ctype == "wchar_t":
            raw = value.encode("utf-16-le")
            assert len(raw) // 2 < count, name
            buf[off:off + len(raw)] = raw
        else:
            items = value if isinstance(value, list) else [value]
            assert len(items) <= count, name
            for i, v in enumerate(items):
                struct.pack_into(FMT[ctype], buf, off + 4 * i, v)
    return bytes(buf)


def main():
    out = Path(sys.argv[1]) if len(sys.argv) > 1 else Path(__file__).parent.parent / "crates/acc_core/tests/data/synthetic"
    out.mkdir(parents=True, exist_ok=True)
    pages = {
        "physics.bin": page(PHYSICS, {
            "packetId": 52_001, "gas": 0.75, "brake": 0.0, "fuel": 37.5, "gear": 5, "rpm": 8125,
            "speedKmh": 214.25, "wheelPressure": [26.5, 26.25, 27.0, 26.75],
            "TyreCoreTemp": [88.5, 87.0, 84.25, 85.5], "tc": 0.5, "abs": 0.0,
            "brakeTemp": [455.0, 448.5, 320.0, 318.25],
            # neighbours of the fields we read: catch off-by-one-field errors
            "steerAngle": -0.25, "velocity": [1.0, 2.0, 3.0], "wheelAngularSpeed": [9.0, 9.0, 9.0, 9.0],
            "clutch": 0.125, "drs": 0.0, "heading": 1.5, "pitLimiterOn": 1, "kersCharge": 99.0,
            "absVibrations": 0.5,
        }),
        "graphics.bin": page(GRAPHIC, {
            "packetId": 17_334, "status": 2, "session": 2, "currentTime": "1:02.345",
            "completedLaps": 9, "position": 4, "iCurrentTime": 62_345, "iLastTime": 108_120,
            "iBestTime": 107_455, "normalizedCarPosition": 0.625, "flag": 1, "TC": 4, "ABS": 3,
            "fuelXLap": 2.75, "sessionIndex": 1, "iDeltaLapTime": -431, "isDeltaPositive": 0,
            "deltaLapTime": "-0.431", "tyreCompound": "dry_compound", "trackStatus": "OPTIMUM",
            "TCCUT": 77, "EngineMap": 88, "carID": [1] * 60, "penalty": 5, "usedFuel": 25.0,
            "iEstimatedLapTime": 107_800, "gapBehind": 1234,
        }),
        "static.bin": page(STATIC, {
            "smVersion": "1.9", "acVersion": "1.10", "numCars": 30, "carModel": "ferrari_296_gt3",
            "track": "spa", "playerName": "Max", "maxRpm": 8250, "maxFuel": 120.0,
            "sectorCount": 3, "maxPower": 0.0, "suspensionMaxTravel": [0.1] * 4,
            "trackConfiguration": "default", "wetTyresName": "WH",
        }),
    }
    for name, data in pages.items():
        (out / name).write_bytes(data)
        print(f"{out / name}: {len(data)} bytes")


if __name__ == "__main__":
    main()
