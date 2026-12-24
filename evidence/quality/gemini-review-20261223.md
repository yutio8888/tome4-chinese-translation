# Gemini Helium 审阅与调整记录（2026-12-23）

- **分支与基线**：`i18n/gemini-review-20261223`（基于 `master @ da5ca44ebc`）
- **核心核验基准**：manifest 固定公开源码 `t-engine4 @ 624a67329`（完整 commit 见 [`i18n/versions/tome-1.7.6.json`](../../i18n/versions/tome-1.7.6.json)）
- **DLC 核验基准**：`/workspace/tome4-dlcs` 公开源码（Ashes / Cults / Embers，**来源提交未固定**）
- **审阅范围**：`mod-tome.lua`、`engine.lua`、`tome-ashes-urhrok.lua`、`tome-cults.lua`、`tome-orcs.lua`（`tome-possessors.lua` 已于 `9481556a08` 完成全量润色与机制核验，本轮无同键联动需求，未触碰；`mod-boot.lua` 仅同步 1 条与 `engine.lua:1822` 共享的运行键）。

## 改动统计

| 文件 | 改动条目数 / 总有效条目数 | 分类分布（一 / 二 / 三） |
| --- | ---: | --- |
| `mod-tome.lua` | 69 / 21,697 | 4 / 3 / 62 |
| `engine.lua` | 2 / 1,061 | 0 / 0 / 2 |
| `mod-boot.lua` | 1 / 283 | 0 / 0 / 1（与 `engine.lua:1822` 同键同步） |
| `tome-ashes-urhrok.lua` | 3 / 849 | 0 / 1 / 2 |
| `tome-cults.lua` | 11 / 2,043 | 0 / 0 / 11 |
| `tome-orcs.lua` | 8 / 3,904 | 0 / 1 / 7 |
| **合计** | **94** | **4 / 5 / 85** |

全部改动均严格保留 `source`、`source_tag`、占位符、`args_order`、富文本标记与合理换行，未修改 `terminology/*.tsv`，未触碰老玩家高识别度专名。

---

## 一、源码注水 / 冗余拆解 / 过矫文案清理（4 条）

经全量扫描 `引擎/源码/代码/实际/不会/不生效/注意/注：`、扩写比例及括号内补充条件后确认：继 `bd3ce80a33`（`0555` 第二轮去注水）与 `5e7af4ac2b`（格挡 Block 回退）之后，目标五文件中已无明显「强调未修引擎 bug」式免责声明。本轮仅精简 4 条偏臃肿或含填充词的描述：

1. `mod-tome.lua:23913`（`crimson-templar.lua`）：将偏实现拆解风格的失眠段落收紧为简洁玩家可读表述，同时保留已核验的真实机制（`EFF_INSOMNIA` 逐回合叠加至多 10 回合、醒后衰减、`20 - reduction` 睡眠抗性；核验来源 `t-engine4 @ 624a67329` `data/talents/cursed/crimson-templar.lua:193-197` 与 `data/timed_effects/mental.lua:2490-2512`）。
2. `mod-tome.lua:24123`（`Stalk` / `endless-hunt.lua`）：将 7 行臃肿排版压缩回贴合英文结构的 5 行，保留「追踪增益仅对该猎物生效」的关键防误解提示。
3. `mod-tome.lua:30260`（`Unflinching Resolve` / `conditioning.lua`）：将 8 行机械换行拆解收紧为 4 行，补齐优先级冒号与句号，并顺手消除「按比例加成」。
4. `mod-tome.lua:23569`（`survival.lua`）：`但实际仍留在当前位置` → `但仍留在当前位置`（英文为 `though you stay in your current location`，删去多余填充词「实际」）。

### 经源码核验后予以保留的简洁防误导纠偏 / 原文自带提示（未删改）

