# Helium 快速审核修订证据（2026-12-19）

基线：`develop` @ `8a9fe6cd48`。本轮按批准方案 1 仅修改工作树，暂不提交，待独立复审后定稿。

## 改动统计

| 文件 | 改动条目数 / 总有效条目数 | 说明 |
| --- | --- | --- |
| `tome-possessors.lua` | 102 / 258 | 整本通读精修（P1 `:331` 误译修复、P2/P3 流畅度与语序润色、全角标点与多余空格清理、内部用语统一、`Not yet.` 对应“四个字”修正）+ 独立复审 10 项 Must-Fix 与 2 组 Optional 机制修正。保留 `:125`、`:413` 等已按源码定稿的结论（`ignore_direct_crits` 降低暴击额外伤害、仅移除物理负面），不改术语库与跨文件复用键。 |
| `mod-tome.lua` | 9 / 21,697 | P1 `:35442`（`EFF_PRECOGNITION`）、P1 `:31124`（`Assault` 强袭，源文件 `weaponshield.lua`）；P2 `:13198`、`:8437`；P3 `:22824`、`:24993`、`:23476`、`:22515`、`:21131`。 |
| `tome-cults.lua` | 1 / 2,043 | 与 `mod-tome.lua:22824`（`Epidemic`）同步，消除 `06-runtime-collision-scan` 跨组件运行键冲突。 |
| `tome-ashes-urhrok.lua` | 1 / 849 | P1 `:1132`（`Hardened Core`）。 |
| `tome-orcs.lua` | 3 / 3,904 | P1 `:5344`（`Automated Repair System`）、P2 `:1685`、`:1753`。 |
| **合计** | **116** | 全部 `source`、`source_tag`、格式化参数顺序与富文本标记均保持一致；`tome-possessors.lua:349`（`Channel Pain`）亦已保持 `10%%` 在末尾与原文占位符顺序一致。 |

> 未改动条目备注：`mod-tome.lua:11811`（`generic ignore crit` → `通用暴击摆脱`）为随机神器词缀内部实体名，未在 `terminology/` 中建条，本轮暂不动，留待需要时统一策略处理。`tome-orcs.lua:6283`（`EFF_AUTOMATED_REPAIR_SYSTEM` 的 `long_desc`）不在本轮必改清单内，仅作后续可选对齐项记录。

## 关键机制与源码核验

### 1. `EFF_AUTOMATED_REPAIR_SYSTEM`（`tome-orcs.lua:5344`）

- **来源标注**：Embers of Rage DLC 公开源码（**来源未固定**；无 manifest 固定源码 commit）。
- **核验路径与关键代码**：
  - `tome-orcs/data/talents/steam/mecharachnid.lua:876-889`：
    - `callbackOnHit` 条件为 `cb.value >= (self.life - self.die_at) and not self:isTalentCoolingDown(t)`，触发时施加 `EFF_AUTOMATED_REPAIR_SYSTEM`（传入 `life=t.getLife`, `heal=t.getHeal`, `resist=t.getResist`）。
  - `tome-orcs/data/timed_effects/other.lua:538-563`：
    - `activate` 执行 `self:addTemporaryValue("die_at", -eff.life)`、`self:addTemporaryValue("life_regen", eff.heal)`、`self:addTemporaryValue("resists", {all=eff.resist})` 与 `self.never_act = true`。
    - `on_timeout` 在 `self.life == self.max_life` 时移除该效果。
- **结论**：**confirmed**。
  - 原译文“当生命值降至 0 以下时……但生命值下限为 -%d”与实现存在两处轻微偏差：（a）实际触发条件是受到致命伤害（`cb.value >= self.life - self.die_at`），而非固定 0 血；（b）`die_at` 采用叠加修正 `-eff.life`，而非绝对赋值 `-%d`。
  - 修订为：`当受到致命伤害时，自动进入修复模式。此模式下无法行动，死亡阈值降低 %d 点，每回合恢复 %0.1f 点生命值，且所有抗性提高 %d%%。 该效果持续至生命值回满或自身被摧毁为止。\n\t\t该效果有冷却时间。`（按独立复审意见将“死亡阈值追加 -%d 点”改为“死亡阈值降低 %d 点”，保持 `%d`、`%0.1f`、`%d%%` 占位符及数量顺序一致，并统一用词“修复模式”）。
- **可选后续项**：`tome-orcs.lua:6283`（`EFF_AUTOMATED_REPAIR_SYSTEM` 的 `long_desc`）目前仍写“且生命值降至 -%d 以下前不会死亡”，可按需在后续批次中同步对齐。

### 2. `Hardened Core`（`tome-ashes-urhrok.lua:1132`）

