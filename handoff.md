# ToME4 汉化维护态交接快照（2026-12-30）

本项目已进入 **ToME4 1.7.6 稳定维护与体验打磨期**。规则与路由见 [`AGENTS.md`](AGENTS.md)，日常闭环与发版见 [`docs/maintenance-workflow.md`](docs/maintenance-workflow.md)，文档索引见 [`docs/README.md`](docs/README.md)。

> 2026-12-11 及之前的完整历史流水（563 行）已无损归档至 [`docs/archive/handoff-2026-history.md`](docs/archive/handoff-2026-history.md)。

## 一、当前基线

| 项目 | 当前值 |
|---|---|
| 目标版本与核心源码 | `tome-1.7.6` / `t-engine4 @ 624a67329`（完整 commit 见 [`i18n/versions/tome-1.7.6.json`](i18n/versions/tome-1.7.6.json)） |
| 译文与审核规模 | 规范译文 30,317 条（11 组件）；release-required 29,554 条基础审核已完成 |
| 术语库 | 11 领域 TSV，931 条数据行（含表头 942 行），9 列（含 S2.4 `reject` 阻断列） |
| 最新发布版本 | `tome4-chn-mod` **`v0.3.24`**（2026-12-30，`master @ 250dad5`，源提交 `3a722103a`，14,937 条 + 443 条 `null_translation`，含 Possessors 208 条） |
| 发布凭据 | [`evidence/releases/addon-0.3.24.json`](evidence/releases/addon-0.3.24.json) · [发布说明](evidence/releases/addon-0.3.24-release-notes.md) |
| 清理前快照标签 | `archive/evidence-pre-cleanup-20261120`（`evidence/` 已精简，活跃账本为 `evidence/lite-review/state-snapshot.json` + `ledger.jsonl`） |

## 二、近期已合入进展（`v0.3.21` 之后）

- **`8a9fe6cd48`（2026-12-13）**：合入 PR #4 精选 138 条高价值译文修复（覆盖 6 个 locale 文件），经盲审与完整门禁验证。见 [`evidence/quality/pr4-high-value-fixes-20261213.md`](evidence/quality/pr4-high-value-fixes-20261213.md)。
- **`b57d7a8024`（2026-12-19）**：`tome-possessors.lua` 流畅度润色与机制纠偏（跨 5 文件共 116 处，含 10 项源码核验机制修复、跨组件 `Epidemic` 同步及 `Automated Repair System` 修正），经 Gemini Helium 主扫与 `codex/gpt-6.3-astra` APPROVE。见 [`evidence/quality/helium-possessors-fluency-20261219.md`](evidence/quality/helium-possessors-fluency-20261219.md)。
- **`53fcb29d17`（2026-12-23）**：`mod-tome.lua` 对齐格挡（Block）抗性加成描述与源码原文。
- **2026-12-23 工程减负与工具链升级**（已全部合入本地 `develop`）：
  - 默认 `tools/ci-gates.sh` 剥离旧环境依赖单测至 `--include-legacy`（干净环境 15/15 PASS）；新增 5 秒 `tools/quick-gate.sh`；移除术语表 `931 rows` 硬编码断言；更新 `tools/lite_dispatch.sh` 与 `tools/lite_review.py` 默认模型及三条防过矫铁律。
  - 瘦身 `AGENTS.md` / `handoff.md`、新建 `docs/maintenance-workflow.md` 并归档 11 份历史文档至 `docs/archive/`；本地历史缓存从 100 GB 瘦身至 <1 GB。
  - 打通 `tome-possessors.lua` 发布链路（纳入 `dlc-addon` 发布层，临时目录 publish 实测导出 208 条、0 跨组件冲突）。

- **2026-12-23 主分支切换为 `master`**：将本地与 GitHub 默认分支无损 fast-forward 切换为基于干净过滤历史的 `master`（告别 `tools/push_github.sh` 镜像分叉，恢复常规 `git push origin master`；旧本地 `master` 与旧 `develop` 已分别留存于本地标签 `archive/old-local-master-202608` 与 `archive/local-develop-pre-master-20261223`）。

- **2026-12-23 ~ 12-24 审阅打磨与 `v0.3.22` 发布**：
  - `0aec59373` / `f40c6807e`：Gemini Helium 94 条核心与三大 DLC 审阅修订 + GPT-6.3 Astra 源码抽检闭环（见 [`evidence/quality/gemini-review-20261223.md`](evidence/quality/gemini-review-20261223.md)）。
  - `90be7f729`：中文全角标点纳入 `_SPACING_SEPARATORS` 并清理全库 214 条译文 / 318 处多余空格；正式结案保留 `暴击摆脱`。
  - `742511b31` / `edc4fdf1a`：两轮共 120 条不重叠分层随机盲审（P1 仅 0.83%）全部 13 项修复落地（见 [`random-sample-20261224.md`](evidence/quality/random-sample-20261224.md)、[`random-sample-20261224-r2.md`](evidence/quality/random-sample-20261224-r2.md)）。
  - **`v0.3.22` 已发布**：`tome4-chn-mod @ e1e11f9`（14,828 条，首次含 Possessors 208 条与随机神器材质前缀修复）。
