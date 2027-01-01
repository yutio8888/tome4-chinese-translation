# 物品描述（`objects` / `tinkers`）质量审核与修订记录（2027-01-01）

以 `master @ 20507843d` 为基线，对全库 11 组件共 5,315 条物品区条目（含 1,595 条非纯名称描述）执行预扫描，确认多行 `\t\t` 缩进缺失 0 处；从中抽提 268 条高价值候选进入 4 路 Carbon 并行只读审核。

审核共产出 159 条 `POLISH` 与 9 处跨组件共享运行键同步行，合计精准落地 **168** 处修订；其余 109 条原审 `KEEP` 中除 8 条因跨组件共享键随 `IT2-18` 同步外均保持原样。全部现译与修订文本均通过 S2.4 `reject` 红线（0 命中）及跨组件/同组件共享运行键核查（0 冲突）。

- **基线提交**：`master @ 20507843d`
- **源码核验锚点**：
  - 核心组件（`mod-tome.lua` 120 处）及引擎渲染逻辑（`class/Object.lua`、`class/interface/Archery.lua`、`class/interface/Combat.lua`、`engine/utils.lua`）：固定提交 **`t-engine4 @ 624a67329`**（`624a67329fe2ad440c5b344785a9c73fcf22ae63`）
  - 三大官方 DLC（`tome-ashes-urhrok.lua` 9 处、`tome-cults.lua` 5 处、`tome-orcs.lua` 34 处）：核验 `/workspace/tome4-dlcs` 中的 GPL v3 公开源码（**DLC 源码提交未固定**）

## 四路统计

| 分路 | 范围 | 候选 | 机制准确 | 流畅度 | 排版格式 | 共享键同步 | 落地 | KEEP | S2.4 命中 | 键冲突 |
| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| IT1 | 核心 `boss`/`brotherhood` 神器与 `egos`（`ammo`–`totems-powers`） | 67 | 3 | 1 | 40 | 0 | 44 | 23 | 0 | 0 |
| IT2 | 核心 `egos`（`totems`–`weapon`）与 `quest`/`far-east`/`maj-eyal`/`world` 神器（前段） | 67 | 3 | 0 | 37 | 0 | 40 | 27 | 0 | 0 |
| IT3 | 核心 `world` 神器（后段）与区域物品（`zones/*/objects`） | 67 | 2 | 1 | 30 | 3 | 36 | 34 | 0 | 0 |
| IT4 | 官方 DLC（Ashes / Cults / Orcs 物品、配件与配方） | 67 | 4 | 0 | 38 | 5 | 47 | 25 | 0 | 0 |
| 批外同步 | `tome-orcs.lua:3818`（共享 `IT2-18` 运行键） | — | 0 | 0 | 0 | 1 | 1 | — | 0 | 0 |
| **合计** | **核心 + 3 官方 DLC** | **268** | **12** | **2** | **145** | **9** | **168** | **109** | **0** | **0** |

> 口径说明：159 条 `POLISH` 由 12 条 `accuracy`（其中 `IT4-33` 兼含实机 `%%` 修复）、2 条 `fluency` 与 145 条 `formatting`（其中 `IT2-56` 为实机 `%%` 修复，其余 144 条为常规排版格式）构成；原审 `KEEP` 共 109 条，其中 `IT3`（3 条）与 `IT4`（5 条）合计 8 条另加批外 `tome-orcs.lua:3818`（1 条）共 9 处随 `IT2-18` 同步落地，保证跨组件共享运行键零冲突。

## 168 处变更分类与统筹说明

核心源码路径相对于 `game/modules/tome/data/`（`Object.lua` 位于 `game/modules/tome/class/`，`Archery.lua`、`Combat.lua`、`ActorInscriptions.lua` 位于 `game/modules/tome/class/interface/`）；DLC 源码路径相对于各组件目录（提交未固定）。

### 机制准确（12 条 `POLISH`）

