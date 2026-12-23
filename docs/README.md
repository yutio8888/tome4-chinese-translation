# 文档索引

项目已进入 **ToME4 1.7.6 稳定维护与体验打磨期**。本索引明确区分「现行有效文档」与「历史归档文档」，避免按早期批量生产阶段文档操作。

## 一、现行有效文档（日常维护入口）

| 文档 | 用途 |
|---|---|
| [`../AGENTS.md`](../AGENTS.md) | 维护期唯一权威入口：红线、门禁、三类任务路由、防过矫铁律 |
| [`../handoff.md`](../handoff.md) | 当前维护态基线、近期进展、待发版与已知待决事项 |
| [`maintenance-workflow.md`](maintenance-workflow.md) | 日常 4 步维护闭环、`tools/i18n publish` 发版要点与玩家抽查项 |
| [`../TERMINOLOGY.md`](../TERMINOLOGY.md) | 术语库使用规则（配合 `terminology/*.tsv` 9 列与 `reject` 红线） |
| [`../i18n/README.md`](../i18n/README.md) | `tools/i18n` 命令说明、Lua 5.1/LuaJIT 环境与 manifest 配置 |
| [`runtime-key-collisions.md`](runtime-key-collisions.md) | 运行时键冲突成因与 `tools/scan_runtime_collisions.py` 依据 |
| [`lessons-learned.md`](lessons-learned.md) | 常见操作陷阱与经验教训（按需查阅） |
| [`distance-unit-ge-20261101.md`](distance-unit-ge-20261101.md) | 距离单位「格」与 lore 例外约定 |
| [`terminology-provenance/shantiz-the-stormblade.md`](terminology-provenance/shantiz-the-stormblade.md) | 专名溯源备查记录 |
| [`agent-workflow.md`](agent-workflow.md) | **参考文档**：保留为 `tools/ci-gates.sh` 17 项完整门禁验证矩阵与早期批次细则 |

## 二、留位供旧单测／工具查证的历史合同与文档（勿作日常维护依据）

下列文件仍被 `tests/` 或 `tools/` 按原路径硬编码引用，故**留在 `docs/` 原路径不移动**，并在顶部标注了历史归档提示。请仅在排查对应旧工具或单测时查阅。

| 文档 | 引用方 |
|---|---|
| [`paseo-orchestration-v2-contract.md`](paseo-orchestration-v2-contract.md) | `tools/paseo_contract_check.py`、`tests/i18n/test_contextual_anchor_preflight.py`、`tests/i18n/test_toolchain_contracts.py`、`tools/orchestration/README.md` |
| [`paseo-translation-context-review-v1-contract.md`](paseo-translation-context-review-v1-contract.md) | `tools/paseo_contract_check.py`、`tools/pi-review`、`tools/i18nlib/pi_tmux.py`、`tests/i18n/test_contextual_anchor_preflight.py`、`tests/i18n/test_toolchain_contracts.py` |
| [`paseo-translation-context-review-v2-contract.md`](paseo-translation-context-review-v2-contract.md) | `tools/paseo_contract_check.py`、`tools/orchestration/review_prompts.py`、`tools/orchestration/README.md`、`tests/i18n/test_review_prompts.py` |
| [`paseo-translation-surface-screen-v1-contract.md`](paseo-translation-surface-screen-v1-contract.md) | `tools/paseo_contract_check.py`、`tools/surface_screen_result_check.py`、`tools/orchestration/review_prompts.py`、`tools/orchestration/README.md`、`tests/i18n/test_review_prompts.py` |
| [`paseo-clause-test-coverage.md`](paseo-clause-test-coverage.md) | `tools/paseo_contract_check.py` |
| [`lite-review-workflow-20261101.md`](lite-review-workflow-20261101.md) | `tools/lite_close.sh`、`tools/lite_gates.py` |
| [`lite-review-reviewer.md`](lite-review-reviewer.md) | `tools/lite_review.py` |
| [`review-operations-guide.md`](review-operations-guide.md) | `tools/orchestration/README.md`、`tools/orchestration/freeze_workset.py`（配套模板见 [`review-operations/templates/`](review-operations/templates/README.md)） |
| [`translation-review-production-convergence-spec.md`](translation-review-production-convergence-spec.md) | `tools/translation_review_ledger.py` |
| [`p1-execution-plan.md`](p1-execution-plan.md) | `tools/p1_select_batch.py` |
| [`projection-optimization-plan-20260924.md`](projection-optimization-plan-20260924.md) | `tools/i18nlib/projection_cache.py` |
| [`terminology-review-round-2.md`](terminology-review-round-2.md) | `tools/audit_dynamic.py`、`tests/i18n/test_terminology_inventory.py` |
| [`translation-quality-evaluator-v3.md`](translation-quality-evaluator-v3.md) | `tests/i18n/test_toolchain_contracts.py` |
| [`translation-quality-phase-1.md`](translation-quality-phase-1.md) | `tools/i18nlib/quality.py` |
| [`translation-quality-system.md`](translation-quality-system.md) | `tools/i18nlib/quality.py` |

