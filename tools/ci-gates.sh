#!/usr/bin/env bash
# 默认执行维护门禁。--include-legacy 加跑依赖旧 Pi 和 Paseo 环境的两组测试。
# --skip-build 的影响范围依据与正式批次限制见 docs/agent-workflow.md 的验证矩阵。
set -eu

for arg in "$@"; do
    case "$arg" in
        --skip-build|--include-legacy|--legacy) ;;
        *)
            printf 'ERROR: unknown argument: %s\n' "$arg" >&2
            printf 'Usage: %s [--skip-build] [--include-legacy|--legacy]\n' "$0" >&2
            exit 2
            ;;
    esac
done

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"
exec python3 -B "$ROOT/tools/ci_gates.py" "$@"