| ID | `file:line` | 修订要点 | 源码锚点 |
| --- | --- | --- | --- |
| IT1-10 | `mod-tome.lua:9334` | 废除之杖单体飞弹 `range %d` 由「范围」纠偏为「射程」，消除 AoE 误导并补齐数字空格。 | `general/objects/boss-artifacts-maj-eyal.lua:1350–1382` |
| IT1-28 | `mod-tome.lua:9600` | 电弧词缀去技能撞名「触发连锁闪电」，纠偏为「使闪电从当前目标劈向另一目标」并补译「闪电伤害」（同统筹 1 同步至 `10873`）。 | `general/objects/egos/ammo.lua:166–205`、`weapon.lua:255–285` |
| IT1-54 | `mod-tome.lua:10665` | 盾牌词缀火、光双系独立投射结算，补「各」与量词「点」消除合算歧义。 | `general/objects/egos/shield.lua:525–550` |
| IT2-26 | `mod-tome.lua:12381` | 纠偏 `lose 100% fatigue` 为「疲劳值降低 100%」（直接减算而非乘算减免），明确跨 30% 阈值触发。 | `general/objects/world-artifacts-maj-eyal.lua:454, 476–484`、`timed_effects/physical.lua:4238–4252` |
| IT2-36 | `mod-tome.lua:12499` | 纠偏潮汐所降属性为「震慑免疫」（`EFF_WET` 减半 `stun_immune`），并理顺「缓慢扩张至半径 %d」。 | `general/objects/world-artifacts.lua:178–206`、`timed_effects/magical.lua:3448–3469` |
| IT2-52 | `mod-tome.lua:12809` | 对齐 `EFF_SHADOW_CUT` 的 `callbackOnMeleeHit` 回调，明确「近战击中」触发回血。 | `general/objects/world-artifacts.lua:2974–2980`、`timed_effects/magical.lua:4600–4618`、`Combat.lua:643` |
| IT3-21 | `mod-tome.lua:13191` | 删去阿库尔攻城矢衍增主语「你造成的所有伤害」，避免误导为全局法术/近战伤害溅射。 | `general/objects/world-artifacts.lua:6749, 6756`、`Archery.lua:615–619` |
| IT3-33 | `mod-tome.lua:13281` | 泰拉斯奎巨铠减伤差值基准由「当前移动速度」纠偏为「有效移动速度」（`global_speed * movement_speed`）。 | `general/objects/world-artifacts.lua:7524–7555` |
| IT4-05 | `tome-ashes-urhrok.lua:222` | 黑曜石长矛 `resists_pen = {all = power}` 补回「全体抗性穿透」，与同武器单系暗影穿透区分。 | `ashes-urhrok/data/general/objects/world-artifacts.lua:679–682` |
| IT4-33 | `tome-orcs.lua:1296` | 魔力线圈 `mana_regen` 由「魔力回复」纠偏为「法力回复」，并同步修复 `_t` 实机 `25%%` → `25%` 渲染错误。 | `orcs/data/general/objects/tinkers/electricity.lua:85–94`、`Object.lua:2039–2045` |
| IT4-37 | `tome-orcs.lua:1411` | 水晶刀刃 `combat_critical_power` 旧译「暴击系数」统一为装备面板属性名「暴击伤害加成」。 | `orcs/data/general/objects/tinkers/smith.lua:112–118` |
| IT4-61 | `tome-orcs.lua:6758` | 水晶刀刃配方说明与 `IT4-37` 同步，将「暴击系数」统一为「暴击伤害加成」。 | `orcs/data/tinkers/smith.lua:153–156` |

### 实机 `%%` 渲染修复（2 条，含上述 `IT4-33` 与 `IT2-56`）

| ID | `file:line` | 修订要点 | 源码锚点 |
| --- | --- | --- | --- |
| IT2-56 | `mod-tome.lua:12833` | 聚灵鞭 `use_power.name` 为 `_t` 纯文本且无 `talent_cooldown`，仅作为 `%s` 实参传入 `Object:getUseDesc` 而不经自身 `:format()`，将实机显示双百分号的 `100%%` 修正为 `100%`（原归类 `formatting`）。 | `general/objects/world-artifacts.lua:3136, 3166–3186`、`Object.lua:2206–2215` |
| IT4-33 | `tome-orcs.lua:1296` | 魔力线圈 `special_desc` 为 `_t` 纯文本，经 `d:toTString()` 直接渲染而不经 `:format()`，将实机显示双百分号的 `25%%` 修正为 `25%`（原归类 `accuracy`）。 | `orcs/data/general/objects/tinkers/electricity.lua:85–94`、`Object.lua:2039–2045` |