- **`tome-orcs.lua:5335`**（`mecharachnid.lua:760-770`，DLC 未固定）：`action` 调用 `self:project(tg, ...)` 而非 `tg2`，确实不会波及周围敌人，保留「（不会波及周围 %d 格内的其他敌人）」。本轮仅润色「进行攻击」/「的时候」。
- **`tome-orcs.lua:4362`**（`occult-technomancy.lua:46-47`，DLC 未固定）：确有 `src.turn_procs.metatemporal_spinner_retaliate` 限频，保留「同一攻击者每回合至多触发一次」。本轮仅润色末尾「的时候」。
- **`tome-orcs.lua:6520`**（`timed_effects/physical.lua:934-937`，DLC 未固定）：确有 `target.turn_procs.static_shock` 限频，保留「（同一攻击者每回合至多一次）」。
- **`tome-cults.lua:2843`**（`entropy.lua:37`，DLC 未固定）：`getPower` 为 `40 + self:combatTalentScale(t, 70, 120)`，确实不受法术强度直接加成，保留「该伤害不直接受法术强度加成。」。
- **其余经 `t-engine4 @ 624a67329` 或 DLC 核验属实的既有纠偏/原文提示**（全部保留）：`mod-tome.lua:21480`/`35386`（`LIGHTBLIGHT` 80 点阈值与每回合一次）、`mod-tome.lua:25882`（`DamageType.SLIME` 15% 减速与 `wil`）、`mod-tome.lua:26585`（`Defensive Throw` `getchance` 用灵巧）、`mod-tome.lua:29593`（`Create Alchemist Gems` 41–81 颗）、`mod-tome.lua:30062`（`DamageType.TERROR` 30% 混乱）、`mod-tome.lua:35619`（`EFF_SHADOW_CUT` `eff.dam/5` 对应 `×5`）、`mod-tome.lua:28856`（`Glacial Waste` 8 回合）、`mod-tome.lua:27543`（`Night Terror` `forceLevelup(self.level)`）、`mod-tome.lua:24808`（`Eldritch Stone` `friendlyfire=false`）、`tome-ashes-urhrok.lua:981`（`demonic-pact.lua:467,605` 固定值回血，DLC 未固定）、`tome-ashes-urhrok.lua:1140`（`EFF_CURSE_IMPOTENCE` 10 回合，DLC 未固定）、`tome-ashes-urhrok.lua:1182`（`Fire Shield` 半径 10，DLC 未固定）、`tome-orcs.lua:6346`（英文自带 `life under 0 is not shown`）、`tome-orcs.lua:6646`（`Stormcutter` `LIGHTNING_DAZE` 25% 眩晕，DLC 未固定）。
- `mod-tome.lua:21591`、`27312`、`28023`、`30221–30222` 均为英文原文自带 `Note:` 提示，予以保留。

---

## 二、P1/P2 机制口径一致化与残余术语修正（5 条）

| # | 位置 | 改动前 → 改动后 | 依据 |
| ---: | --- | --- | --- |
| 1 | `mod-tome.lua:41947` | `暴击摆脱率：` → `暴击摆脱：` | `t-engine4 @ 624a67329` `data/damage_types.lua:130-155`：`ignore_direct_crits` 实际降低额外暴击伤害倍率，而非触发概率。先去除误导性的「率」字，保留老玩家熟悉的「暴击摆脱」主词（是否全局改名交维护者裁决）。 |
| 2 | `tome-ashes-urhrok.lua:1393` | `暴击伤害降低 %d%%` → `额外暴击伤害降低 %d%%` | Ashes `data/talents/misc/races.lua:108`（DLC 未固定）使用 `ignore_direct_crits`，与 `mod-tome.lua` 同类技能（`:25111`、`:25294`、`:28834`、`:28852`、`:31533`、`:35442`、`:37410`）统一口径。 |
| 3 | `tome-orcs.lua:6283` | `且生命值降至 -%d 以下前不会死亡` → `死亡阈值降低 %d 点` | 落实 `helium-possessors-fluency-20261219.md` 遗留可选对齐项：与 `tome-orcs.lua:5344` 及 Embers `data/timed_effects/other.lua:538-563`（`addTemporaryValue("die_at", -eff.life)`，DLC 未固定）一致。 |
| 4 | `mod-tome.lua:21101` | `伤害受法强加成。` → `伤害受法术强度加成。` | 全库唯一残余简称「法强」，统一为「法术强度」；同时核验 `crusader.lua:108,115` 确认暴击率无双手限制、暴击触发效果需双手武器，保留原句结构。 |
| 5 | `mod-tome.lua:24801` | `反击（Counterstrike）状态` → `反击状态` | 去除玩家描述中残留的英文括号注记（同文件 `tome-orcs.lua` 与 `mod-tome.lua:31172/31589/37320` 均已统一译作「反击」）。 |

---

## 三、流畅度、欧化句式与半角/混排标点打磨（85 条）

