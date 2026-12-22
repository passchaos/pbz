#!/usr/bin/env python3
"""Verify the POSIX validation scripts reject failed and incomplete runs."""

import os
from pathlib import Path
import shutil
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parents[1]


def executable(path, source):
    path.write_text(source)
    path.chmod(0o755)


def main():
    if os.name == "nt" or shutil.which("sh") is None:
        print("POSIX validation script checks require sh")
        return
    with tempfile.TemporaryDirectory(prefix="pbz-validation-") as directory:
        tmp = Path(directory)
        sources = tmp / "protobuf-36.2"
        (sources / "src").mkdir(parents=True)
        (sources / "editions").mkdir()
        (sources / "src/a.proto").write_text("")
        (sources / "src/b.proto").write_text("")
        build = tmp / "build-36.2"
        build.mkdir()
        executable(build / "protoc", '''#!/bin/sh
for arg; do
  case "$arg" in --descriptor_set_out=*) : > "${arg#*=}" ;; esac
done
exit 0
''')
        bin_dir = tmp / "bin"
        bin_dir.mkdir()
        probe = tmp / "probe"
        executable(probe, '''#!/bin/sh
case "$1" in
  parse|strict)
    case "$PBZ_VALIDATION_FAULT" in
      failed) exit 73 ;;
      partial) printf 'OK\\ta.proto\\n' ;;
      empty) ;;
    esac ;;
  roundtrip) cp "$2" "$3" ;;
esac
''')
        executable(bin_dir / "zig", '''#!/bin/sh
for arg; do
  case "$arg" in
    -femit-bin=*) cp "$PBZ_VALIDATION_PROBE" "${arg#*=}"; chmod +x "${arg#*=}"; exit 0 ;;
  esac
done
exit 77
''')
        env = dict(os.environ, PATH=f"{bin_dir}{os.pathsep}{os.environ['PATH']}",
                   PBZ_CONFORMANCE_CACHE=str(tmp), PBZ_VALIDATION_PROBE=str(probe))
        for fault in ("failed", "partial", "empty"):
            result = subprocess.run(["sh", str(ROOT / "tools/run_corpus_differential.sh")],
                                    env=dict(env, PBZ_VALIDATION_FAULT=fault), capture_output=True, text=True)
            if result.returncode == 0:
                raise SystemExit(f"corpus validation accepted a {fault} run")
            if fault != "failed" and "incomplete" not in result.stderr:
                raise SystemExit(result.stderr)
        marker = tmp / "runner-used"
        runner = tmp / "runner"
        executable(runner, f"#!/bin/sh\ntouch '{marker}'\nexit 0\n")
        descriptor = tmp / "descriptor"
        descriptor.write_text("")
        env.update(CONFORMANCE_TEST_RUNNER=str(runner), PBZ_CONFORMANCE_DESCRIPTOR_SET=str(descriptor),
                   PBZ_CONFORMANCE_OUTPUT_DIR=str(tmp / "results"), PBZ_CONFORMANCE_MODE="generated")
        result = subprocess.run(["sh", str(ROOT / "tools/run_conformance.sh")], env=env, capture_output=True)
        if result.returncode != 77 or marker.exists():
            raise SystemExit("generated conformance did not fail at the failed generated build")
    print("validation failure smoke test passed")


if __name__ == "__main__":
    main()
