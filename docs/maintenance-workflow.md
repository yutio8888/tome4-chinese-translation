# ToME4 汉化日常维护工作流

本文面向 **ToME4 1.7.6 稳定维护与体验打磨期**，替代早期重型批量生产操作指南；红线与模型路由以 [`AGENTS.md`](../AGENTS.md) 为准。

## 一、日常 4 步维护闭环

### 1. 收集与分诊

- 来源：玩家反馈 / GitHub Issues、定期质量抽检、社区专名提案。
- 先归入三类任务（按 [`AGENTS.md`](../AGENTS.md#维护态三类任务--最佳模型路由) 选择模型）：
  1. **流畅度 / 长文本润色**：`antigravity/gemini-helium` 主扫润色 → `codex/gpt-6.3-astra` 抽检数值与条件条目。
  2. **技能机制 / 动态描述 / 插件代码**：`codex/gpt-6.3-astra` 对照源码核验，聚焦单人本地正常游戏场景。
  3. **社区争议专名**：先查 `terminology/` 与历史裁决，双模型出候选，交人类维护者拍板。
- **切片原则**：按字符量与文本复杂度切片，不机械按条数切片。

### 2. 查源码与跨组件同键

- **核心与引擎**：以固定提交 `t-engine4 @ 624a67329` 为准（如 `git -C <engine-root> show 624a67329:<path>`），勿用未固定工作树覆盖。
- **官方 DLC**（GPL v3 公开源码）：核验实际源码并明确标注「DLC 来源提交未固定」。`tome-possessors.lua` 已纳入 `dlc-addon` 发布层（`addon_eligible: true`）；`tome-items-vault.lua` 暂未映射至插件覆盖层。
- **键位与冲突排查**：
  - 核对 `t(...)` 第三参数 `source_tag` 与所属 section，确认不是死键（参考 `evidence/quality/dead-key-scan-20261111/`）。
  - 检查同文件及跨组件是否存在相同运行键（参考 [`runtime-key-collisions.md`](runtime-key-collisions.md)），需要同步时一并修改，避免无意覆盖其他语义。
  - 若涉及术语或高复用专名，先查 `terminology/*.tsv` 的 `preferred` 与 `reject` 列。

### 3. 修改与快检

- 修改顺序：高复用术语先更新 `terminology/*.tsv`，再改对应 `*.lua`。
- 编辑准则：遵循三条防过矫铁律——源码防错不注水、经典高识别度译名优先、保留占位符 / 标记 / 换行 / `args_order` 不变量。
- 运行门禁：
  - 日常译文小修：
    ```bash
    bash tools/quick-gate.sh
    ```
    （约 5 秒，覆盖日常译文校验；需确保 `python3 -B tools/i18n lint --strict` 0 errors / 0 warnings。）
  - 工具、结构、术语红线或发版前改动：
    ```bash
    bash tools/ci-gates.sh
    ```
    （干净环境默认 15 项本地 CI 门禁，无需额外 `PATH` 或 `TOME_PASEO_WORKSPACE`；加 `--include-legacy` 可运行含旧环境依赖测试的 17 项，步骤细节见 [`agent-workflow.md`](agent-workflow.md)。）
- 常用环境提示：如本地直接运行 Lua 5.1 / LuaJIT，按 [`i18n/README.md`](../i18n/README.md) 配置 `TOME_LUAJIT` 与 `TOME_LUAROCKS_ROOT`。

### 4. 轻量复核与提交

- 对涉及数值、条件、机制或跨文件联动的修改做轻量独立复核；将重要核验结论与裁决记录到 `evidence/quality/<topic-date>.md`（可重生成的临时文件留在 `.artifacts/i18n/`）。
- 按需更新 [`../handoff.md`](../handoff.md) 的近期进展与待办。
- 本地提交前跑 `git diff --check` 确认无空白错误，commit message 简洁说明改动文件、原因与验证结果。
- **推送远端**（需授权）：主分支与远端默认分支均为 `master`，直接常规推送即可（`tools/push_github.sh` 仅留作旧 `develop` 历史参考，不再使用）：
  ```bash
  git push origin master
  ```

## 二、发版流程（`tools/i18n publish` → `tome4-chn-mod`）

发版须获得维护者明确授权，本地发布验收只做版本、包完整性与门禁核对，不阻断于本地长流程游玩测试。

1. **源仓库完整门禁**：在待发版提交上跑通 `bash tools/ci-gates.sh`（默认 15/15 PASS）。
2. **发布预演（dry-run）**：
   ```bash
   python3 -B tools/i18n publish --json
   ```
   确认 `ok: true`，运行时键校验 `missing / mismatched / redundant / unexpected` 全部为 0；核对核心 / 引擎 / 官方 DLC（Ashes、Cults、Embers、Possessors）条目数及 `null_translation.lua` 条数无异常。
3. **写入发布仓库**：
   ```bash
   python3 -B tools/i18n publish --apply --bump --commit
   ```
   （按需分步确认 diff；保持 `i18n/versions/tome-1.7.6.json` 中的 `repositories.addon.commit` pin 不动。）
4. **打包与校验**：
   - 在发布仓库确认插件测试通过（Lua 5.1 / LuaJIT、`luajit -bl` 字节码检查、动态说明与碰撞基线）。
   - 生成并上传 `tome-chn-mod.teaa`（`ZIP_STORED`），回下载校验 SHA-256 与归档文件数一致。
5. **归档凭据与同步**：
   - 在源仓库写入 `evidence/releases/addon-<version>.json` 与 `evidence/releases/addon-<version>-release-notes.md`。
   - 更新 `handoff.md`，经授权后推送 `origin/master`，并在发布仓库打标签发布。

## 三、玩家实机抽查项（发布后验收）

Release 说明中附以下轻量检查点，鼓励测试玩家通过发布仓库 Issues 反馈：

- **开局与界面**：主菜单、战役/职业/种族描述、快捷键名、游戏选项页签无英文回退或异常截断。
- **改动回归**：本次版本重点修改的技能、物品、状态与剧情文本，关注占位符代入、换行、引号与冒号间距。
- **技能与动态描述**：括号短描述分隔清晰、数值/冷却/回合与实机一致，无重复百分号或语序倒置。
- **装备与物品**：词缀拼接、神器名称/说明、装备比较与人偶栏材质简称正常，无键冲突错义。
- **状态与日志**：增益/减益图标悬停提示、伤害/护盾/死亡日志可读，无错位或漏译。
- **DLC 与存档**：三大官方 DLC（Ashes / Cults / Embers）受影响区域、任务与旧存档加载正常。