- **来源标注**：Ashes of Urh'Rok DLC 公开源码（**来源未固定**；无 manifest 固定源码 commit）。
- **核验路径与关键代码**：
  - `tome-ashes-urhrok/data/talents/corruptions/doom-shield.lua:99-117`：
    - `armor = function(self, t, v) return 10 + v * self:combatTalentScale(t, 1, 1.3) end`
    - `info` 传参为 `(self:combatTalentScale(t, 1, 1.3)-1) * 100` 与法术强度加成。
- **结论**：**confirmed**。原译文“总护甲值提高 10 + %d%%”易误读为提高 `(10+X)%`；改为“总护甲值提高 %d%% 并额外 +10，法术强度提高 %d 点。”

### 3. `EFF_PRECOGNITION`（`mod-tome.lua:35442`）

- 沿用仓库已核验的 `ignore_direct_crits` 口径（见 `evidence/quality/qscan-20261111/Q4x-findings.json` 与 `evidence/quality/skill-names-20261204.md`；`mod-tome.lua:21888` 与 `:1904` 均已按降低暴击额外伤害表述）。
- `mod-tome.lua` 中未发现 `"Peer into the future, detecting enemies..."` 的其他重复键。
- 修订为：`预知未来，感知敌人，闪避提高 %d 点，并使受到的直接暴击额外伤害降低 %d%%。`

### 4. `Assault`（强袭，`mod-tome.lua:31124`，源文件 `weaponshield.lua`）

- 补全漏译的 `automatic`（必定暴击）并消除“如果……那么你将会……”译腔。
- 修订为：`用盾牌击打目标，造成 %d%% 伤害；若命中，随后会以武器发动 2 次必定暴击的追击，每次造成 %d%% 基础伤害。`

### 5. 核心与 Orcs 其余 P2/P3

- `mod-tome.lua:13198`（唯我临界点说明）
- `mod-tome.lua:8437`（`uruivellas` 恶魔外观描写）
- `mod-tome.lua:22824`（`Epidemic`，保留全部伤害与传播几率信息，移除欧化被动与“球形范围内”冗余）
- `mod-tome.lua:24993`（`ooze` 技能树描述）
- `mod-tome.lua:23476`（`Shadow Cunning`）
- `mod-tome.lua:22515`（`Temporal Vigour`，消除“现在在”）
- `mod-tome.lua:21131`（`Doom Spiral`）
- `tome-orcs.lua:1685`（`interlocked steamsaws` 物品描述，消除全库唯一“以一种……的方式”）
- `tome-orcs.lua:1753`（科技法师盖伦法袍特效说明，消除“的时候”连用）

### 6. 独立复审（GPT-6.3 Astra，agent `adb9d510-2f0e-4bc2-9750-18d1cee3e48f`）机制修正

核验基准：manifest 固定核心 commit `624a67329fe2ad440c5b344785a9c73fcf22ae63`；Possessors 分发包（**来源未固定**，与 `evidence/quality/skill-names-20261204.md` 记录的 SHA-256 一致）。初审结论为 `REQUEST_CHANGES`，本轮已一次性应用全部 10 项 Must-Fix 与 6 项 Optional：

| 编号 | 位置 | 源码依据 | 修正要点 |
| --- | --- | --- | --- |
| MF-1 | `tome-possessors.lua:36` | Possessors `battle-psionics.lua:113-118` | 明确命中并造成伤害时触发叠加，且每回合最多触发一次。 |
| MF-2 | `tome-possessors.lua:83-84` | Possessors `body-snatcher.lua:93,219-227` | 明确 `%d` 为含原躯体在内的总可用数量，高阶按三分之一向上取整。 |
| MF-3 | `tome-possessors.lua:94,458` | Possessors `body-snatcher.lua:96-104,248,253` | 明确吞噬衰减为 `34%%`（系数 `0.66`），且每次吞噬仅消耗该组中的一具躯体。 |
| MF-4 | `tome-possessors.lua:176,384` | Possessors `timed_effects.lua:326-338` + 核心 `damage_types.lua:176-178` | 两处余震造成的伤害降低由 `60%%` 按实际震慑实现改为 `50%%`。 |
| MF-5 | `tome-possessors.lua:211-214` | Possessors `possession.lua:210-231` | 第一组 `%s%s` 固定为 `rank=2` 普通阶级，将“目前仅能窃取”改为“初始仅能窃取”。 |
| MF-6 | `tome-possessors.lua:263-264` | Possessors `psionic-menace.lua:169-175` + 核心 `damage_types.lua:941-960` | 明确所有受影响敌人均受到 `%0.2f` 点精神伤害（未通过豁免者额外眩晕）。 |
| MF-7 | `tome-possessors.lua:276-277` | Possessors `psionic-menace.lua:217-222` + 核心 `Actor.lua:1896-1905` | 伤害上限触发阈值由 Boss 修正为精英或更高阶级；吸收条件改为“符合你的夺躯条件”。 |
| MF-8 | `tome-possessors.lua:344,352-353` | Possessors `ravenous-mind.lua:27-38,59-85` + 核心 `damage_types.lua:535-542` | 补全虐待狂“不高于 80%%”与“最多 5 层”；反噬基数改为减伤后剩余伤害；触发阈值改为“达到最大生命值的 10%%”。 |
| MF-9 | `tome-possessors.lua:358` | Possessors `timed_effects.lua:594-604` | `generic_damage_penalty` 对所有目标生效，将“对你造成的伤害降低”改为“造成的所有伤害降低”。 |
| MF-10 | `tome-possessors.lua:362,436` | Possessors `ravenous-mind.lua:140-154` + `timed_effects.lua:626-640` | `while nb > 1` 实际封锁 `nb - 1` 项主动技能，改为“至多（ %d - 1 ）项主动技能”。 |
| OPT-1 | `tome-possessors.lua:140` | Possessors `timed_effects.lua:53-55` | 单向同步：改为“你的剩余生命值百分比会随目标同步变化”。 |
| OPT-2 | `tome-possessors.lua:174,372,452` | 与吞噬治疗机制对齐 | 统一改为“无法接受常规治疗”。 |
| OPT-3 | `tome-orcs.lua:5345` | 同上 `EFF_AUTOMATED_REPAIR_SYSTEM` | “死亡阈值追加 -%d 点”改为“死亡阈值降低 %d 点”。 |
| OPT-4~6 | 本文档 | 统计、技能名与路径脱敏 | 修正各文件有效条目总数；`Weapon Shield` 更正为 `Assault`；移除本机绝对路径并补录本节复审结论。 |