- **2026-12-26 ~ 12-27 三批 Carbon 抽查 + 四大主题全仓收口与 `v0.3.23` 发布**：
  - `b839108b2` / `95cddbf9d` / `342b48543`：三批共 720 条 4 路 Carbon 分层随机盲审全部 22 条 P1/P2 修复落地（后 480 条连续 0 P1；见 `evidence/quality/carbon-sample-*.md`）。
  - `cc790bc32` / `819d76d31` / `996e54d8f` / `39c4ae679`：四大全仓主题专项扫查 503 条集中收口（T4 机制/引擎 6 条含跨组件 8 处、T3 全角标点后 349 处多余空格、T1 61 条直引号与颜色间距、T2 186 条中文半角括号统一，见 [`thematic-sweep-20261227.md`](evidence/quality/thematic-sweep-20261227.md)）。
  - **`v0.3.23` 已发布**：`tome4-chn-mod @ d645864`（14,921 条 + 2 条随机 Boss 排除词条同步），`tome-chn-mod.teaa` 下载校验与 GitHub Release 完成。
- **2026-12-30 同源译名统一与 `v0.3.24` 发布**
  - `213b49f63` 将掉落物与手札标题统一为「盗贼从背后来」。`3a722103a` 统一其余 24 项技能、状态、手札、商店、NPC 与界面译名。两次提交共统一 25 项，含联动修改共涉及 31 条 Lua 译文和 4 条术语记录。
  - [`v0.3.24` 已发布](https://github.com/yutio8888/tome4-chn-mod/releases/tag/v0.3.24)（`tome4-chn-mod @ 250dad5`）。主译文增至 14,937 条，随机 Boss 排除项新增「皱巴巴的信」。回下载的 `tome-chn-mod.teaa` 与上传包逐字节一致，SHA-256 与 GitHub 摘要一致。

## 三、当前状态

- 源仓库截至 `3a722103a` 的译文变更已随 `v0.3.24` 发布，发布仓库 `master` 与远端同步至 `250dad5`。

## 四、已知待决事项

- **`失防诅咒`（`Curse of Defenselessness`）**：`0582` 已由「无防备诅咒」改为「失防诅咒」并同步至 `mod-tome.lua`、`tome-ashes-urhrok.lua` 及 `terminology/{combat,talents}.tsv`（见 [`evidence/quality/skill-names-20261204.md`](evidence/quality/skill-names-20261204.md)），保留待维护者按社区反馈做最终复核确认。
- **`乌瑞斯拉克沉睡处`（`Ureslak's Host`）**：DLC 地名读法待确认（见 [`evidence/quality/sample-20261130.md`](evidence/quality/sample-20261130.md)）。
- **DLC 基线与覆盖层**：Ashes（999）、Cults（2,444）、Embers（4,493）仅有提取快照 hash，DLC 源码仓库与 commit 仍 `unpinned`；`tome-possessors.lua` 已纳入 `dlc-addon` 发布层（`addon_eligible: true`），`tome-items-vault.lua` 暂未纳入。
- **既有 advisory（不自动扩大范围）**：
  - 22 条死键按原决定保留（`evidence/quality/dead-key-scan-20261111/`）。
  - 共享 `" and "` 连接词（岩石尖刺）、上游 Type ③ 数值/逻辑不一致清单（`0530–0536`）。
  - `Bloodstream` 上游键与插件专用键 `BLOODSTREAM_ZH_KEY` 保持分离，勿将上游键改回「变为原来的」。
  - 后续在发布仓库 [GitHub Issues](https://github.com/yutio8888/tome4-chn-mod/issues) 收集玩家实机抽查反馈。

## 五、恢复与环境提示

- 常用门禁：日常译文小修跑 `bash tools/quick-gate.sh`（~5 秒）；工具/结构/发版跑 `bash tools/ci-gates.sh`（干净环境默认 15/15 PASS，无需额外 `PATH` 或 `TOME_PASEO_WORKSPACE`；加 `--include-legacy` 运行旧环境依赖测试）。
- 保持 `i18n/versions/tome-1.7.6.json` 中 `repositories.addon.commit` pin 不变；术语表已改为结构与红线校验，可按需正常维护。