- **消除机械直译「受 X 影响，Y 按比例加成。」→「Y 受 X 加成。」**（`mod-tome.lua` 28 条，目标五文件现已清零）：`:21240`、`:22019`、`:22031`、`:22414`、`:23430`、`:23592`、`:27134`、`:27143`、`:27149`、`:27155`、`:27167`、`:27177`、`:27187`、`:27199`、`:27225`、`:27231`、`:27251`、`:27275`、`:27294`、`:27324`、`:27327`、`:27502`、`:27526`、`:27534`、`:27543`、`:27991`、`:30442`、`:31794`（另 1 条位于 `:30260`，已计入第一节）。
- **半角标点与直引号统一为中文全角**（22 条）：
  - `mod-tome.lua`（16 条）：`:317`、`:319`、`:1363`、`:1366`、`:1372`、`:6798`、`:7437`、`:13468`、`:21335`、`:25989`、`:25992`、`:26046`、`:26083`、`:28019`、`:30703`、`:32327`
  - `engine.lua`（1 条）：`:1822`（`#{bold}#扩展包特性#{normal}#:` → `：`）
  - `mod-boot.lua`（1 条）：`:408`（与 `engine.lua:1822` 跨组件同键同步，确保 0 运行键冲突）
  - `tome-ashes-urhrok.lua`（1 条）：`:981`（评级列表 `:  ` → `：`）
  - `tome-cults.lua`（1 条）：`:3220`（`当触手处于缠绕状态:` → `：`）
  - `tome-orcs.lua`（2 条）：`:300`（`, ` → `、`）、`:5216`（三处重武器标签 `: ` → `：`）
  - 注：所有与 `talent-placeholder-spacing` 校验规则冲突的占位符侧空格均已按 lint 规范保留单个 ASCII 空格。
- **高频欧化句式 / 冗余词清理（「的时候」「如果……那么」「将会被」「被……所……」「进行攻击」等）**（35 条）：
  - `mod-tome.lua`（18 条）：`:2030`、`:7394`、`:13281`、`:21892`、`:22957`、`:23044`、`:23450`、`:28645`、`:30221`、`:30222`、`:30317`、`:30652`、`:34795`、`:35802`、`:35814`、`:35826`、`:35861`、`:41647`
  - `engine.lua`（1 条）：`:1029`
  - `tome-ashes-urhrok.lua`（1 条）：`:61`
  - `tome-cults.lua`（10 条）：`:266`、`:267`、`:384–388`、`:633`、`:3051`、`:3130`
  - `tome-orcs.lua`（5 条）：`:1466`、`:1753`（精简「重置目前剩余冷却时间最长的法术的冷却时间」→「重置剩余冷却时间最长的法术」）、`:4362`、`:5335`、`:8234`

---

## 四、涉及数值 / 条件 / 机制，建议交由 GPT-6.3 Astra 抽检的条目（8 条）

以下改动涉及机制措辞、属性/条件或效果精简，虽已逐条对照源码核验，仍建议按维护态路由交由 `codex/gpt-6.3-astra` 轻量抽检：

1. `mod-tome.lua:23913`（`Rosebloom` / 血绽，`crimson-templar.lua`：失眠机制精简表述是否准确且未丢关键信息）
2. `mod-tome.lua:24123`（`Stalk` 压缩后「仅对该猎物生效」及层数升降语义是否清晰准确）
3. `mod-tome.lua:30260`（`Unflinching Resolve` 压缩后 2/3/4 级解锁与优先级语义）
4. `mod-tome.lua:21101`（`Righteous Strength` `法强` → `法术强度` 及双手条件语义）
5. `mod-tome.lua:41947`（`LevelupDialog.lua` `暴击摆脱率：` → `暴击摆脱：`）
6. `tome-ashes-urhrok.lua:1393`（`Resilience of the Doomed` `额外暴击伤害降低 %d%%`）
7. `tome-orcs.lua:6283`（`EFF_AUTOMATED_REPAIR_SYSTEM` `死亡阈值降低 %d 点` 与 `:5344` 对齐）
8. `tome-orcs.lua:5335`（`tailsaw` 保留「不会波及周围 %d 格内的其他敌人」是否合适）

另附 1 条跨轮发现但本轮**未改**的核验参考：`mod-tome.lua:27543`（`Night Terror`）与 `mod-tome.lua:23913`、`mod-tome.lua:24808`、`mod-tome.lua:25882`、`mod-tome.lua:29593`、`mod-tome.lua:30062`、`mod-tome.lua:35619` 等既有译文与源码一致，若后续 GPT 抽检无需重复回退。

