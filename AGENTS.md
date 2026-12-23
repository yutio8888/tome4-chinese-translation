# Tome4 汉化仓库代理说明（维护期唯一权威入口）

本文件适用于整个仓库。项目已进入 **ToME4 1.7.6 稳定维护与体验打磨期**（全库 29,554 条发布必审单元的基础审核已完成；规范译文 30,317 条 / 11 组件，术语库 931 条数据行），**不再默认套用重型 Paseo v2 / WP2-Lite 批号合同**。

## 按需读取

- 当前状态与待办：[`handoff.md`](handoff.md)
- 日常维护闭环与发版：[`docs/maintenance-workflow.md`](docs/maintenance-workflow.md)
- 文档总索引（区分现行与归档）：[`docs/README.md`](docs/README.md)
- 术语使用规则：[`TERMINOLOGY.md`](TERMINOLOGY.md)（按词、领域与 `source_tag` 查询 `terminology/`）
- 工具命令与 Lua 环境：[`i18n/README.md`](i18n/README.md)
- 常见操作陷阱 / 运行时键冲突：[`docs/lessons-learned.md`](docs/lessons-learned.md)、[`docs/runtime-key-collisions.md`](docs/runtime-key-collisions.md)

## 有效红线（不得突破）

1. **术语表 S2.4 `reject` 红线**：`terminology/*.tsv` 为 9 列（含 `reject` 阻断列），命中即由 `tools/audit_dynamic.py` 退出码 1 拦截。修改高复用术语时先改 `terminology/` 再改 Lua；保留 `t(...)` 第三参数 `source_tag`（单测已改为结构与红线校验，可按需正常增删术语行）。
2. **跨组件运行键冲突检查**：改译文前排查同文件与跨组件共享运行键，严禁仅按英文原文全局替换；由 `tools/scan_runtime_collisions.py` 守卫。
3. **固定引擎源码核验**：核心与引擎机制以 manifest 固定的公开源码 **`t-engine4 @ 624a67329`**（完整 commit 见 [`i18n/versions/tome-1.7.6.json`](i18n/versions/tome-1.7.6.json)）实际行为为准；三大官方 DLC 为 GPL v3 公开源码，可直接核验，但源码提交未固定，记录证据时必须如实标注。
4. **主开发分支与推送方式**：主分支与 GitHub 默认分支均为 **`master`**（基于已过滤干净历史），获授权后直接常规 `git push origin master`；[`tools/push_github.sh`](tools/push_github.sh) 仅作为旧 `develop` 分叉历史的退役镜像脚本保留，日常不再使用。
5. **禁止未经授权的外部写入**：未经当前会话明确授权，不得执行 push、开 PR、发布版本或写入发布仓库。
6. **开源与工具不变量**：保留 GPL v3 版权声明与源码对应关系；Lua 仅按 Lua 5.1 / LuaJIT + LPeg 0.10.2 运行（配置 `TOME_LUAJIT` 与 `TOME_LUAROCKS_ROOT`）；派生文件放 `.artifacts/i18n/`，含人工裁决的核验锚点放 `evidence/`。
7. **历史编排兼容说明**：旧项目 Skill（`$tome4-pi-review`、`$tome4-pi-file-review`、`$tome4-pi-subagent`）已归档（见 `archive/`），不再参与路由；原路径保留的 Paseo 契约仅供旧单测与历史追溯，仅在显式修改 `.ai/roles/` 或契约时跑 `python3 -B tools/paseo_contract_check.py`。

## 门禁入口

| 改动类型 | 必跑命令 | 说明 |
|---|---|---|
| 日常译文小修 | `bash tools/quick-gate.sh` | 快速门禁（~5 秒），覆盖日常译文校验 |
| 工具 / 结构 / 发版前改动 | `bash tools/ci-gates.sh` | 默认 15 项本地 CI 门禁（加 `--include-legacy` 运行含旧环境依赖测试的 17 项；步骤见 [`docs/agent-workflow.md`](docs/agent-workflow.md)） |
| 译文严格语法检查 | `python3 -B tools/i18n lint --strict` | 译文修改后必过 0 errors / 0 warnings |
| 纯文档改动 | 相对链接核对 + `git diff --check` | 若改动本文或契约，按影响范围补跑对应检查 |

## 维护态「三类任务 × 最佳模型」路由

模型输出不是最终事实，机制以固定源码为准；所有 finding 须有源码或语境证据，由主代理裁决后再修复。

| 任务类型 | 推荐路由 | 审核边界 |
|---|---|---|
| **流畅度 / 长文本润色** | `antigravity/gemini-helium` 主扫与润色 → `codex/gpt-6.3-astra` 抽检涉及数值 / 条件的条目 | 不改机制语义、不丢占位符 / 换行 / 标记 |
| **技能机制 / 动态描述 / 插件代码** | `codex/gpt-6.3-astra` 源码核验与克制审核 | 聚焦单人本地正常游戏场景，不过度防御 |
| **社区争议专名** | 先查 `terminology/` 与社区旧译 → 双模型提供候选 → **人类维护者拍板** | 未获批准不得擅自全局重命名 |

## 三条防过矫铁律

1. **源码用于防错、不用于注水**：不把引擎 bug、边缘分支或底层实现细节塞进玩家说明；英文与实现不一致时，只保留真正影响玩法决策的简洁纠偏。
2. **老玩家高识别度译名优先于字面重构**：社区已广泛认可的经典专名、技能名、神器名与地名，仅在误译、撞名或专名冲突时调整。
3. **按字符量与文本复杂度切片，不机械按条数切片**：短 UI 词条可合并处理，长技能说明、动态拼接文本与 lore 应控制单批阅读负荷。

## 权威顺序与完成标准

- 文档权威顺序：用户当前授权 > 本文件 > [`docs/maintenance-workflow.md`](docs/maintenance-workflow.md) > [`i18n/README.md`](i18n/README.md) > [`docs/agent-workflow.md`](docs/agent-workflow.md)（完整门禁参考）> 历史归档契约。
- 完成标准：普通维护需通过对应门禁、核验改动边界并给出清晰摘要与提交记录；纯文档任务核对事实、链接、空白与相关引用路径；非阻断 `pending`/`advisory` 不自动扩大任务范围。
- 停止交回用户：遇到未授权术语策略 / 全局改名、门禁失败无法归因、模型间实质分歧、范围歧义或需要外部 push / 发版时暂停交由维护者裁决。