> 注：其余经 `Object.lua:2212`（含 `talent_cooldown` 护符/医疗注射器）或 `:tformat()` 二次格式化的 `2000%%`（`mod-tome.lua:10730`）、`10%%%%`（`mod-tome.lua:10377`）、`50%%%%`（`mod-tome.lua:10790`）、`%d%%%%`（`mod-tome.lua:10793`）等转义均已逐条核验并原样保留。

### 流畅度与术语统一（2 条 `POLISH`）

| ID | `file:line` | 修订要点 | 源码锚点 |
| --- | --- | --- | --- |
| IT1-43 | `mod-tome.lua:9949` | 状态子类型 `wound` 由口语「伤口」对齐规范术语「创伤」（`terminology/combat.tsv`）并补齐 `%d` 空格。 | `general/objects/egos/charms.lua:345–349, 362–366` |
| IT3-22 | `mod-tome.lua:13205` | 资源 `Paradox` 孤例「紊乱」补全为规范术语「紊乱值」（`terminology/resources.tsv`），原样保留 `args_order` `{2,1,3,4}`。 | `general/objects/world-artifacts.lua:6856–6905` |

### 跨分路共享运行键与报告统筹对齐（6 项）

| 统筹项 | 覆盖位置 | 统一落地译文 | 说明 |
| --- | --- | --- | --- |
| 统筹 1（`arcing`） | `mod-tome.lua:9600, 10873`（2 处） | `#LIGHT_GREEN#25%%#LAST# 几率使闪电从当前目标劈向另一目标，造成 #VIOLET#%d#LAST# 点闪电伤害` | 统一采纳 `IT1-28` 机制纠偏版，消除与技能「连锁闪电」撞名并保持同键一致。 |
| 统筹 2（`elemental`） | `mod-tome.lua:9619, 10892`（2 处） | `引发元素爆炸，造成 #VIOLET#%d#LAST# 点%s伤害（每回合最多一次）` | 统一采纳 `IT1-29` 补量词「点」版，对齐 `ammo.lua` 与 `weapon.lua` 共享键。 |
| 统筹 3（`inquisitor's`） | `mod-tome.lua:9649, 10350, 10919`（3 处） | `造成 #YELLOW#%d#LAST# 点法力燃烧伤害，并将 1 个随机法术技能置入冷却 #YELLOW#%d#LAST# 回合（受混乱免疫影响）` | 统一采纳 `IT1-32` 补量词「点」版，三处词缀共享键一致。 |
| 统筹 4（`of amnesia`） | `mod-tome.lua:9663, 10935`（2 处） | `#LIGHT_GREEN#50%%#LAST# 几率将 1 个技能打入 #YELLOW#%d#LAST# 回合冷却（受混乱免疫影响）` | 统一采纳 `IT1-36` `1 个技能` 版，对齐 `ammo.lua` 与 `weapon.lua` 共享键。 |
| 统筹 5（`drop %s`） | `mod-tome.lua:11613, 38858, 39294, 39905` 与 `tome-orcs.lua:1150, 3818, 6923, 7050, 7542, 7769`（10 处） | `你无法丢弃%s` | 随 `IT2-18` 去除纯中文剧情物品名 `%s` 前多余空格，跨组件 10 处共享运行键全同步（含 9 处额外同步行）。 |
| 统筹 6（`IT3-51`） | `mod-tome.lua:38683`（1 处） | `吸收 %d 格范围内某个目标生物的精华（无视抗性和大部分防御），直接吸取其 30%% 生命值，并使自身伤害提高 30%%，持续 %d 回合` | 按 `IT3-51` 源码核验依据同步删去「大部分防御技能」中衍增的「技能」并补齐数值空格。 |

### 排版格式（144 条常规 `formatting`，不含已单列的 `IT2-56`）