## 验证结果

### 首轮 `bash tools/ci-gates.sh`（exit 1）

- **译文相关失败（已当轮全部修复）**：
  - `02-strict-lint`：6 处 `talent-placeholder-spacing`（`mod-tome.lua:22824`、`:23476`，`tome-orcs.lua:5344`，`tome-possessors.lua:125`、`:152`、`:317`），均已按提示补入单个 ASCII 空格。
  - `06-runtime-collision-scan`：1 处跨组件运行键冲突（`Epidemic`：`mod-tome.lua:22824` vs `tome-cults.lua:3314`），已同步 `tome-cults.lua:3314` 消除。
- **环境相关失败（与本轮译文改动无关，未触碰对应测试与配置）**：
  - `04-quality-facts-unit-tests`：7 个 ERROR，全部源于 `facts_study.py` 当前环境中的 pi 可执行文件缺少可定位的 `package.json`。
  - `05-contract-suite-unit-tests`：3 个 ERROR（均在 `test_review_prompts.py`），全部源于当前 cwd 匹配到 2 个 Paseo workspace（未设置 `TOME_PASEO_WORKSPACE`）。
- 其余 13 项（`01-doctor`、`03-test-group-registration`、`03-toolchain-unit-tests`、`04-semantic-claim-unit-tests`、`04-semantic-claims-strict-registry`、`05-production-shadow-surface-ledger-tests`、`07-runtime-key-classification`、`08-terminology-static-audit`、`09-terminology-dynamic-audit`、`10-domain-annotation`、`11-worktree-whitespace`、`11-staged-whitespace`、`12-core-addon-build`）首轮全部 **PASS**。

### 修复后重跑结果（全部 exit 0）

- `python3 -B tools/i18n lint --strict`：**PASS** — `Checked 30317 translations: 0 errors, 0 warnings`
- `python3 -B tools/scan_runtime_collisions.py`：**PASS** — `runtime collisions: 0`
- `python3 -B tools/classify_runtime_keys.py`：**PASS** — `duplicate keys: 1711`（桶 B=0，桶 C=0）
- `python3 -B tools/audit_static.py`：**PASS** — `931 rows`（`S1.2_typos=0`、`S1.3_punctuation=0`、`S1.5_fields` 全 0）
- `python3 -B tools/audit_dynamic.py`：**PASS** — `30317 entries`（`unused=81 | mismatch=2 | candidates=5 | multi=31 | rejected=0`，与既有基线一致）
- `python3 -B tools/annotate_domains.py`：**PASS** — 全部 11 领域无未映射条目
- `git diff --check`：**PASS**（0 空白错误）
- `python3 -B tools/i18n build --profile full --component tome`：**PASS** — `21697 entries`, `df7de4dfb5e7d7ba`
- `python3 -B tools/i18n publish --json`（dry-run）：**PASS** — `ok=true`, `applied=false`, `new_entries=14609`, `delta_runtime_keys=8920`, `new_sha256=322800e0b5f1c783bfdda10339a563d50c0c12aaea6c516f5a9fac5f8677ab23`, `verification: expected_runtime_keys=19144, mismatched=0, missing=0, redundant=0, unexpected=0`

当前工作树保持未提交状态，待独立复审后定稿提交。