---

## 五、仅建议 / 待维护者裁决（未直接修改）

1. **「暴击摆脱」（`ignore_direct_crits`）全局命名策略**：
   - 涉及 `mod-tome.lua:1906`（`TooltipsData.lua` `#GOLD#暴击摆脱#LAST#`）、`:11811`（`generic ignore crit` → `通用暴击摆脱`）、`:41388`（`Crit. Shrug Off :` → `暴击摆脱：`）、`:41947`（本轮已去「率」改为 `暴击摆脱：`）。
   - 建议维护者裁决：是保留经典译名「暴击摆脱」并仅靠 tooltip 说明「降低额外暴击伤害」，还是在后续版本统一更名为「暴击伤害减免」/「暴击削减」并先更新 `terminology/`。
2. **「通用 / 技能」既有中英文标点空格风格**：
   - 当前仓库有约 170 处因 `tools/i18nlib/lint.py` 的 `talent-placeholder-spacing` 规则要求（`_SPACING_SEPARATORS` 未包含中文全角标点 `，。；：（）`），而在 `%d` / `%d%%` 与中文标点之间保留了单个 ASCII 空格（如 `提高 %d%% ，持续`、`（强度 %d ）`）。本轮未强改工具规则，仅保留合规空格；如希望进一步美化玩家端排版，建议后续评估调整 `placeholder_spacing_offsets` 的分隔符集合。
3. **既有待决项沿用（见 [`handoff.md`](../../handoff.md)）**：`失防诅咒`（`Curse of Defenselessness`）、`乌瑞斯拉克沉睡处`（`Ureslak's Host`）维持现状，待维护者拍板。
4. **遗留可选小项**：`tome-orcs.lua:6520`、`tome-orcs.lua:4362`、`mod-tome.lua:29338`（`Nightfall` `（灾祸自身的伤害除外）`）均属简短且影响决策的正确提示，本轮未删；`mod-tome.lua:28234`（`Chain Lightning` 选点与距离说明）准确但略偏细，暂不回退。

---

## 六、验证结果

- `bash tools/quick-gate.sh`：**PASS（11/11，5.05 s）**
  - `01-doctor`: PASS
  - `02-strict-lint`: PASS（0 errors, 0 warnings）
  - `04-semantic-claims-strict-registry`: PASS
  - `06-runtime-collision-scan`: PASS（0 runtime collisions）
  - `07-runtime-key-classification`: PASS
  - `08-terminology-static-audit`: PASS
  - `09-terminology-dynamic-audit`: PASS（0 rejected）
  - `10-domain-annotation`: PASS
  - `11-worktree-whitespace`: PASS
  - `11-staged-whitespace`: PASS
  - `12-core-addon-build`: PASS
- `git diff --check`：**PASS**（0 空白错误）
- `LocaleLoader` 全量不变量核对：94/94 改动条目 `source_tag`、`args_order` 完全一致；目标五文件中「按比例加成」清零。

---

## 七、GPT-6.3 Astra 抽检与闭环记录

- **抽检对象**：commit `0aec59373`（94 条改动）。
- **结论**：8 条机制抽检项中 **7 条直接通过**，仅 `mod-tome.lua:24127`（`Stalk` / 跟踪）在压缩文案时遗漏「每回合」结算限定；其余 **86 条全部通过**，94/94 零冲突。
- **源码核验与最小修正**：对照固定源码 `t-engine4 @ 624a67329` 的 `class/interface/Combat.lua:729-735` 与 `class/Actor.lua:465-480`，`Stalk` 每次行动结算（每回合）最多增减 1 层，并非每次攻击独立增减。已将 `mod-tome.lua:24127` 调整为：`追踪的命中和近战伤害增益仅对该猎物生效。每回合若命中猎物，增益提升 1 层，否则降低 1 层。`（保持 5 行简洁排版）。
- **记录修正**：已将第四节中 `mod-tome.lua:23913` 的技能名笔误 `Sanguine Sleep` 更正为 `Rosebloom`（血绽）。
- **不改项备忘**：`tome-orcs.lua:6283` 上游动态数值显示 bug 按防过矫铁律不在玩家译文中追加免责声明，保持现状。
