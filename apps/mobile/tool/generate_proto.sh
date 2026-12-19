#!/usr/bin/env bash
# Regenerates lib/src/generated/ from ../../proto/telemetry.proto.
#
# Needs `protoc` on PATH (or PROTOC=/path/to/protoc). The Dart plugin is the
# protoc_plugin version pinned in pubspec.yaml (dev dependency), run through
# `dart run`, so the generated code always matches the protobuf runtime.
# The generated files are committed: building the app does not need protoc.
set -euo pipefail

cd "$(dirname "$0")/.."
PROTOC="${PROTOC:-protoc}"
OUT=lib/src/generated

plugin="$(mktemp -d)/protoc-gen-dart"
cat > "$plugin" <<SH
#!/usr/bin/env bash
cd "$PWD" && exec dart run protoc_plugin:protoc_plugin "\$@"
SH
chmod +x "$plugin"

rm -rf "$OUT"
mkdir -p "$OUT"
"$PROTOC" \
  --plugin=protoc-gen-dart="$plugin" \
  --dart_out="$OUT" \
  --proto_path=../../proto \
  ../../proto/telemetry.proto
dart format "$OUT" >/dev/null
echo "generated: $(ls "$OUT" | tr '\n' ' ')"
