# ToME4 汉化维护态交接快照（2026-12-23）

本项目已进入 **ToME4 1.7.6 稳定维护与体验打磨期**。规则与路由见 [`AGENTS.md`](AGENTS.md)，日常闭环与发版见 [`docs/maintenance-workflow.md`](docs/maintenance-workflow.md)，文档索引见 [`docs/README.md`](docs/README.md)。

> 2026-12-11 及之前的完整历史流水（563 行）已无损归档至 [`docs/archive/handoff-2026-history.md`](docs/archive/handoff-2026-history.md)。

## 一、当前基线

| 项目 | 当前值 |
|---|---|
| 目标版本与核心源码 | `tome-1.7.6` / `t-engine4 @ 624a67329`（完整 commit 见 [`i18n/versions/tome-1.7.6.json`](i18n/versions/tome-1.7.6.json)） |
| 译文与审核规模 | 规范译文 30,317 条（11 组件）；release-required 29,554 条基础审核已完成 |
| 术语库 | 11 领域 TSV，931 条数据行（含表头 942 行），9 列（含 S2.4 `reject` 阻断列） |
| 最新发布版本 | `tome4-chn-mod` **`v0.3.21`**（2026-12-11，`master @ 0fea738`，源提交 `7bc38a8ea4`，14,522 条 + 443 条 `null_translation`） |
| 发布凭据 | [`evidence/releases/addon-0.3.21.json`](evidence/releases/addon-0.3.21.json) · [发布说明](evidence/releases/addon-0.3.21-release-notes.md) |
| 清理前快照标签 | `archive/evidence-pre-cleanup-20261120`（`evidence/` 已精简，活跃账本为 `evidence/lite-review/state-snapshot.json` + `ledger.jsonl`） |

## 二、近期已合入进展（`v0.3.21` 之后）

- **`8a9fe6cd48`（2026-12-13）**：合入 PR #4 精选 138 条高价值译文修复（覆盖 6 个 locale 文件），经 `codex/gpt-6.2-sol` 盲审与 17/17 完整门禁验证。见 [`evidence/quality/pr4-high-value-fixes-20261213.md`](evidence/quality/pr4-high-value-fixes-20261213.md)。
- **`b57d7a8024`（2026-12-19）**：`tome-possessors.lua` 流畅度润色与机制纠偏（跨 5 文件共 116 处，含 10 项源码核验机制修复、跨组件 `Epidemic` 同步及 `Automated Repair System` 修正），经 Gemini Helium 主扫与 `codex/gpt-6.3-astra` APPROVE。见 [`evidence/quality/helium-possessors-fluency-20261219.md`](evidence/quality/helium-possessors-fluency-20261219.md)。
- **`53fcb29d17`（2026-12-23）**：`mod-tome.lua` 对齐格挡（Block）抗性加成描述与源码原文。

## 三、待推送 / 待发版事项

1. **源仓库同步与下一版本发版**（均须维护者明确授权）：
   - 本地 `develop` 较 `v0.3.21` 新增 `8a9fe6cd48`、`b57d7a8024`、`53fcb29d17` 等译文提交；推送须经 `tools/push_github.sh` 过滤镜像脚本（严禁直接 `git push origin develop`）。
   - 发布下一插件版本前跑通 `bash tools/ci-gates.sh` 与 `python3 -B tools/i18n publish --json`（dry-run）；`tome-possessors.lua` 目前 `addon_eligible: false`，若未映射覆盖层则仅留在源仓库。
2. **并行工程优化分支合入**：
   - Track 2（本分支 `docs/p0-maintenance-slimdown`）：完成 `AGENTS.md`、`docs/maintenance-workflow.md`、`handoff.md`、`docs/README.md` 瘦身及历史文档归档。
   - 待与 `chore/p0-gates-and-routing`（提供 `tools/quick-gate.sh` 等门禁脚本）和 `feat/p0-possessors-publish` 等并行分支协同合入。

## 四、已知待决事项

- **`失防诅咒`（`Curse of Defenselessness`）**：`0582` 已由「无防备诅咒」改为「失防诅咒」并同步至 `mod-tome.lua`、`tome-ashes-urhrok.lua` 及 `terminology/{combat,talents}.tsv`（见 [`evidence/quality/skill-names-20261204.md`](evidence/quality/skill-names-20261204.md)），保留待维护者按社区反馈做最终复核确认。
- **`乌瑞斯拉克沉睡处`（`Ureslak's Host`）**：DLC 地名读法待确认（见 [`evidence/quality/sample-20261130.md`](evidence/quality/sample-20261130.md)）。
- **DLC 基线与覆盖层**：Ashes（999）、Cults（2,444）、Embers（4,493）仅有提取快照 hash，DLC 源码仓库与 commit 仍 `unpinned`；`tome-possessors.lua` 与 `tome-items-vault.lua` 暂未纳入插件覆盖层（`addon_eligible: false`）。
- **既有 advisory（不自动扩大范围）**：
  - 22 条死键按原决定保留（`evidence/quality/dead-key-scan-20261111/`）。
  - 共享 `" and "` 连接词（岩石尖刺）、上游 Type ③ 数值/逻辑不一致清单（`0530–0536`）。
  - `Bloodstream` 上游键与插件专用键 `BLOODSTREAM_ZH_KEY` 保持分离，勿将上游键改回「变为原来的」。
  - 后续在发布仓库 [GitHub Issues](https://github.com/yutio8888/tome4-chn-mod/issues) 收集玩家实机抽查反馈。

## 五、恢复与环境提示

- 常用门禁：日常译文小修跑 `bash tools/quick-gate.sh`；工具/结构/发版跑 `bash tools/ci-gates.sh`。
- 完整门禁如涉及 LuaJIT / Node 工具链，前置 `PATH=/opt/agents/pi/current/node_modules/.bin:$PATH` 并配置 `TOME_LUAJIT` 与 `TOME_LUAROCKS_ROOT`。
- 保持 `i18n/versions/tome-1.7.6.json` 中 `repositories.addon.commit` pin 不变；保持 `terminology/*.tsv` 数据行数 931 行（除非同步修改单测断言）。