## 三、已归档历史阶段文档（[`docs/archive/`](archive/)）

下列文档未被 `tests/` 或 `tools/` 直接引用，已通过 `git mv` 归档（`handoff-2026-history.md` 为原 `handoff.md` 完整副本）；部分归档正文内的相对链接保留其归档前原路径，仅供追溯：

| 文档 | 内容摘要 |
|---|---|
| [`archive/handoff-2026-history.md`](archive/handoff-2026-history.md) | 2026-12-11 及之前的 `handoff.md` 完整历史流水（563 行） |
| [`archive/project-roadmap.md`](archive/project-roadmap.md) | 早期项目阶段路线图 |
| [`archive/translation-production-review-v2-lite-plan.md`](archive/translation-production-review-v2-lite-plan.md) | WP2-Lite 批量审核管线设计 |
| [`archive/full-translation-review-plan-20261013.md`](archive/full-translation-review-plan-20261013.md) | 2026-10 全量发行审核方案 |
| [`archive/full-review-parallel-efficiency-plan-20261016.md`](archive/full-review-parallel-efficiency-plan-20261016.md) | 全量审核并行效率优化计划 |
| [`archive/modified-mechanics-review-plan-20261001.md`](archive/modified-mechanics-review-plan-20261001.md) | 已修改机制译文专项复核方案 |
| [`archive/awkward-descriptions-full-scan-plan-20261003.md`](archive/awkward-descriptions-full-scan-plan-20261003.md) | 生硬描述 A/B/C 档扫描计划 |
| [`archive/translation-quality-assessment-20261013.md`](archive/translation-quality-assessment-20261013.md) | 2026-10 译文质量评估记录 |
| [`archive/ai-translation-proofreading-technical-report-20260930.md`](archive/ai-translation-proofreading-technical-report-20260930.md) | AI 翻译校对阶段性技术报告 |
| [`archive/projection-optimization-stage1-results-20260924.md`](archive/projection-optimization-stage1-results-20260924.md) | 投影优化阶段一实测结果 |
| [`archive/projection-optimization-stage2-results-20260924.md`](archive/projection-optimization-stage2-results-20260924.md) | 投影优化阶段二实测结果 |
| [`archive/review-tool-speed-results-20260925.md`](archive/review-tool-speed-results-20260925.md) | 门禁与投影校验提速实测结果 |

## 四、更早历史归档目录

- [`../deprecated/README.md`](../deprecated/README.md)：更早被取代的方案、报告与 2026-09 阶段交接。
- [`../archive/README.md`](../archive/README.md)：pi CLI 时代已退役的路由层 Skill 与契约资产。
- [`../tools/orchestration/README.md`](../tools/orchestration/README.md)：历史编排脚本清单。
