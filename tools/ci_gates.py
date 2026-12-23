#!/usr/bin/env python3
"""Public full-gate entry; no environment marker or saved-receipt bypass."""
import argparse
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from i18nlib import gate_results


def main(argv=None):
    parser = argparse.ArgumentParser(prog="tools/ci-gates.sh", allow_abbrev=False)
    parser.add_argument("--skip-build", action="store_true")
    parser.add_argument("--include-legacy", "--legacy", action="store_true",
                        help="also run quality-facts (Pi) and contract-suite (Paseo)")
    args = parser.parse_args(argv)
    result = gate_results.run(Path(__file__).resolve().parents[1], skip_build=args.skip_build,
                              include_legacy=args.include_legacy)
    return 0 if result["success"] else 1


if __name__ == "__main__":
    sys.exit(main())