| 组件 | 常规 `formatting` 条数 | 修订要点与代表条目 |
| --- | ---: | --- |
| `mod-tome.lua` | 106 | 中数/百分比/占位符/`#COLOR#` 外侧半角空格与伤害量词「点」（覆盖 `boss`/`brotherhood` 神器、`egos/*`、`quest`/`far-east`/`maj-eyal`/`world` 神器及 `zones/*/objects`）；动态拼接与纯中文 `%s` 规范（`IT1-14` `9370` `%s` 移至句号前、`IT1-58` `10739`、`IT2-18` `11613`、`IT2-46` `12721`）；句号外孤立括注归位与标点统一（`IT1-31` `9639`、`IT2-03` `10827`、`IT2-33` `12464`、`IT2-37` `12526`、`IT3-19` `13165`）；单字符省略号 `…` → `……`（`IT2-25` `12362`、`IT2-53` `12826`、`IT3-10` `13041`）；同组件共享运行键配对同步（`IT1-26/33/34/37` 与 `IT2-06/12/13/16`、`IT3-43` `37851` 与 `IT3-46` `38195`）；顺带微调少量术语/语序瑕疵（如 `IT1-14`「侦测陷阱」、`IT1-42`「闪避」、`IT1-66`「护甲值」、`IT2-22`「射程」、`IT2-23`「疾病或毒素」、`IT3-01`「蓄能」、`IT3-08`「生命值」、`IT3-12`「获得」、`IT3-15`「当前冷却时间」、`IT3-26`「当前活力值」、`IT3-44`「纹身和符文」、`IT3-65`「可用技能树解锁点」）。 |
| `tome-ashes-urhrok.lua` | 8 | 中数/百分比/占位符半角空格（`IT4-01/02/06/07/09`，`171, 199, 226, 230, 242`）；黑曜石套装铭文补齐外层中文双引号与句末句号（`IT4-03/04/08`，`217, 221, 241`）。 |
| `tome-cults.lua` | 5 | 中数/百分比/占位符半角空格，保留多行 `#PURPLE#...#LAST#` 与 `#GOLD#` 标记（`IT4-12/15/18/19/20`，`655, 761, 834, 4226, 4228`）。 |
| `tome-orcs.lua` | 25 | 蒸汽链锯、化学/电力/爆破/锻造/医疗配件与神器说明补齐数字/百分比/`%d`/`%s`（含双重 `tformat` 药剂 `1440, 1442, 1444`）半角空格与量词「点」、`IT4-28` 补句末句号、`IT4-58` 补全「点紊乱值」；顶层单引号改中文双引号（`IT4-51`，`1531`）；单字符省略号 `…` → `……`（`IT4-62`，`6822`）；严格保留 `IT4-60`（`1753`）末尾换行 `\n` 与 `IT4-44`（`1452`）源码纠偏数值。 |
| **合计** | **144** | 加上单列实机 `%%` 修复的 `IT2-56`（`mod-tome.lua:12833`），共 145 条 `formatting`。全量保留 10 处多行长字符串 `[[...]]` 原始换行结构及全部 3 处 `args_order`（`mod-tome.lua:12312` `{2,1,3}`、`13180` `{1,3,2}`、`13205` `{2,1,3,4}`）。 |

## 门禁校验与核验结果

- **改动边界**：仅修改 4 个 locale 文件合计 168 处译文条目（`mod-tome.lua` 120 处、`tome-ashes-urhrok.lua` 9 处、`tome-cults.lua` 5 处、`tome-orcs.lua` 34 处）及新增本证据报告；未修改任何批外附注行，未触碰 `terminology/*.tsv` 或工具脚本。
- **结构与标记**：全部 168 处译文的英文 `source`、第 3 参数 `source_tag`、第 4 参数 `args_order`、全部 `%s`/`%d`/`%0.2f` 占位符及经二次 `tformat` 的 `%%`/`%%%%` 转义、`#COLOR#` 标记及多行换行结构均原样保留；仅修复已源码实证的 2 处 `_t` 未格式化 `%%` 渲染错误（`mod-tome.lua:12833`、`tome-orcs.lua:1296`）。
- **全量门禁**：
  - `bash tools/quick-gate.sh`：全部 PASS（`01-doctor`、`02-strict-lint` 0 errors / 0 warnings、`04-semantic-claims-strict-registry`、`06-runtime-collision-scan` 0 冲突、`07-runtime-key-classification`、`08-terminology-static-audit`、`09-terminology-dynamic-audit` 0 红线、`10-domain-annotation`、`11-worktree-whitespace`、`11-staged-whitespace`、`12-core-addon-build`）。
  - `bash tools/ci-gates.sh`：全部 15 项本地 CI 门禁 PASS（0 errors / 0 warnings，0 runtime-collision）。
