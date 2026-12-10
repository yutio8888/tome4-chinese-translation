# ToME4 全量专名「游戏内可理解性」专项审核报告（2026-12-09）

> **性质**：只读专项翻译审核报告（未修改任何 `.lua` 译文、`terminology/*.tsv` 或既有历史 `evidence/` 文件，未提交/推送）。
> **基线**：`develop` 分支（v0.3.20 基线，`i18n/versions/tome-1.7.6.json`）。
> **源码核验锚点**：
> - 核心组件（`tome`、`engine`、`boot`）：固定 `/workspace/t-engine4` commit `624a67329fe2ad440c5b344785a9c73fcf22ae63`（通过 `git show` 只读核验，并自动比对固定 commit 内旧官方 `zh_hans.lua`）。
> - 三大官方 DLC（`ashes-urhrok`、`orcs`、`cults`）：只读核验本地公开 `/workspace/tome4-dlcs` 源码；按 `AGENTS.md` 与版本清单规则，**DLC 源码仓库、commit 与版本均未固定**，文中涉及处均标注「DLC 源码（来源未固定）」。
> - **二次核校（2026-12-09 补充）**：已通过 LuaJIT 补查本地三大官方 DLC 源码树自带的官方简中文件（`ashes-urhrok`、`orcs`、`cults` 之 `data/locales/zh_hans.lua`，来源未固定），全面校正原稿中误标为「旧官译：无」的 DLC 条目，并在第七节新增**偏离官方 DLC 原译退化对照表**与**社区改动影响五档分级**。
> - **维护者裁决（2026-12-09）**：**不处理状态增益/减益极性及战斗内飘字（`+xxx`/`-xxx`）问题**（战斗飘字仅起短暂提醒作用且不起眼，不为此调整译名）。据此已将对应状态/飘字条目从第七节待改档位中全部剔除并归档为「裁决免改」。
> - `possessors`：本地无公开源码映射，按规范译文 `tome-possessors.lua` 内英文原句与上下文核验（标注「本地无公开源码，按规范译文语境核验」）。
> **中间导出与核验脚本**：保存在 `.artifacts/i18n/proper-noun-audit-20261209/`（已被 `.gitignore` 忽略）。

---

## 一、总览与覆盖统计

### 1.1 全量导出与通扫覆盖

本次通过 LuaJIT 语义桥（`tools/lua/load_locale.lua`）无损解析 8 个规范译文 `.lua` 文件（共 **30,164 条**译文）与全部 11 个领域术语表（**931 行**），导出 **12,607 条**专名与高频界面标签、**116 组**同 `source_tag` 中文撞名及 **266 组**跨 `source_tag`/大小写译名差异，并划分为 9 个只读切片 **100% 逐行通扫**（无抽查、无跳行），再由主代理逐条核验源码与运行时键约束。

| 导出文件 / 领域 | 覆盖内容 | 导出条目数 | 通扫覆盖率 |
| --- | --- | ---: | ---: |
| `01_terminology_all.tsv` | `terminology/*.tsv` 全部 11 个领域 | 931 | 100% |
| `02_talents_and_trees.tsv` | `talent name`(1,899) / `talent type`(368) / `talent category`(53) / 工匠配方 `_t`(126) | 2,446 | 100% |
| `03_effects_damage_stats.tsv` | `timed_effect _t`(1,700) / `effect subtype`(357) / `combat_stat _t`(270) / `damage type`(205) / `stat *`(26) / `floorEffect desc`(11) | 2,569 | 100% |
| `04_items_artifacts_egos.tsv` | 物品/神器/词缀/宝石/材料（`entity name/keyword/short_name/subtype/type/on slot`、`gem *`、`ingredient *`） | 2,985 | 100% |
| `05_creatures_npcs_bosses.tsv` | 怪物/Boss/NPC（`entity name`(888) / `subtype`(278) / `type`(222)） | 1,388 | 100% |
| `06_places_zones_factions_grids.tsv` | 地名/副本/地形/机关/商店/阵营（`entity name`(906) / `zone/store _t`(277) / `faction name`(16) 等） | 1,591 | 100% |
| `07_classes_races_achievements_lore_quests.tsv` | 职业/种族(`birth descriptor name` 96) / 成就(200) / 手札分类(79) / 任务与手札短标题(526) / 引擎与启动器高频标签(693) / 日历(31) | 1,628 | 100% |
| **合计（规范译文导出 + 术语库）** | **8 个 `.lua`（30,164 条）+ 11 个 `.tsv` + 116 组撞名 + 266 组跨标签差异** | **13,538** | **100%** |

按组件导出分布：`mod-tome.lua` 8,871 / 21,697、`tome-orcs.lua` 1,674 / 3,904、`tome-cults.lua` 801 / 2,043、`engine.lua` 603 / 1,061、`tome-ashes-urhrok.lua` 354 / 849、`mod-boot.lua` 200 / 283、`tome-possessors.lua` 74 / 258、`tome-items-vault.lua` 30 / 69。

### 1.2 检出问题分级与领域分布

严格执行「宁缺毋滥」及社区红线隔离原则（尊重 `handoff.md`、`terminology/*.tsv` 的 18 条 `reject` 红线、以及 2026-12-04 刚完成的 `0578–0583` 定稿结论），经源码逐条实证与去重收敛后，主清单共确立 **148 组**高信噪比可理解性问题（另单列 **2 组**已裁决专名复议备注）：

| 领域 | P0（严重难懂/机制误导/致命撞名） | P1（明显硬译/难联想用途/体系割裂） | P2（轻度可优化/拼接瑕疵/局部不统一） | 领域小计 |
| --- | ---: | ---: | ---: | ---: |
| 技能与技能树 | 8 | 21 | 12 | **41** |
| 状态与伤害 | 9 | 13 | 8 | **30** |
| 物品与词缀 | 11 | 12 | 12 | **35** |
| 怪物与 Boss | 2 | 9 | 9 | **20** |
| 地点与势力 | 3 | 5 | 5 | **13** |
| 成就与职业种族 | 2 | 3 | 4 | **9** |
| **总计（按主责领域计入，不重复计数）** | **35** | **63** | **50** | **148** |

> 注：以上全部 **148 组**主清单条目均附固定核心源码（`624a67329fe`）、本地公开 DLC 源码（来源未固定）或规范译文语境实证；纯近义词偏好项及已裁决红线项均已剔除或隔离。

### 1.3 五大高频根因与两项运行时硬约束

1. **增益/减益极性反转与词性误译（最高危）**：战斗状态和飘字中出现把自身增益译成被动减益（`Expose Weakness`→`弱点暴露`）、把敌方易伤减益译成增益（`Punctured Armour`→`护甲贯通`、`Brutalized`→`暴行`、`Counterstrike`→`反击`、`+Devoured`→`+吞噬`），在快节奏战斗中直接反向误导玩家决策。
2. **字面硬译英文习语/复合词/专业词，完全丢失物品与功能意象**：如机关斗篷 `Rogue's Gallery`→`盗贼画廊`、长管狙击枪 `The Long-Arm`→`长手`、锅帽 `Nimbus of Enlightenment`→`启蒙灵气`、喷寒水珊瑚盾 `Coral Spray`→`云雾珊瑚`、法杖奥术词缀 `of invocation`→`祈祷之`、斗篷奥术词缀 `of conjuring`→`魔术之`、不加血的镐词缀 `of deeplife`→`深渊生命之`、导弹炸小鬼成就 `Imp'ing Away`→`飞走的小鬼`。
3. **机械音译与跨实体误贴，抹杀关键机制词根**：把普通英文词 `Epoch`（纪元）误套 Boss 人名音译成「亚伯契」；心理学音译「格式塔（`Gestalt`）」、`Chronolith`→「琼纳里斯」、`maulotaur`→「玛诺陶」、三座语义透明湖泊 `Westreach/Irondeep/Spellmurk lake` 纯音译。
4. **同界面撞名与红线/近期维护后的联动漏改**：`Assume Form` 与 `Possess` 同树双叫「附身」；不可通行墙体 `crack in spacetime` 与可踩入传送门 `Temporal Rift` 同图双叫「时空裂隙」；`Faded`（100% 无敌免伤）与 `Concealment` 双叫「隐匿」；`Haunted`（恐惧持续伤害）与 `entangle` 双叫「纠缠」；以及红线 `Gunslinger→枪手`、`Rune: Manasurge→符文：法力风暴`、`Taint→污印`、`Thought-Forms→具象之弧` 落实后仍留有 `gunslinger's `（快枪手的）、`Mana Gale`（法力风暴）、`Surging mana`（法力潮汐）、`Splatter Sigils`（溅射污印）、`Over Mind`（思维支配）等孤立遗留。
5. **特别技术约束：运行时共享键（不可仅改 `.lua`）**：
   - `("Cloak", "_t")`（`tome-orcs.lua:6338` 隐形状态）与 `mod-tome.lua:43082`（装备栏位「斗篷」）共用同一运行时键。直接修改会覆盖角色装备栏名！仅 `+Cloak`/`-Cloak` 可直接改 `.lua`，状态名须通过插件钩子处理。
   - `("d.steel", "entity short_name")`（`mod-tome.lua:9135` 深钢三叉戟）与 18 处矮人钢装备共用同一运行时键，不可单改 `.lua`。
   - 注：`("light", "entity subtype")`（`mod-tome.lua:8100` 鬼火「元素 / 轻甲」）已于 `docs/runtime-key-collisions.md` §4.0 裁决并在 `v0.3.11` 插件代码（`4dd38b0`）中解决，故本次不计入缺陷清单。

---

## 二、P0 级：严重难懂、机制误导或同场景致命撞名（共 35 组）

### 2.1 技能与技能树（8 组）

#### P0-01：`Assume Form` 与 `Possess` 同技能树且状态栏完全撞名「附身」
- **组件与行号**：`tome-possessors.lua:162, 182, 188, 371, 391, 450`（`tome-possessors/data/talents/psionic/possession.lua`、`timed_effects.lua`、`AssumeForm.lua`）
- **英文原文（`source_tag`）**：`Assume Form`（`talent name` / `_t`）与 `Possess`（`talent name` / `_t`）
- **现行中文（旧官译）**：两者均为 **附身**（旧官译：无）
- **源码/机制实证**：本地无公开源码，按 `tome-possessors.lua:162–217, 371–394` 英文原文与说明核验：`Possess` 是对敌投掷灵能网、造成每回合精神伤害并在目标死亡时捕获其躯体存入仓库；`Assume Form` 是从已存躯体中选择一具进行化身。`Possess` 自身描述 `:208` 还引用 `Assume Form`（「你可以使用附身技能暂时脱离你的身体进入新的身体」）。
- **为何难以理解（类别 4、2）**：同一核心技能树下两个核心主动技和一增一减两个状态全部叫「附身」，玩家在技能栏与状态栏完全分不清哪个抓怪、哪个变身。
- **建议译名**：`Assume Form` 保留 **附身**（或作 **借体化身**）；`Possess` 首选 **夺躯**（状态作 **夺躯侵蚀**），备选 **支配捕体** / **灵网夺躯**。
- **联动影响范围**：`terminology/talents.tsv:230`（`Assume Form`=`附身`，保留）；需同步 `tome-possessors.lua` 技能、状态、弹窗及描述中对两技的指代（约 10 处）；注意 Possessors 当前不进三大官方 DLC 覆盖包，但保留于源仓库。

#### P0-02：`Epoch` 技能误套 Boss 人名音译「亚伯契」
- **组件与行号**：`mod-tome.lua:22089`（`mod-tome/data/talents/chronomancy/induced-phenomena.lua`）
- **英文原文（`source_tag`）**：`Epoch`（`talent name`）
- **现行中文（旧官译）**：**亚伯契**（旧官译：`亚伯契`）
- **源码/机制实证**：`core@624a67329f` `game/modules/tome/data/talents/chronomancy/induced-phenomena.lua:280–325`：`T_EPOCH` 为时空系被动技能，宇宙循环膨胀时令范围内敌人老化（致盲/定身/混乱），收缩时令敌人退行（降低三项最高属性）。与 `paradox-plane/npcs.lua` 的 Boss `Epoch`（`entity name`，`society.tsv:30` `preferred`「亚伯契」）完全无关。
- **为何难以理解（类别 3、2）**：把英文普通名词 *Epoch*（纪元/时代）误套了无关 Boss 的音译「亚伯契」，玩家只看技能名完全不知所云。
- **建议译名**：首选 **纪元更迭**；备选 **纪元** / **岁纪**。
- **联动影响范围**：仅 `("Epoch", "talent name")` 1 处，与 `("Epoch", "entity name")` 运行时键分离，不影响 Boss「亚伯契」与 `terminology/society.tsv:30`。

#### P0-03：`Repel` 近战格挡防御架势译作「无所畏惧」
- **组件与行号**：`mod-tome.lua:24576`（`mod-tome/data/talents/cursed/strife.lua`）
- **英文原文（`source_tag`）**：`Repel`（`talent name`）
- **现行中文（旧官译）**：**无所畏惧**（旧官译：`无所畏惧`）
- **源码/机制实证**：`core@624a67329f` `game/modules/tome/data/talents/cursed/strife.lua:372–386`：`Repel` 是被诅咒者与 `Cleave`/`Surge` 互斥的三大战斗架势之一，按力量提供最高 50%（持盾 +20%）概率抵挡近战攻击的纯粹近战防御架势，与恐惧免疫毫无关系。
- **为何难以理解（类别 2）**：中文「无所畏惧」强烈指向免疫恐惧或士气狂暴，与「格退/抵挡近战攻击」机制彻底错位。
- **建议译名**：首选 **力御**；备选 **硬格** / **近战抵御**。
- **联动影响范围**：未入 `terminology/*.tsv`；需同步 `mod-tome.lua` 内 `Repel` 关联描述与互斥架势引用（约 3 处）。

#### P0-04：`Vault` 徒手/持盾借力跃过技能译作「撑杆跳」
- **组件与行号**：`mod-tome.lua:29922, 29962`（`techniques/acrobatics.lua`、`techniques/agility.lua`），连带日志 `29925–29926, 29950`
- **英文原文（`source_tag`）**：`Vault`（`talent name`）
- **现行中文（旧官译）**：**撑杆跳**（旧官译：`撑杆跳`）
- **源码/机制实证**：`core@624a67329f` `acrobatics.lua:28–36`（以相邻友军/敌人为跳板跃走）与 `agility.lua:83–96`（持盾猛撞目标并借力跃走），全程无任何长杆道具；英文 `vault` 指徒手撑越/借力腾跃，非田径 pole vault。
- **为何难以理解（类别 1、2）**：动作画面严重违和，战斗日志显示「撑杆跳过 XXX！」极具误导与出戏感。
- **建议译名**：首选 **腾跃**；备选 **飞越** / **借力腾跃**。
- **联动影响范围**：涉及 `terminology/talents.tsv:131`（`existing`）；两处同键 `("Vault", "talent name")` 须同步修改，并更新 3 条战斗日志。

#### P0-05：`Flee the Sun` 遁影避日位移技译作生僻「阴走」
- **组件与行号**：`mod-tome.lua:21161`（`mod-tome/data/talents/celestial/darkside.lua`）
- **英文原文（`source_tag`）**：`Flee the Sun`（`talent name`）
- **现行中文（旧官译）**：**阴走**（旧官译：`阴走`）
- **源码/机制实证**：`core@624a67329f` `celestial/darkside.lua:85–98`：消耗正能量遁入黑暗并传送至目标位置，现身时引发半径 1 格耀眼光爆伤害。
- **为何难以理解（类别 5、1）**：「阴走」并非自然汉语构词，极度生僻诡异，玩家一眼无法理解其「避日遁影传送」意象。
- **建议译名**：首选 **避日遁行**；备选 **匿影避日** / **背日暗行**。
- **联动影响范围**：仅 `mod-tome.lua:21161` 1 处，未入术语库。

#### P0-06：`gestalt` / `Gestalt` 系列机械音译心理学词「格式塔」
- **组件与行号**：`tome-orcs.lua:4300, 4231, 4239, 4254`（`psionic/psionic.lua`、`psionic/gestalt.lua`）及状态 `6164–6167`（`timed_effects/mental.lua`）
- **英文原文（`source_tag`）**：`gestalt`（`talent type`, `effect subtype`）、`Gestalt` / `Improved Gestalt` / `Forced Gestalt`（`talent name`, `_t`）
- **现行中文（旧官译）**：**格式塔** / **强化格式塔** / **强制格式塔**（官方 DLC：`格式塔` / `强化格式塔` / `强力格式塔`）
- **源码/机制实证**：DLC 源码（来源未固定）`orcs/tome-orcs/data/talents/psionic/psionic.lua:21`（*Harness steam energies to power your own mind.*）及 `gestalt.lua:21–120`：将蒸汽发生器与灵能融为整体、双向互馈增益并向外扩展力场吸取敌方强度。
- **为何难以理解（类别 3、5）**：德语心理学音译词「格式塔」在游戏内毫无直觉，玩家看到「灵能 / 格式塔」「强制格式塔」完全猜不出是心灵与蒸汽合一的共鸣机制。
- **建议译名**：首选 **心机统合**（树：`统合`，技：`心机统合` / `强化统合` / `强制统合`）；备选 **完形共鸣**（树：`完形`，技：`完形共鸣` / `强化完形` / `强制完形`）。
- **联动影响范围**：涉及 `terminology/combat.tsv:95`、`terminology/talents.tsv:71, 151, 285`（均为 `existing`），以及 `tome-orcs.lua` 中约 17 处引用（含 `Steamstar` 等技能说明）。

#### P0-07：`chronophage` 时间吞噬技能树译作「噬宙」
- **组件与行号**：`tome-cults.lua:2744`（`tome-cults/data/talents/demented/demented.lua`）
- **英文原文（`source_tag`）**：`chronophage`（`talent type`）
- **现行中文（旧官译）**：**噬宙**（官方 DLC：`耗竭`；系本仓库改离官方原译）
- **源码/机制实证**：DLC 源码（来源未固定）`cults/tome-cults/data/talents/demented/demented.lua:47`：*Feast upon the ruined timelines of your enemies.* 树内四技围绕老化、时间线断绝与窃取回合；紧邻第 2738 行的 `timethief` 已明白译作「窃时」。
- **为何难以理解（类别 5、2）**：古汉语「宙」虽指时间，但现代中文玩家几乎都将「宙」直觉读作「宇宙/太空」，与 `chrono-`（时间）错位，且与同职业「窃时」割裂。
- **建议译名**：首选 **噬时**；备选 **吞时**。
- **联动影响范围**：涉及 `terminology/talents.tsv:60`（`existing`），`tome-cults.lua` 仅 1 处。

#### P0-08：`Pierce the Veil` 裂隙穿透界幕技能译作修仙词「刺破境界」
- **组件与行号**：`tome-cults.lua:3096`（`tome-cults/data/talents/demented/rift.lua`）
- **英文原文（`source_tag`）**：`Pierce the Veil`（`talent name`）
- **现行中文（旧官译）**：**刺破境界**（官方 DLC：`刺破境界线`；本仓库删去「线」字反致修仙腔）
- **源码/机制实证**：DLC 源码（来源未固定）`cults/tome-cults/data/talents/demented/rift.lua:262–310`：向空间裂隙注入能量，使其有概率升级为彼世裂隙、时空漩涡或维度之门。*Veil* 指隔绝现实与虚空的「帷幕/界幕」。
- **为何难以理解（类别 1、2）**：「刺破境界」是修仙突破用语，与空间裂隙强化机制风马牛不相及。
- **建议译名**：首选 **刺穿帷幕**；备选 **穿破界幕**。
- **联动影响范围**：仅 `tome-cults.lua:3096` 1 处，未入术语库。

---

### 2.2 状态与伤害（9 组）

#### P0-09：`Expose Weakness` 自身进攻增益译作被动减益「弱点暴露」
- **组件与行号**：`mod-tome.lua:37166, 37169, 37171`（`mod-tome/data/timed_effects/physical.lua`）
- **英文原文（`source_tag`）**：`Expose Weakness` / `+Expose Weakness` / `-Expose Weakness`（`_t`）
- **现行中文（旧官译）**：**弱点暴露** / **+弱点暴露** / **-弱点暴露**（旧官译：同现行）
- **源码/机制实证**：`core@624a67329f` `timed_effects/physical.lua:1566–1579`：`status = "beneficial"`，挂在**自身**身上，提高护甲穿透、命中与全抗穿透。
- **为何难以理解（类别 2）**：中文「弱点暴露」在战斗语境几乎必然被读成「自己的弱点被对手看穿（负面易伤）」，状态栏与飘字 `+弱点暴露` 造成极性反转误导。
- **建议译名**：首选 **洞悉弱点**（`+洞悉弱点` / `-洞悉弱点`）；备选 **洞察破绽** / **寻隙破防**。
- **联动影响范围**：未入术语库；`mod-tome.lua` 共 3 条状态键，可同步检查对应技能 `Expose Weakness`（若有同名引用）。

#### P0-10：`Punctured Armour` 敌方易伤减益译作增益「护甲贯通」
- **组件与行号**：`mod-tome.lua:37577, 37580, 37581`（`mod-tome/data/timed_effects/physical.lua`）
- **英文原文（`source_tag`）**：`Punctured Armour` / `+Punctured Armour!` / `-Punctured Armour`（`_t`）
- **现行中文（旧官译）**：**护甲贯通** / **+护甲贯通！** / **-护甲贯通**（旧官译：同现行，标点半角）
- **源码/机制实证**：`core@624a67329f` `timed_effects/physical.lua:3931–3945`：`PUNCTURED_ARMOUR`，`status = "detrimental"`，挂在受击者身上，使其承受的所有伤害提高 %d%%。
- **为何难以理解（类别 2）**：「护甲贯通」与进攻属性「护甲穿透」几乎同义，飘字 `+护甲贯通！` 落在目标头上严重误导为穿甲增益。
- **建议译名**：首选 **护甲刺穿**（`+护甲刺穿！` / `-护甲刺穿`）；备选 **护甲穿孔** / **破甲穿刺**。
- **联动影响范围**：未入术语库；`mod-tome.lua` 共 3 处。

#### P0-11：`Brutalized` 敌方减益译作主动名词「暴行」
- **组件与行号**：`mod-tome.lua:37636, 37639, 37641`（`mod-tome/data/timed_effects/physical.lua`）
- **英文原文（`source_tag`）**：`Brutalized` / `+Brutalized` / `-Brutalized`（`_t`）
- **现行中文（旧官译）**：**暴行** / **+暴行** / **-暴行**（旧官译：同现行）
- **源码/机制实证**：`core@624a67329f` `timed_effects/physical.lua:4339–4351`：`status = "detrimental"`，使目标流血免疫降低 50%（`cut_immune = -0.5`）。
- **为何难以理解（类别 1、2）**：把过去分词被动减益 `Brutalized` 译成主动名词「暴行」，飘字 `+暴行` 像狂战进攻增益且极其突兀。
- **建议译名**：首选 **惨遭重创**（`+惨遭重创` / `-惨遭重创`）；备选 **残暴重创** / **受虐重伤**。
- **联动影响范围**：未入术语库；仅此 3 处状态键（不波及其他叙述中的普通词「暴行」）。

#### P0-12：`Hit Penalty` 食人魔单持双手全强度惩罚误译为「命中惩罚」
- **组件与行号**：`mod-tome.lua:36669`（`mod-tome/data/timed_effects/other.lua`）
- **英文原文（`source_tag`）**：`Hit Penalty`（`_t`）
- **现行中文（旧官译）**：**命中惩罚**（旧官译：`双手惩罚`）
- **源码/机制实证**：`core@624a67329f` `timed_effects/other.lua:3095–3107`：内部 ID 为 `2H_PENALTY`，说明为单手握持双手武器时，降低命中、物理强度、法术强度、精神强度 %d%%，且副手触发伤害减半。
- **为何难以理解（类别 2）**：游戏内「命中」专指 `Accuracy` 属性；把全面削弱三系强度与副手触发的 `2H_PENALTY` 改译为「命中惩罚」，直接误导食人魔玩家低估惩罚范围。
- **建议译名**：首选 **重武惩罚**；备选 **双手惩罚**（回调旧官译）。
- **联动影响范围**：仅 `mod-tome.lua:36669` 1 处，未入术语库。

#### P0-13：`Faded`（100% 无敌免伤状态）译作「隐匿」，与 `Concealment` 撞名
- **组件与行号**：`mod-tome.lua:36528, 36531`（`mod-tome/data/timed_effects/other.lua`）
- **英文原文（`source_tag`）**：`Faded` / `+Faded`（`_t`）
- **现行中文（旧官译）**：**隐匿** / **+隐匿**（旧官译：同现行）
- **源码/机制实证**：`core@624a67329f` `timed_effects/other.lua:1915–1929`：`EFF_FADED` 激活时直接赋予 `invulnerable = 1` 与 `status_effect_immune = 1`（完全免伤且免控），对应技能 `Fade`（`talents.tsv:116`）已译「消隐」。
- **为何难以理解（类别 2、4）**：既与 `Concealment`（`:37598`，`隐匿`，加视野与闪避几率）完全撞名，又让玩家误以为目标只是潜行而非 100% 无敌，极易白交大招。
- **建议译名**：首选 **消隐**（`+消隐`）；备选 **虚化消隐**。
- **联动影响范围**：仅 `mod-tome.lua:36528, 36531` 2 处，与 `terminology/talents.tsv:116`（`Fade`=`消隐`）完美对齐。

#### P0-14：`Haunted` 恐惧持续伤害译作「纠缠」，撞名 `entangle` 且与技能说明割裂
- **组件与行号**：`mod-tome.lua:35952, 35955, 35957`（`mod-tome/data/timed_effects/mental.lua`）
- **英文原文（`source_tag`）**：`Haunted` / `+Haunted` / `-Haunted`（`_t`）
- **现行中文（旧官译）**：**纠缠** / **+纠缠** / **-纠缠**（旧官译：同现行）
- **源码/机制实证**：`core@624a67329f` `timed_effects/mental.lua:1187–1205`：目标被恐惧感缠身，每有一个精神负面效果每回合受精神与暗影伤害；施放技能 `Instill Fear`（`mod-tome.lua:24177`）自身说明已写作「恶灵缠身」。
- **为何难以理解（类别 2、4）**：战斗中飘出 `+纠缠` 极易被当成藤蔓束缚/定身（且伤害类型 `entangle` `:7059` 正叫「纠缠」），又与技能正文「恶灵缠身」脱节。
- **建议译名**：首选 **恶灵缠身**（`+恶灵缠身` / `-恶灵缠身`）；备选 **恐惧缠身** / **阴魂缠身**。
- **联动影响范围**：未入术语库；`mod-tome.lua` 3 条状态键，同步核查 `Instill Fear` 等提及「纠缠」的恐惧系说明。

#### P0-15：`Receptive Mind` 感应/精神状态硬译为「大脑开放」
- **组件与行号**：`mod-tome.lua:35338, 36018`（`timed_effects/magical.lua`、`mental.lua`）
- **英文原文（`source_tag`）**：`Receptive Mind`（`_t`）
- **现行中文（旧官译）**：**大脑开放**（旧官译：同现行）
- **源码/机制实证**：`core@624a67329f` `magical.lua:3097–3106`（感知指定种族生物 ESP 增益）与 `mental.lua:1563–1566`（污印：心灵感应触发，降精神豁免、提精神强度）。
- **为何难以理解（类别 1）**：「大脑开放」既像「脑洞大开」又像医学开颅，毫无灵能/感应意象。
- **建议译名**：首选 **心神敞开**；备选 **心智敞开** / **灵犀敞开**。
- **联动影响范围**：两处同运行时键 `("Receptive Mind", "_t")`，须同步修改；未入术语库。

#### P0-16：`occult` 奥术+时空复合伤害类型译作「玄机」
- **组件与行号**：`tome-orcs.lua:628`（`tome-orcs/data/damage_types.lua`）
- **英文原文（`source_tag`）**：`occult`（`damage type`）
- **现行中文（旧官译）**：**玄机**（官方 DLC：`玄机`；`occult technomancy` 官方作 `科技法术: 玄机`）
- **源码/机制实证**：DLC 源码（来源未固定）`orcs/tome-orcs/data/damage_types.lua:519–535`：`OCCULT` 为奥术+时空复合伤害类型，用于科技法术（Technomancer）多条核心技能与战斗日志（「造成 X 点玄机伤害」）。
- **为何难以理解（类别 1、5）**：汉语「玄机」指暗藏的秘密/计谋，作为伤害属性名令玩家完全摸不着头脑。
- **建议译名**：首选 **秘术**；备选 **玄奥** / **奥时**。
- **联动影响范围**：未入术语库；`tome-orcs.lua` 中含「玄机」共 13 处（含技能树 `occult technomancy` 等说明，建议一并评估同步）。

#### P0-17：`Shocked` 高频雷击减抗状态译作「震撼」
- **组件与行号**：`mod-tome.lua:35406, 35408, 35409`（`mod-tome/data/timed_effects/magical.lua`）
- **英文原文（`source_tag`）**：`Shocked` / `+Shocked` / `-Shocked`（`_t`）
- **现行中文（旧官译）**：**震撼** / **+震撼** / **-震撼**（旧官译：同现行）
- **源码/机制实证**：`core@624a67329f` `timed_effects/magical.lua:3426–3435`：`EFF_SHOCKED` 为闪电冲击减益，使目标震慑与定身免疫减半（与 `Wet` 浸湿并列为最常见跨元素减控免状态）。
- **为何难以理解（类别 1、2）**：「震撼」在现代汉语中是心理/场面震惊词，玩家看状态栏 `+震撼` 完全联想不到雷电感电与震慑/定身抗性减半。
- **建议译名**：首选 **感电**（`+感电` / `-感电`）；备选 **电震** / **雷震**。
- **联动影响范围**：未入术语库，但全库说明中「震撼」出现约 16 处（`mod-tome.lua` 10、`tome-orcs.lua` 4、`ashes` 1、`possessors` 1），同步改时须一并排查（且顺带解决与 `The Jolt` 神器名「震撼」撞名）。

---

### 2.3 物品与词缀（11 组）

#### P0-18：`Rogue's Gallery` 机关斗篷神器与配方直译「盗贼画廊」
- **组件与行号**：`tome-orcs.lua:1266, 6612, 6871`（`objects/tinkers/chemistry.lua`、`tinkers/chemistry.lua`、`zones/cave-hatred/objects.lua`）
- **英文原文（`source_tag`）**：`Rogue's Gallery`（`entity name`, `_t`）、`schematic: Rogue's Gallery`（`entity name`）
- **现行中文（旧官译）**：**盗贼画廊** / **配方：盗贼画廊**（官方 DLC：同现行）
- **源码/机制实证**：DLC 源码（来源未固定）`orcs/tome-orcs/data/general/objects/tinkers/chemistry.lua:273–285` 与 `data/tinkers/chemistry.lua:137–142`：未鉴定名 `action packed cloak`（装满机关的斗篷），内衬各式机械机关、低血放烟潜行并附致残毒。英文习语 *rogues' gallery* 在此双关「游侠全套机关陈列篷」。
- **为何难以理解（类别 1、2）**：「盗贼画廊」听起来像建筑或装饰画，玩家看名字和配方名完全猜不出是一件顶级机关披风。
- **建议译名**：首选 **盗贼百宝篷**（配方：**配方：盗贼百宝篷**）；备选 **百变机关披风** / **诡计陈列篷**。
- **联动影响范围**：未入术语库；`tome-orcs.lua` 共 3 处（物品、工匠配方、掉落图纸）。

#### P0-19：`The Long-Arm` 长管狙击蒸汽枪直译「长手」
- **组件与行号**：`tome-orcs.lua:1573`（`tome-orcs/data/general/objects/world-artifacts.lua`）
- **英文原文（`source_tag`）**：`The Long-Arm`（`entity name`）
- **现行中文（旧官译）**：**长手**（官方 DLC：`长手`）
- **源码/机制实证**：DLC 源码（来源未固定）`orcs/tome-orcs/data/general/objects/world-artifacts.lua:764–795`：`BASE_STEAMGUN`，未鉴定名 `long barreled gun`（长管蒸汽枪），射程 10 格射线攻击，主动凝神标记降远程闪避与全抗。英文 *longarm* 是枪械术语「长枪/长管火器」。
- **为何难以理解（类别 1、2）**：直译成「长手」使一把 5 阶狙击步枪极易被当成手套或肢体装备。
- **建议译名**：首选 **长管火枪**；备选 **远狙长枪** / **长臂火枪**。
- **联动影响范围**：仅 `tome-orcs.lua:1573` 1 处，未入术语库。

#### P0-20：`Nimbus of Enlightenment` 天线锅帽神器译作「启蒙灵气」
- **组件与行号**：`tome-orcs.lua:1626`（`tome-orcs/data/general/objects/world-artifacts.lua`）
- **英文原文（`source_tag`）**：`Nimbus of Enlightenment`（`entity name`）
- **现行中文（旧官译）**：**启蒙灵气**（官方 DLC：`启蒙灵气`）
- **源码/机制实证**：DLC 源码（来源未固定）`orcs/tome-orcs/data/general/objects/world-artifacts.lua:1278–1305`：未鉴定名 `elaborate cap`，描述是一口胡乱焊满天线的煮锅（反讽阴谋论锡纸帽/天线锅帽），减精神豁免并令周围敌人产生心魔。*Nimbus* 指头顶的「光环/光轮」。
- **为何难以理解（类别 1、2）**：「启蒙灵气」像技能光环或状态，既看不出是头饰装备，也完全丢掉了顶着光环的反讽幽默。
- **建议译名**：首选 **启迪光环**；备选 **启蒙光轮** / **开悟光环**。
- **联动影响范围**：仅 `tome-orcs.lua:1626` 1 处，未入术语库。

#### P0-21：`Coral Spray` 喷射寒冰水流的珊瑚盾译作「云雾珊瑚」
- **组件与行号**：`mod-tome.lua:12972`（`mod-tome/data/general/objects/world-artifacts.lua`）
- **英文原文（`source_tag`）**：`Coral Spray`（`entity name`）
- **现行中文（旧官译）**：**云雾珊瑚**（旧官译：`云雾珊瑚`）
- **源码/机制实证**：`core@624a67329f` `world-artifacts.lua:4785–4828`：`BASE_SHIELD`，未鉴定名 `thick coral plate`（0583 保留「厚重的珊瑚板」），核心特效 `on_block` 为 30% 几率向目标喷射半径 4 格锥形冰冷水流（`spray freezing water`）。
- **为何难以理解（类别 1、2）**：*Spray* 在海洋语境指浪花/水雾喷流，译作「云雾珊瑚」把格挡喷冰水变成了天上云雾，意象与机制双重错位。
- **建议译名**：首选 **珊瑚喷流**；备选 **浪花珊瑚** / **寒涛珊瑚**。
- **联动影响范围**：仅 `mod-tome.lua:12972` 1 处（保留 `12973` 已裁决的未鉴定名「厚重的珊瑚板」）。

#### P0-22：`Great Caller` 召唤系灵晶译作「伟大的召唤师」
- **组件与行号**：`mod-tome.lua:12799`（`mod-tome/data/general/objects/world-artifacts.lua`）
- **英文原文（`source_tag`）**：`Great Caller`（`entity name`）
- **现行中文（旧官译）**：**伟大的召唤师**（旧官译：`伟大的召唤师`）
- **源码/机制实证**：`core@624a67329f` `world-artifacts.lua:2882–2910`：`BASE_MINDSTAR`，未鉴定名 `humming mindstar`（嗡鸣的灵晶），能强化自然召唤。对比同文件 `Cloud Caller`→「唤云者」。
- **为何难以理解（类别 1、2）**：「伟大的召唤师」像是 Boss 或职业头衔，完全不像一件灵晶武器。
- **建议译名**：首选 **宏唤灵晶**；备选 **大呼唤者** / **唤生灵晶**。
- **联动影响范围**：仅 `mod-tome.lua:12799` 1 处，未入术语库。

#### P0-23：`Brain Cap` / `Brain Flare` 缸中之脑头盔配件硬译「脑帽 / 脑耀」
- **组件与行号**：`tome-orcs.lua:1255, 1257, 6600, 6602`（`objects/tinkers/chemistry.lua`、`tinkers/chemistry.lua`）
- **英文原文（`source_tag`）**：`Brain Cap` / `Brain Flare`（`entity name`, `_t`）
- **现行中文（旧官译）**：**脑帽** / **脑耀**（官方 DLC：同现行）
- **源码/机制实证**：DLC 源码（来源未固定）`orcs/tome-orcs/data/general/objects/tinkers/chemistry.lua:184–210` 与 `data/tinkers/chemistry.lua`：两件 4 阶蓝锆石头部配件（`on_slot = "HEAD"`），将装有大脑的罐子嵌入蓝锆石框架，分别释放魔法干扰波与心智冲击。
- **为何难以理解（类别 1、2）**：「脑帽」滑稽直白，「脑耀」更是生造双字词，玩家无法凭名称理解是两款「缸中灵脑」头盔配件。
- **建议译名**：`Brain Cap` 首选 **灵脑护冠**（备选 **灵脑抑魔盔**）；`Brain Flare` 首选 **灵脑耀冠**（备选 **灵脑冲击盔**）。
- **联动影响范围**：未入术语库；`tome-orcs.lua` 物品与配方各 2 处（共 4 处）。

#### P0-24：`Payload` / `Steamgun: Payload` 高爆重炮蒸汽枪译作航天术语「有效载荷」
- **组件与行号**：`tome-orcs.lua:1344, 6679, 7228`（`objects/tinkers/explosive.lua`、`tinkers/explosive.lua`、`zones/lost-city/objects.lua`）
- **英文原文（`source_tag`）**：`Payload`（`entity name`）、`Steamgun: Payload`（`_t`）、`schematic: Payload`（`entity name`）
- **现行中文（旧官译）**：**有效载荷** / **蒸汽枪：有效载荷** / **配方：有效载荷**（官方 DLC：`荷载` / `蒸汽枪：荷载`；系本仓库改重航天术语味）
- **源码/机制实证**：DLC 源码（来源未固定）`orcs/tome-orcs/data/general/objects/tinkers/explosive.lua:135–145` & `data/tinkers/explosive.lua:156–160`：未鉴定名 `absurdly large gun`（大得离谱的枪），暴击引发猛烈烈焰爆炸。军工语境 *Payload* 指高爆弹头/装药。
- **为何难以理解（类别 1、5）**：直译为航天工程术语「有效载荷」不仅学术腔违和，也让玩家在配方与掉落列表中一头雾水。
- **建议译名**：首选 **高爆弹头**（配方：**蒸汽枪：高爆弹头** / **配方：高爆弹头**）；备选 **爆裂装药** / **重装弹头**。
- **联动影响范围**：涉及 `terminology/items.tsv:41`（`preferred`，无 `reject` 红线），以及 `tome-orcs.lua` 共 3 处。

#### P0-25：` of conjuring` 与 ` of invocation` 顶级奥术词缀误译为「魔术之 / 祈祷之」
- **组件与行号**：`mod-tome.lua:10003–10004`（`egos/cloak.lua`）与 `mod-tome.lua:10737–10738`（`egos/staves.lua`）
- **英文原文（`source_tag`）**：` of conjuring` / `conjuring`（`entity name` / `entity keyword`）；` of invocation` / `invocation`（`entity name` / `entity keyword`）
- **现行中文（旧官译）**：**魔术之 / 魔术**、**祈祷之 / 祈祷**（旧官译：同现行）
- **源码/机制实证**：`core@624a67329f` `egos/cloak.lua:355–374` 为 40–50 级顶级奥术斗篷大词缀（+奥伤、+奥穿、+法力/法强/法暴/暴伤）；`egos/staves.lua:308–379` 为纯奥术法杖大词缀（`power_source = {arcane=true}`，激活朝锥形释放元素冲击波），毫无宗教祈祷成分。
- **为何难以理解（类别 1、2）**：「魔术之精灵丝绸斗篷」宛如舞台魔术道具；「祈祷之龙骨法杖」严重误导为神圣治疗/祈福法杖。（注：0574 回调保留的是 `conjurer's`/`of conjuration`，与本条斗篷 `of conjuring` 无冲突。）
- **建议译名**：` of conjuring` 首选 **唤法之 / 唤法**（备选 **咒法之 / 咒法**）；` of invocation` 首选 **唤能之 / 唤能**（备选 **祈唤之 / 祈唤**）。
- **联动影响范围**：未入术语库；各自 2 处（全名+关键词），均无共享运行时键冲突。

#### P0-26：` of deeplife`（不加生命）与 ` of grasping`（藤蔓定身）两项属性方向错位词缀
- **组件与行号**：`mod-tome.lua:10051–10052`（`egos/digger.lua`）与 `mod-tome.lua:9637–9638`（`egos/ammo.lua`）
- **英文原文（`source_tag`）**：` of deeplife` / `deeplife`；` of grasping` / `grasping`（`entity name` / `entity keyword`）
- **现行中文（旧官译）**：**深渊生命之 / 深渊生命**；**抓握之 / 抓握**（旧官译：同现行）
- **源码/机制实证**：`core@624a67329f` `egos/digger.lua:286–301` 仅提供暗影抗性、15% 暗影吸收与夜视，**完全不提供生命上限或回血**（`deeplife` 指地下深窟生灵）；`egos/ammo.lua:487–518` 命中 20% 唤出藤蔓缠绕定身 3 回合（日志 `9640` 已译「藤蔓的缠绕」）。
- **为何难以理解（类别 1、2）**：「深渊生命之铁质鹤嘴锄」直接误导为加血装备；「抓握之榆木箭矢」像形容「手感好抓」而非藤蔓定身。
- **建议译名**：` of deeplife` 首选 **幽穴之 / 幽穴**（备选 **深窟之 / 深窟**）；` of grasping` 首选 **缠绕之 / 缠绕**（备选 **蔓缚之 / 蔓缚**）。
- **联动影响范围**：未入术语库；各 2 处，无共享键冲突。

#### P0-27：` of amnesia`、` of sensing`、`serendipitous ` 三组语义歪曲/降格词缀
- **组件与行号**：`mod-tome.lua:9661–9662, 10933–10934`（`egos/ammo.lua`, `weapon.lua`）、`10451–10452`（`rings.lua`）、`9726–9727`（`amulets.lua`）
- **英文原文（`source_tag`）**：` of amnesia`/`amnesia`、` of sensing`/`sensing`、`serendipitous `/`serend.`（`entity name` / `entity keyword`）
- **现行中文（旧官译）**：**健忘之 / 健忘**、**感觉之 / 感觉**、**侥幸的 / 侥幸**（旧官译：同现行）
- **源码/机制实证**：`core@624a67329f` `weapon.lua:814–849` 命中 50% 使敌人技能进冷却（日志称「遗忘了」）；`rings.lua:33–45` 提供看破隐形/潜行、夜视与致盲免疫；`amulets.lua:454–469` 为强力自然大词缀（+5~20 幸运、闪避、命中、对不可见减伤）。
- **为何难以理解（类别 1、2）**：「健忘之铁质大剑」像负面搞笑词缀；「感觉之铜戒指」看不出反隐侦测；「侥幸的沃瑞钽项链」用贬义词歪曲顶级正面大词缀。
- **建议译名**：` of amnesia` 首选 **失忆之 / 失忆**（备选 **遗忘之 / 遗忘**）；` of sensing` 首选 **感知之 / 感知**（备选 **感应之 / 感应**）；`serendipitous ` 首选 **吉运的 / 吉运**（备选 **福运的 / 福运**）。
- **联动影响范围**：未入术语库；`of amnesia` 在弹药/武器共 4 处，其余各 2 处，无共享键冲突。

#### P0-28：`gunslinger's ` 蒸汽枪词缀未落实社区红线，仍留「快枪手的」
- **组件与行号**：`tome-orcs.lua:1088–1089`（`tome-orcs/data/general/objects/egos/steamgun.lua`）
- **英文原文（`source_tag`）**：`gunslinger's ` / `gunslinger`（`entity name` / `entity keyword`）
- **现行中文（旧官译）**：**快枪手的 / 快枪手**（官方 DLC：同现行）
- **源码/机制实证**：DLC 源码（来源未固定）`orcs/tome-orcs/data/general/objects/egos/steamgun.lua:38–55` 为枪手职业专属蒸汽枪大词缀。`handoff.md` 与 `terminology/classes.tsv:45` 已明确裁决职业名与技能系回归 **枪手**（仅 NPC 留「快枪手」防撞名）。
- **为何难以理解（类别 4）**：与已统一为「枪手」的职业、技能树割裂，属红线落地遗漏项。
- **建议译名**：首选 **枪手的 / 枪手**（无备选，严格对齐社区红线）。
- **联动影响范围**：仅 `tome-orcs.lua:1088–1089` 2 处，不触碰 NPC「蒸汽巨人快枪手」。

---

### 2.4 怪物与 Boss（2 组）

#### P0-29：`wretch titan` 译作「腐化泰坦」，切断与小劣魔的幼体/成体血缘
- **组件与行号**：`tome-ashes-urhrok.lua:154`（`tome-ashes-urhrok/data/general/npcs/major-demon.lua`）
- **英文原文（`source_tag`）**：`wretch titan`（`entity name`）
- **现行中文（旧官译）**：**腐化泰坦**（官方 DLC：`腐化泰坦`）
- **源码/机制实证**：DLC 源码（来源未固定）`ashes-urhrok/tome-ashes-urhrok/data/general/npcs/major-demon.lua:50–55`：大恶魔（`demon / major`），描述明言「许多冒险家都遭遇过小劣魔（`wretchling`）……他们不知道那只是幼体罢了」。
- **为何难以理解（类别 2、4）**：译作「腐化泰坦」完全抹杀了它与「小劣魔」的血缘反转，且极易与本体「腐烂泰坦」或 `corrupted` 腐化系混淆。
- **建议译名**：首选 **劣魔泰坦**；备选 **巨型劣魔**。
- **联动影响范围**：未入术语库；`tome-ashes-urhrok.lua` 含「腐化泰坦」共 5 处（含相关描述/日志，须同步）。

#### P0-30：`The Sightless Acolyte` 无目恐魔侍僧误译为心理贬义「盲目的侍僧」
- **组件与行号**：`tome-cults.lua:4522, 847`（`zones/town-kroshkkur/npcs.lua`、`general/stores/cults.lua`）
- **英文原文（`source_tag`）**：`The Sightless Acolyte`（`entity name`）
- **现行中文（旧官译）**：**盲目的侍僧**（官方 DLC：`盲目的侍僧`）
- **源码/机制实证**：DLC 源码（来源未固定）`cults/tome-cults/data/zones/town-kroshkkur/npcs.lua:150–155`：克诺什库尔避难所售卖武器的骇异恐魔（`horror / eldritch`）。*Sightless* 指生理上的「无眼/失明」。
- **为何难以理解（类别 1、2）**：汉语「盲目」专指「缺乏理性、盲从」，严重曲解了无目恐魔的克苏鲁视觉设定。
- **建议译名**：首选 **无目侍僧**；备选 **盲眼侍僧**。
- **联动影响范围**：未入术语库；NPC 与商店名 2 处同键，须同步修改。

---

### 2.5 地点与势力（3 组）

#### P0-31：`crack in spacetime` 实心墙体与同图传送门 `Temporal Rift` 撞名「时空裂隙」
- **组件与行号**：`mod-tome.lua:7921, 38732, 40819`（`general/grids/void.lua`、`zones/infinite-dungeon/grids.lua`、`zones/unhallowed-morass/grids.lua`）
- **英文原文（`source_tag`）**：`crack in spacetime`（`entity name`）
- **现行中文（旧官译）**：**时空裂隙**（旧官译：`时空裂隙`）
- **源码/机制实证**：`core@624a67329f` `zones/unhallowed-morass/grids.lua:68–75`：`SPACETIME_RIFT` 的 `type = "wall", block_sight = true, does_block_move = true`（实心墙）；而同文件 `Temporal Rift`（`40811`）是 `change_level = 1` 的可踩入传送门。
- **为何难以理解（类别 4、2）**：在混沌之沼与无尽地下城虚空层中，满屏实心墙和出口传送门悬停都叫「时空裂隙」，直接干扰寻路与交互判断。
- **建议译名**：保留 `Temporal Rift`=**时空裂隙**；`crack in spacetime` 首选 **时空裂缝**（备选 **时空裂痕**）。
- **联动影响范围**：3 处同键 `("crack in spacetime", "entity name")` 同步修改，不触碰 `Temporal Rift` 与 `terminology/places.tsv:32`。

#### P0-32：`giant mole hull` 钻地载具船体误译为活体「巨大的鼹鼠外壳」
- **组件与行号**：`tome-orcs.lua:7018–7019`（`tome-orcs/data/zones/gem/grids.lua`）
- **英文原文（`source_tag`）**：`giant mole hull` / `breach into the giant mole hull`（`entity name`）
- **现行中文（旧官译）**：**巨大的鼹鼠外壳** / **通往巨大的鼹鼠内部的缺口**（官方 DLC：同现行）
- **源码/机制实证**：DLC 源码（来源未固定）`orcs/tome-orcs/data/zones/gem/grids.lua:26–45` 及同区 `zone.lua`/`npcs.lua`：该副本是蒸汽巨人的巨型地下钻地载具 **G.E.M.**（Giant Earth Mole，内含乘员室、控制室），对照同 DLC `airship hull`（飞艇船体）。
- **为何难以理解（类别 1、2）**：「巨大的鼹鼠外壳」让玩家误以为要钻进一只巨型活体动物的壳里，丢掉了机械钻地载具（`hull` 船体/机身）设定。
- **建议译名**：首选 **巨型掘地机船体** / **通往巨型掘地机内部的缺口**；备选 **巨型机械鼹鼠机身** / **通往巨型机械鼹鼠内部的缺口**。
- **联动影响范围**：仅 `tome-orcs.lua:7018–7019` 2 处，未入术语库。

#### P0-33：`slimy_godfeaster` 组地形将形容词 `slimy` 错译为怪物名「史莱姆」
- **组件与行号**：`tome-cults.lua:469, 472, 473, 474`（`tome-cults/data/general/grids/slimy_godfeaster.lua`）
- **英文原文（`source_tag`）**：`slimy_godfeaster`（`entity subtype`）、`slimy_godfeaster wall` / `door` / `open ... door`（`entity name`）
- **现行中文（旧官译）**：**史莱姆噬神者** / **史莱姆噬神者墙** / **史莱姆噬神者门** / **打开的史莱姆噬神者门**（官方 DLC：同现行）
- **源码/机制实证**：DLC 源码（来源未固定）`cults/tome-cults/data/general/grids/slimy_godfeaster.lua:74–90`：噬神者巨虫腹腔内的黏液肉壁地形。2026-12-04 批次 0583 已将本体 `slime` 相关地形统一改为「黏液」。
- **为何难以理解（类别 2、1）**：形容词 `slimy`（黏滑的/黏液的）被机械套成怪物名「史莱姆」，导致巨虫体内出现「史莱姆噬神者墙」的滑稽错位。
- **建议译名**：首选 **黏液噬神者** / **黏液噬神者墙** / **黏液噬神者门** / **敞开的黏液噬神者门**；备选 **黏滑噬神者墙/门**。
- **联动影响范围**：仅 `tome-cults.lua:469, 472–474` 4 处，未入术语库。

---

### 2.6 成就与职业种族（2 组）

#### P0-34：`Imp'ing Away` 导弹轰碎小鬼的成就误译为意思相反的「飞走的小鬼」
- **组件与行号**：`tome-orcs.lua:60`（`tome-orcs/data/achievements/story.lua`）
- **英文原文（`source_tag`）**：`Imp'ing Away`（`achievement name`）
- **现行中文（旧官译）**：**飞走的小鬼**（官方 DLC：`飞走的小鬼`）
- **源码/机制实证**：DLC 源码（来源未固定）`orcs/tome-orcs/data/achievements/story.lua:62–66` 及 `chats/destructicus.lua`（`tome-orcs.lua:325–385`）：玩家饶恕气之部族难民飞船，转而将超级导弹射向一只迷路的火焰小鬼并将其炸成漫天焰火。*Away* 在此表「轰掉/炸飞」（戏仿 *fire away*）。
- **为何难以理解（类别 1、2）**：「飞走的小鬼」与「一炮炸碎小鬼」的剧情完全相反，且令玩家对照「饶恕气之部族」的成就描述一头雾水。
- **建议译名**：首选 **一炮轰飞小鬼**；备选 **拿小鬼开炮** / **拿小鬼放烟花**。
- **联动影响范围**：仅 `tome-orcs.lua:60` 1 处，未入术语库。

#### P0-35：`Bill Kill!` 镜像玩梗成就硬译成语法残缺的「比尔杀死！」
- **组件与行号**：`tome-possessors.lua:4`（`tome-possessors/data/achievements/possessors.lua`）
- **英文原文（`source_tag`）**：`Bill Kill!`（`achievement name`）
- **现行中文（旧官译）**：**比尔杀死！**（旧官译：无）
- **源码/机制实证**：本地无公开源码，按 `tome-possessors.lua:4–5` 核验：描述为 *Kill your own Doomed Shade in the body of Bill.*（附身比尔击杀自己的末日之影），镜像戏仿本体成就 `Kill Bill!`（杀死比尔！）。
- **为何难以理解（类别 1）**：及物动词「杀死」缺宾语，既是不合语法的病句，脱离描述也完全不知所云。
- **建议译名**：首选 **比尔反杀！**；备选 **比尔杀我！**。
- **联动影响范围**：仅 `tome-possessors.lua:4` 1 处，未入术语库。

---

## 三、P1 级：明显字面生硬、难联想游戏用途或同体系割裂（共 63 组）

### 3.1 技能与技能树（21 组）

| 编号 | 组件与行号 | 英文原文（`source_tag`） | 现行中文（旧官译） | 源码/机制实证 | 为何难以理解（类别） | 建议译名（首选 / 备选） | 联动影响范围 |
| --- | --- | --- | --- | --- | --- | --- | --- |
| **P1-01** | `mod-tome.lua:21856, 21910` | `Timeline Threading` (`talent type`) / `See the Threads` (`talent name`) | **时空螺旋** / **命运螺旋**（同） | `core@624a67329f` `chronomancer.lua:34`、`chronomancy.lua:165`：审视并分裂三条时间线试错；同系 `Gather the Threads`（`talents.tsv:170`）已正名「聚拢时间线」并明注不译螺旋 | 误将 `thread`（丝线/时间线）译作螺旋，割裂同体系（1、4） | **时间线穿梭** / **窥视时间线**（备选：**时空织线** / **洞察时间线**） | `talents.tsv:316`；`mod-tome.lua` 约 6 处 |
| **P1-02** | `mod-tome.lua:29531`（及 `10386–10387`） | `nightfall` (`talent type`, `entity keyword`) / ` of nightfall` (`entity name`) | **黄昏** / **黄昏之**（同） | `core@624a67329f` `spells.lua:63`：死灵暗影系「操控黑暗屠戮敌人」；星月术士 `twilight`（`:20947`）已叫「黄昏」，紧邻 `age of dusk`（`:29535`）叫「黄昏纪」 | `nightfall` 指夜幕降临，译「黄昏」既偏义又跨职业撞树名（1、4） | **夜幕** / **夜幕之**（备选：**暗夜** / **暗夜之**） | 技能树与灵晶词缀 3 处 |
| **P1-03** | `tome-ashes-urhrok.lua:763`（对比 `mod-tome.lua:22731`） | `torture` (`talent type`) | **折磨**（官方 DLC：同） | DLC 源码（来源未固定）`ashes-urhrok/.../corruptions.lua:31`：毁灭使者双手重创致残树；同属 `corruption` 大类的本体 `torment` 也叫「折磨」 | 同大类双双显示「堕落 / 折磨」，冒险者模式直接撞名（4） | **酷刑**（备选：**残虐** / **虐击**；保留 `torment`=折磨） | `talents.tsv:42`；1 处树名 |
| **P1-04** | `mod-tome.lua:21862` | `Chronomancy` (`talent type`) | **时空**（同） | `core@624a67329f` `chronomancer.lua:39`：通用时空占卜树（预知未来、深谋远虑、应急术、窥视时间线）；所属大类也叫「时空」，且撞 `spell/temporal`「时空」 | 界面显示「时空 / 时空」，看不出预视占卜职能且撞法术系（4） | **时空占卜**（备选：**时空预视** / **时空洞察**） | `talents.tsv:6`；1 处树名 |
| **P1-05** | `mod-tome.lua:24598`（及 `37081, 37085, 37087`） | `Resolve` (`talent name`, `_t`) | 实装 **抗逆决意** / 术语库 **坚定意志**（旧：`分解`） | `core@624a67329f` `gifts/antimagic.lua:25`：反魔核心被动，受非物/非精神伤获对应抗性、降失衡回体力 | 「抗逆」系农学词汇，晦涩拗口；且 `talents.tsv:154` 仍留撞名旧值「坚定意志」（5、4） | **抗魔决意**（备选：**抗魔意志**） | 同步 `talents.tsv:154` 及状态 4 处 |
| **P1-06** | `mod-tome.lua:31598` | `Irresistible Sun` (`talent name`) | **无御之日**（同） | `core@624a67329f` `uber/str.lua:177`：力量系觉醒技，化身引力烈日拉扯并灼烧敌人 | 缩略文言「无御」极易被反义误读为「没有防御/毫无防备」（5、1） | **不可抗拒之日**（备选：**难御之日** / **无可抵御之日**） | `talents.tsv:289`；`mod-tome.lua` 约 6 处 |
| **P1-07** | `mod-tome.lua:27981` | `Over Mind` (`talent name`) | **思维支配**（旧：`具象之弧：支配`） | `core@624a67329f` `psionic/thought-forms.lua:528`：接管自己召唤的具象之弧精神体（本体变空壳），非控制敌人 | 丢失红线树前缀「具象之弧：」，且「思维支配」误导为对敌精神控制（4、2） | **具象之弧：支配**（备选：**具象之弧：统御**） | 1 处（呼应 0573 回调的「具象之弧」体例） |
| **P1-08** | `mod-tome.lua:26963`（及 `40686–40688`） | `Mana Gale` (`talent name`) / `Rune of Enlightenment: Mana Gale` (`entity name`) | **法力风暴** / **启蒙符文：法力风暴**（旧：`魔法风暴`） | `core@624a67329f` `misc/tutorial.lua:49`、`tutorial-combat-stats/grids.lua`：新手教程击退风系法术，与回蓝红线 `Rune: Manasurge`（符文：法力风暴）毫无关系 | 与社区红线核心符文直接撞名，误导刚入坑的新手（4、2） | **法力狂风** / **启蒙符文：法力狂风**（备选：**魔力疾风**） | 须同步更新 `talents.tsv:294`（现为历史 `preferred`）及教程 4 处 |
| **P1-09** | `mod-tome.lua:21124`（及状态 `35744`） | `Devourer Stance` (`talent name`, `_t`) | **势吞干戈**（同） | `core@624a67329f` `celestial/dark-sun.lua:137`、`magical.lua`：近战附重力伤拉人并在 3 回合后回血的姿态技 | 生造文言「势吞干戈」掩盖「姿态」属性，易误解为缴械/招架兵器（5、1） | **噬星姿态**（备选：**吞噬姿态**） | 技能与状态共 2 处 |
| **P1-10** | `mod-tome.lua:23892` | `Splatter Sigils` (`talent name`) | **溅射污印**（同） | `core@624a67329f` `cursed/crimson-templar.lua:88`：以鲜血在脚下绘制光系致盲法阵，正文两度译为「咒印」 | 与社区红线 `Taint=污印` 铭文撞名，且与自身正文「咒印」割裂（4、2） | **溅血咒印**（备选：**血溅咒印**） | 仅 1 处 |
| **P1-11** | `mod-tome.lua:24544` | `Cleave` (`talent name`) | **分裂攻击**（同） | `core@624a67329f` `cursed/slaughter.lua:308–365`：近战武器横扫同时劈中另一名相邻敌人（日志作「劈中了」） | 「分裂攻击」易误导为远程分裂弹或分身攻击，未用近战通行词（2、1） | **顺劈**（备选：**顺劈斩**） | `mod-tome.lua` 约 6 处引用 |
| **P1-12** | `mod-tome.lua:23595`、`22913`、`26546`、`28687`、`28895` | `Exploit Weakness` / `Drain` / `Unseen Actions` / `Inner Power` / `Pound` (`talent name`) | **弱点感知** / **枯萎吸收** / **行动如风** / **心灵之力** / **敲击**（均同旧官译） | `core@624a67329f` 分别位于 `tactical.lua:147`（叠层减物抗）、`sanguisuge.lua:21`（射枯萎弹回活力）、`npcs.lua:3137`（潜行中行动不破隐）、`enhancement.lua:156`（魔剑士法强加四维护盾）、`golem.lua:190`（傀儡冲锋重砸范围眩晕） | 五处核心机制词错位：感知误导为侦测、吸收误导为吸伤盾、如风误导为加速、心灵误导为灵能、敲击轻重失当（2、1） | **弱点利用** / **枯萎汲取** / **无形行动** / **内在之力** / **重砸** | 各 1–2 处，均未入术语库 |
| **P1-13** | `mod-tome.lua:21897, 22069, 22550` | `Contingency` / `Cosmic Cycle` / `Thread the Needle` (`talent name`) | **意外术** / **宇宙圈** / **穿针引线**（旧：`意外术`/`宇宙圈`/`针型聚焦`） | `core@624a67329f` `chronomancy.lua:81`（低血自动保命触发）、`induced-phenomena.lua:23`（膨胀/收缩周期循环）、`threaded-combat.lua:209`（穿透直线射击/旋身斩） | 「意外」像随机故障、「宇宙圈」像社交圈、「穿针引线」汉语专指撮合牵线（1、2） | **应急术** / **宇宙循环** / **一线穿针**（备选：**危急触发** / **寰宇脉动** / **穿线贯击**） | `Cosmic Cycle` 涉及 `talents.tsv:156`（`preferred`）及 11 处引用；其余 1–7 处 |
| **P1-14** | `mod-tome.lua:22745` | `scourge` (`talent type`) | **鞭笞**（同） | `core@624a67329f` `corruptions/corruptions.lua:29`：堕落战士双持枯萎/酸蚀打击树（恶疫打击、毁伤、酸性打击、腐化打击），与鞭子无关 | 误取 `scourge` 古义「鞭打」，与树内技能完全脱节（1、2） | **天灾**（备选：**瘟灾** / **灾厄**） | 仅 1 处树名 |
| **P1-15** | `mod-tome.lua:27378`（及伤害 `7096`）、`25837` | `Brain Storm` (`talent name`, `damage type`) / `Gnashing Teeth` (`talent name`) | **头脑风暴** / **咬牙切齿**（同） | `core@624a67329f` `psionic/focus.lua:105`（掷出等离子雷球范围电伤+思维封锁）；`misc/horrors.lua:114`（怪物利齿撕咬流血技） | 套用现代职场会议词与愤怒表情成语，严重出戏且失战斗意象（1） | **脑电风暴**（伤害：**心灵风暴**） / **利齿撕咬** | `Brain Storm` 技能+伤害+日志约 4 处；`Gnashing Teeth` 2 处 |
| **P1-16** | `mod-tome.lua:31069, 31858, 31017` | `Heightened Reflexes` / `Resilient Bones` / `Dauntless Challenger` (`talent name`) | **高度反射** / **弹力骨骼** / **不屈底力**（同） | `core@624a67329f` `unarmed-training.lua:100`（被弹道锁定瞬间移动加速）、`skeleton.lua:62`（正文称骨骼极具韧性、缩短负面时间）、`tireless-combatant.lua:135`（敌越多体力生命回复越高） | 「高度反射」偏光学、「弹力骨骼」像橡胶弹簧且与全库「坚韧」割裂、「底力」为日语借词（1、3、4） | **敏锐反射** / **坚韧骨骼** / **无畏挑战者**（备选：**超常反应** / **强韧骸骨** / **越战越勇**） | 各 1–3 处，未入术语库 |
| **P1-17** | `tome-ashes-urhrok.lua:1034`、`880`（及状态 `1616`） | `Doom Concordat` / `Pain Affinity` (`talent name`, `_t`) | **末日契约** / **痛苦协调**（官方 DLC：同） | DLC 源码（来源未固定）`demonic-pact.lua:900`（与同职业树 `doom covenant` `:757` 末日契约撞名）；`demon-seeds.lua:835`（正文 `:882` 明确写提升「全体伤害亲和」） | 一处同职业树技撞名，一处技能/状态名与核心机制词「亲和」当场割裂（4、2） | **末日协约** / **痛苦亲和** | 各 2–3 处，未入术语库 |
| **P1-18** | `tome-orcs.lua:5950`（及状态 `6419–6424`）、`4999`、`5256`（及状态 `6243`） | `Subcutaneous Metallisation` / `Furnace Vent` / `Capacitor Discharge` (`talent name`, `_t`) | **金属内皮** / **通风孔** / **电力放出**（官方 DLC：同） | DLC 源码（来源未固定）`uber/const.lua:21`（深层皮下金属化固定减伤）、`furnace.lua:103`（主动锥形火焰喷发）、`magnetism.lua:136`（盾牌电容蓄电释放闪电） | 「内皮」是血管内壁医学误用；「通风孔」像静态零件；「电力放出」机翻腔（2、1、5） | **皮下金属化** / **熔炉泄焰** / **电容放电** | `Subcutaneous` 涉及 `talents.tsv:327` 及状态共 4 处；其余各 3 处 |
| **P1-19** | `tome-orcs.lua:3934, 3969, 4181, 5579/6690, 5543/5616/6652/6702` | `Astral Path` / `Polarization` / `Lifeless Rush` / `Solid Shell` / `Voltaic Sentry & Shell` (`talent name`, `_t`) | **星光大道** / **偏振** / **无生突袭** / **固实弹** / **伏特守卫·伏特弹**（官方 DLC：同） | DLC 源码（来源未固定）`cosmic.lua:74`（负能量球传送）、`energies.lua:54`（正负能量向两极分化）、`races.lua:166`（白蹄叠死亡动量）、`other.lua:1464`（正文已写「实心弹」）、`other.lua:1237, 1646`（0582 已将相邻 `Voltaic Bolt` 改「电弧箭」，仅因范围界限未扩改） | 综艺节目出戏、光学错义、生造词、「固实弹」违背自身正文、与「电弧箭」割裂（1、2、4） | **星界之径** / **能量极化** / **亡者突袭** / **实心弹** / **电弧哨兵·电弧炮弹** | 各 1–4 处，未入术语库 |
| **P1-20** | `tome-cults.lua:2754, 2817, 2874/2868, 3475, 2752` | `beyond sanity` / `Grand Oration` / `Worm that Walks` / `Drake-Infused Blood` / `calamity` (`talent type`, `talent name`) | **非理性** / **隆重演说** / **蠕虫合体** / **灌输龙血** / **不幸**（官方 DLC：同） | DLC 源码（来源未固定）`demented.lua:53,56`（疯狂混沌与灾厄树，且 `talents.tsv:63` 已定 `calamity`=「灾厄」）、`doom.lua:297`（末日预言扩散布道）、`friend-of-the-worm.lua:52`（召唤独立蠕虫恐魔伙伴，非与主角合体）、`races.lua:215`（克罗格龙血躯体） | 经济学/政务腔严重出戏；「合体」误导为自身融合；「灌输」搭配不当；「不幸」与术语库「灾厄」脱节（1、2、4、5） | **理智之外** / **宏大布道** / **蠕虫行者** / **龙血灌注** / **灾厄** | 涉及 `talents.tsv:63, 64, 275, 346`；`蠕虫合体` 跨 `tome-cults.lua` 约 18 处 |
| **P1-21** | `tome-possessors.lua:218, 296, 346` | `Self Persistence` / `ravenous mind` / `Channel Pain` (`talent name`, `talent type`) | **自我坚持** / **极度饥渴** / **痛苦连接**（无） | 本地无公开源码，按 `tome-possessors.lua:218–223, 296–297, 346–353` 核验：附身时保留本体属性百分比；渴望痛苦的灵能树；日志 `:347` 已写将痛苦「传导」给敌人 | 「自我坚持」像鸡汤词；漏译 `mind` 致「极度饥渴」易生低俗联想；「连接」弱化单向传导且混同 Ashes `Link of Pain`（1、2、4） | **本体留存** / **饥渴心智** / **痛苦传导** | 各 1 处（仅 `tome-possessors.lua`） |

---

### 3.2 状态与伤害（13 组）

| 编号 | 组件与行号 | 英文原文（`source_tag`） | 现行中文（旧官译） | 源码/机制实证 | 为何难以理解（类别） | 建议译名（首选 / 备选） | 联动影响范围 |
| --- | --- | --- | --- | --- | --- | --- | --- |
| **P1-22** | `tome-orcs.lua:6338, 6341, 6343` | `Cloak` / `+Cloak` / `-Cloak` (`_t`) | **斗篷** / **+斗篷** / **-斗篷**（官方 DLC：同） | DLC 源码（来源未固定）`orcs/.../timed_effects/physical.lua:131–136`：对应技能 `Cloaking Device`（`talents.tsv` preferred `隐形装置`），赋予潜行隐形 | 状态栏与飘字显示「斗篷 / +斗篷」，像穿脱装备而非隐形（1、4） | **光学隐形**（`+光学隐形` / `-光学隐形`）；备选 **隐形披风** | **⚠️ 运行时硬约束**：`("Cloak", "_t")` 与 `mod-tome.lua:43082` 装备栏位「斗篷」共享键！仅 `+Cloak`/`-Cloak` 可直接改 `.lua`，状态名须靠插件钩子处理 |
| **P1-23** | `mod-tome.lua:37320, 37322–37324` | `Counterstrike` (`+Counter`/`-Counter`) & `Counter Attacking` (`_t`) | **反击**（`+反击`/`-反击`） & **反击攻击**（同） | `core@624a67329f` `timed_effects/physical.lua:2390, 2428`：`COUNTERSTRIKE` 是挂在**被格挡者**身上的双倍易伤减益；`COUNTER_ATTACKING` 才是允许反击的增益 | 被格挡敌人头上飘 `+反击` 极易误解为敌人获得反击 buff；后者「反击攻击」语词重复（2、1） | `Counterstrike`：**反击破绽**（备选：**易遭反击**）；`Counter Attacking`：**自动反击**（备选：**反击姿态**） | 状态及飘字 4 处（注意区分格挡技能正文中对「反击」状态的引用） |
| **P1-24** | `mod-tome.lua:35633`、`37214` | `Dazzled` / `Immobilized` (`_t`) | **炫目** / **固定**（同） | `core@624a67329f` `magical.lua:4664`（伤害降低减益）；`physical.lua:1850`（`PSIONIC_BIND` 念力捆绑，飘字作 `+麻痹`） | 「炫目」是褒义审美词不像减益；「固定」像工程参数且与飘字脱节（1、2、4） | **目眩**（备选：**眩目**） / **念力禁锢**（备选：**禁锢**） | `Dazzled` 约 8 处联动；`Immobilized` 1 处状态键 |
| **P1-25** | `mod-tome.lua:36720` | `Fumble` (`_t`) | **笨拙**（同） | `core@624a67329f` `timed_effects/other.lua:3480`：使用技能有 %d%% 几率失败并自伤 | 「笨拙」像降敏捷/移速，看不出「施技失手并自伤」（2、1） | **失手**（备选：**施技失误**） | `mod-tome.lua` 约 7 处引用 |
| **P1-26** | `mod-tome.lua:34821, 34824, 34826` | `Surging mana` / `+Manasurge` / `-Manasurge` (`_t`) | **法力潮汐** / **+法力潮汐** / **-法力潮汐**（同） | `core@624a67329f` `timed_effects/magical.lua:81–84`：`EFF_MANASURGE`，即 `Rune: Manasurge` 触发的高速回蓝状态 | 与社区红线 `符文：法力风暴`（0571 回退）脱节，使用法力风暴符文后弹出 `+法力潮汐`（4） | **法力风暴**（`+法力风暴` / `-法力风暴`） | `mod-tome.lua` 约 5 处 |
| **P1-27** | `mod-tome.lua:35411, 35413, 35414` | `Wet` / `+Wet` / `-Wet` (`_t`) | **湿润** / **+湿润** / **-湿润**（同） | `core@624a67329f` `timed_effects/magical.lua:3448`：全身被魔法之水浸透、震慑免疫减半；`tome-orcs.lua` 多处技能正文均称「浸湿」 | 「湿润」偏日常护肤感且与 DLC 全线「浸湿」口径割裂（1、4） | **浸湿**（`+浸湿` / `-浸湿`）；备选 **湿透** | `mod-tome.lua` 约 17 处同步核查 |
| **P1-28** | `mod-tome.lua:6984, 35763`、`tome-orcs.lua:6313` | `item expose` (`damage type`) / `Exposed` (`_t`) / `Startled` (`_t`) | **物品暴露** / **暴露** / **惊讶**（旧核心/官方 DLC 均同） | `core@624a67329f` `damage_types.lua:2138`、`mental.lua:31`（降低闪避与全豁免，对应 0578 已定稿「破势」词缀）；DLC `orcs/.../physical.lua:50`（对应 0582 已定稿「惊魂射击」，下发子弹增伤） | 0578/0582 因批次范围界限未扩改；现译「暴露」易误解为破潜行，「惊讶」不像易伤减益（4、2） | **物品破势** / **破势** / **惊魂**（备选：**受惊**） | 3 处状态/伤害键 |
| **P1-29** | `tome-ashes-urhrok.lua:1457–1458, 1469` | `+Devoured` / `-Devoured` & `Suffered` (`_t`) | **+吞噬 / -吞噬** & **被折磨**（官方 DLC：`+吞噬 / -烈焰`、`被折磨`） | DLC 源码（来源未固定）`ashes-urhrok/.../timed_effects.lua:177, 274`：前者为受害者被抽血减益；后者 `SUFFERING_IMMUNE` 实为防重复触发的冷却/免疫标记 | `+吞噬` 减益译作主动语态；`Suffered` 免疫冷却标记却叫「被折磨」（2、4） | **+被吞噬 / -被吞噬**；**苦痛余波**（备选：**无尽苦痛免疫**） | 3 处 |
| **P1-30** | `mod-tome.lua:6952, 6957, 6959–6961, 6963, 7044`、`tome-orcs.lua:611` | `cold/fire/burning/darkness/physical/fear/prismatic repulsion` 等 8 项 (`damage type`) | **寒冷/火焰/…/物理排斥**（旧部分作 `击退`） | `core@624a67329f` `damage_types.lua:1585` 等：紧邻日志均明示实际效果是**击退**（knockback） | 「排斥」听起来像磁力或属性互斥，玩家看装备/技能词条一秒反应不出是击退（1、2） | 全系列统一 **`*击退`**（如 **物理击退**、**火焰击退**、**棱彩击退**） | 8 处伤害类型（注意核对是否含已存在的 `physical knockback` 撞名） |
| **P1-31** | `mod-tome.lua:7031` | `warp` (`damage type`) | **翘曲**（同） | `core@624a67329f` `damage_types.lua:2853`：时空+物理混合并附随机负面伤害；同系技能作「扭曲折叠」「时空地雷」 | 「翘曲」是板材/PCB 变形工艺术语，生僻且与同系割裂（5、4） | **时空曲变**（备选：**曲变** / **时空扭曲**） | `mod-tome.lua` 约 3 处 |
| **P1-32** | `mod-tome.lua:35983, 35997`、`36619` | `Spiked Kinetic Shield` / `Spiked Charged Shield` (`_t`)；`prodigy` (`effect subtype`) | **尖刺念力护盾** / **尖刺充能护盾**；**天赋**（同） | `core@624a67329f` `mental.lua:1425, 1485`（心灵杀手三盾：动能/热能/电能）；`other.lua:2692`（觉醒技触发状态分类） | 过载状态把「动能」写「念力」、把「电能」写「充能」；`prodigy` 仍写旧词「天赋」而非「觉醒技」（4） | **尖刺动能护盾** / **尖刺电能护盾**；**觉醒技** | 各 1 处 |
| **P1-33** | `mod-tome.lua:36737`、`34788`、`34800` | `Pinned Down` (`_t`) / `Blighted Soil` & `Fell Aura` (`floorEffect desc`) | **压制** / **荒芜之地** / **毁灭光环**（旧：`Pinned Down` 为 `击倒`） | `core@624a67329f` `other.lua:3597`（弓手下次射击必暴并标记，撞 `Overwhelmed`/`Dominate`）；`floor.lua:85`（减疾病免疫+传染疾病，撞 `desolate waste`）；`floor.lua:145`（+暴伤-全抗地面，撞 Cults `Halo of Ruin`） | 三处均发生跨系统撞名，且「荒芜之地」丢失枯萎疫病提示（4、2） | **火力压制** / **枯萎土壤** / **凶煞光环**（备选：**定身压制** / **疫病焦土** / **煞气光环**） | 3 处（注意 `Blighted Soil` 正文引用同步） |
| **P1-34** | `mod-tome.lua:37619, 37622, 37624`、`35261/35266/35268`、`30903/37121/37127` | `Eldoral` / `Out of Phase` (`+Phased`) / `grappling` 体系 (`_t`, `talent type`) | **艾德瑞尔** / **脱离现实**（`+相位`） / **关节技·抓取·擒抱**（同） | `core@624a67329f` `physical.lua:4238`（投石索免耗弹药）；`magical.lua:2583`（传送后闪避/全抗/减负增益）；`techniques.lua:88`（格斗家核心擒拿机制在树/状态/联动说明用三词） | 裸人名飘字看不出省弹；正面增益译成贬义「脱离现实」且与 `+相位` 割裂；grapple 三词割裂（1、2、4） | **艾德瑞尔迅射** / **相位脱离**（`+相位脱离`） / 统一 **擒拿·被擒拿**（备选：**擒抱**） | `Out of Phase` 涉及 `combat.tsv:97`（`preferred`）及 12 处引用 |

---

### 3.3 物品与词缀（12 组）

| 编号 | 组件与行号 | 英文原文（`source_tag`） | 现行中文（旧官译） | 源码/机制实证 | 为何难以理解（类别） | 建议译名（首选 / 备选） | 联动影响范围 |
| --- | --- | --- | --- | --- | --- | --- | --- |
| **P1-35** | `mod-tome.lua:10641–10642` | `coruscating ` / `coruscating` (`entity name` / `keyword`) | **闪光的 / 闪光**（同） | `core@624a67329f` `egos/shield.lua:238–261`：纯**火焰系**大词缀（盾击附火伤、火抗、受击反火伤），与电/酸/冰盾并列 | 「闪光的铁盾」极易误导为光系（Light）盾牌（2） | **炽焰的 / 炽焰**（备选：**焰闪的 / 焰闪**） | 2 处，无共享键冲突 |
| **P1-36** | `mod-tome.lua:10974–10975` | ` of decomposition` / `decomp` (`entity name` / `keyword`) | **分解之 / 分解**（同） | `core@624a67329f` `egos/wizard-hat.lua:268–288`：提供全 9 种元素/魔法抗性（消解来袭魔法能量） | 「分解之亚麻法师帽」极易误解为分解装备或死灵腐化（1、2） | **消解之 / 消解**（备选：**瓦解之 / 瓦解**） | 2 处 |
| **P1-37** | `mod-tome.lua:10821–10822` | ` of clairvoyance` / `clairvoyance` (`entity name` / `keyword`) | **通彻之 / 通彻**（同） | `core@624a67329f` `egos/wands-powers.lua:20–46`：激活照亮周围、驱散黑暗并侦测生物 10 回合 | 「通彻之榆木魔杖」文言生僻，一眼猜不出是探测开图魔杖（5、1） | **洞察之 / 洞察**（备选：**明视之 / 明视**） | 2 处 |
| **P1-38** | `mod-tome.lua:10438–10439, 10909–10910` | ` of enduring` / `enduring` (`entity name` / `keyword`) | **忍耐之 / 忍耐**（同） | `core@624a67329f` `egos/ranged.lua:392`、`weapon.lua:587`：+体质、+意志、+最大生命值；且盾牌 `of patience`（`10672`）也叫「忍耐之」 | 偏心理忍气吞声、看不出加体加血，且与盾牌词缀撞名（1、4） | **坚忍之 / 坚忍**（备选：**耐久之 / 耐久**） | 武器/远程共 4 处 |
| **P1-39** | `mod-tome.lua:10666–10667`、`10053–10054` | `impervious ` / ` of wreckage` (`entity name` / `keyword`) | **密实的 / 密实**；**残骸之 / 残骸**（同） | `core@624a67329f` `shield.lua:554`（40–50 级高格挡/护甲/物豁强防盾）；`digger.lua:304`（进攻向：完美打击、+力、+穿甲、快挖） | 「密实的铁盾」像布料泡沫；「残骸之鹤嘴锄」像破铜烂铁与破坏进攻意象相反（1、2） | **无懈的 / 无懈**；**摧毁之 / 摧毁**（备选：**不破的**；**破毁之**） | 各 2 处 |
| **P1-40** | `mod-tome.lua:10107–10108`、`9750–9751, 10151–10152` | `stone warden's ` (`stone`)；`prismatic ` (`entity name` / `keyword`) | **石头守卫的 / 石**；**光彩夺目的 / 光彩夺目**（同） | `core@624a67329f` `gloves.lua:497`（对应职业 `Stone Warden`=「岩石守卫」，且 `("stone","entity keyword")` 全库仅此 1 处）；`armor.lua:81`、`helm.lua:81`（光+暗双抗性） | 「石头守卫」割裂职业名、短名「石」太单薄；「光彩夺目」冗长纯外观词且割裂「棱彩」（2、4） | **岩石守卫的 / 岩石守卫**；**棱彩的 / 棱彩** | `stone` 经核验无其他 keyword 占用；`prismatic` 4 处 |
| **P1-41** | `mod-tome.lua:9694/10970, 9700/10087, 10185`、`tome-orcs.lua:1094` | `clarifying ` / `restful ` / `champion's ` / `overgrown ` (`entity name` / `keyword`) | **清晰的** / **放松的** / **冠军的** / **茂盛的**（同/官方 DLC 均同） | `core@624a67329f` `amulets.lua:182, 229`（抗混乱/降疲劳回血）、`helm.lua:356`（奇幻勇士头盔）；DLC `orcs/.../steamgun.lua:84`（自然苔藓蒸汽枪） | 「清晰的项链」「放松的手套」「冠军的铁头盔」「茂盛的铁质蒸汽枪」均拼接别扭或现代感出戏（1、4） | **澄明的** / **休养的** / **勇士的** / **蔓生的**（备选：**清明的** / **舒缓的** / **斗士的** / **覆苔的**） | 对应全名+关键词共 14 处 |
| **P1-42** | `mod-tome.lua:10960–10961, 11000–11001, 10123–10124` | ` of arcana` (`arcana`) / ` of the sentry` (`sentry`) / ` of archery` (`archer`) | **奥秘之 / 奥术**；**警卫之 / 哨兵**；**弓道之 / 弓箭手** | `core@624a67329f` `wizard-hat.lua:160, 462`、`gloves.lua:682`（经核验 `("archer","entity keyword")` 全库仅此 1 处） | 3 组 ego 全名与紧邻短名关键词直接分裂，且「弓道之」偏日式（4） | **奥术之 / 奥术**；**哨兵之 / 哨兵**；**箭术之 / 箭术** | 6 处 |
| **P1-43** | `tome-orcs.lua:1535`、`mod-tome.lua:13310, 13322` | `Thoughtcaster` / `The Jolt` / `Stormfront` (`entity name`) | **思维施法者** / **震撼** / **风暴前线**（官方 DLC/旧核心均同） | DLC `orcs/.../world-artifacts.lua:516`（水晶手枪，发射精神伤）；`core@624a67329f` `world-artifacts.lua:7961`（项圈，自身说明写「触发电震」）、`8025`（战斧，风暴锋面双关锋刃） | 水晶枪叫「施法者」像人称；项圈叫「震撼」撞状态名且背离正文「电震」；「风暴前线」军事味偏移（1、2、4） | **念力投射枪** / **电震** / **暴风锋刃**（备选：**思维投射器** / **电震项圈** / **风暴锋面**） | 各 1 处 |
| **P1-44** | `mod-tome.lua:13265`、`tome-cults.lua:648–649` | `Yaldan Baoth` / `Rags of the Sanctuary` (`rags`) (`entity name` / `short_name`) | **雅尔丹·巴奥斯**（旧：`雅尔丹宝石`） / **庇护所敝衣**（官方 DLC：`庇护所布衣`/`布衣`） | `core@624a67329f` `world-artifacts.lua:7399`（传说之城雅尔丹的金色颅盔王冠）；DLC `cults/.../special-misc.lua:43`（克诺什库尔避难所破袍，全 DLC 统一作「避难所」） | 纯音译加间隔号像西幻人名；「庇护所」割裂全 DLC「避难所」且「敝衣」生僻（3、4、5） | **雅尔丹王冠·巴奥斯** / **避难所破袍（破袍）** | 3 处 |
| **P1-45** | `tome-cults.lua:666, 669, 798` | `Spinal Cage` / `Infused Cerebrum` / `Worm Nest` (`entity name`) | **脊笼**（官方 DLC：`脊髓笼`） / **被灌注的大脑**（同） / **虫穴**（同） | DLC 源码（来源未固定）`cults/.../world-artifacts.lua:30, 53, 797`：脊骨拼成的胸笼护甲、半腐脑组织帽子、爬满蠕虫的厚重长袍 | 「脊笼」过度压缩；「被灌注的大脑」生硬被动腔；长袍叫「虫穴」极易误看成地图洞穴（1、2） | **脊骨牢笼** / **注能大脑** / **蠕虫巢袍**（备选：**脊柱骨笼** / **充能脑冠** / **虫巢长袍**） | 各 1 处 |
| **P1-46** | `mod-tome.lua:9135` | `d.steel` (`entity short_name`) | **矮人钢**（旧：`精钢`） | `core@624a67329f` `general/objects/2htridents.lua:70`：`deep-steel trident`（深钢三叉戟）使用 `short_name = "d.steel"`，与 18 处矮人钢装备撞键 | 紧凑短名把「深钢三叉戟」显示为「矮人钢」，与全名直接矛盾（2、4） | **⚠️ 运行时硬约束**：不可单改 `.lua`（会破坏 18 处矮人钢）；建议插件钩子按三叉戟底材覆写为 **深钢**，或记入 `items.tsv:44` 局限注记 | 涉及 `terminology/items.tsv:44` 及 `docs/runtime-key-collisions.md` |

---

### 3.4 怪物与 Boss（9 组）

| 编号 | 组件与行号 | 英文原文（`source_tag`） | 现行中文（旧官译） | 源码/机制实证 | 为何难以理解（类别） | 建议译名（首选 / 备选） | 联动影响范围 |
| --- | --- | --- | --- | --- | --- | --- | --- |
| **P1-47** | `mod-tome.lua:8474`、`tome-orcs.lua:7634` | `maulotaur` / `Metash the Maulotaur` (`entity name`) | **玛诺陶** / **玛诺陶梅塔什**（旧核心/官方 DLC 均同） | `core@624a67329f` `npcs/minotaur.lua:75`、DLC `orcs/.../town-kruk/npcs.lua:125`：持巨锤的米诺陶（`maul`+`minotaur`）；0578 已将 `whitehoof maulotaur` 改定为「巨锤白蹄」 | 纯音译丢掉「巨锤」特征，且与 `minotaur`（米诺陶）及 0578「巨锤白蹄」割裂（3、4） | **巨锤米诺陶** / **巨锤米诺陶梅塔什**（备选：**重锤米诺陶**） | 跨 3 文件约 3 处引用 |
| **P1-48** | `mod-tome.lua:8521`、`39065, 39739` | `naga myrmidon` / `naga nereid` (`entity name`) | **娜迦侍从** / **娜迦海卫**（同） | `core@624a67329f` `npcs/naga.lua:53`（高大强壮的重甲三叉戟精兵）；`murgol-lair/npcs.lua:143`（金发绿眼迷人水法女妖，邻近近战为 `naga tidewarden` 潮汐守卫） | 「侍从」像弱小仆役；把水系女妖译「海卫」误导为近战守卫且撞 `tidewarden`（1、2、4） | **娜迦精兵**（备选：**娜迦勇士**） / **娜迦海灵**（备选：**娜迦海仙**） | 3 处 |
| **P1-49** | `mod-tome.lua:40030, 40032` | `Chronolith Twin` / `Chronolith Clone` (`entity name`) | **双生琼纳里斯** / **克隆琼纳里斯**（同） | `core@624a67329f` `zones/temporal-rift/npcs.lua:138`：`subtype = "temporal"` 时空裂隙守关异界恐魔 Boss | 机械音译「琼纳里斯」抹杀 `Chrono-` 时空词根，像西幻普通人名（3） | **时空双生体** / **时空克隆体**（备选：**时石双生者** / **时石克隆体**） | 2 处 |
| **P1-50** | `mod-tome.lua:8130`、`8607` | `elven corruptor` / `orc corruptor` (`entity name`) | **精灵堕落者** / **兽人堕落者**（同） | `core@624a67329f` `elven-caster.lua:144`、`orc-rak-shor.lua:140`：使用腐化者枯萎法术的敌对施法者 | 职业红线明确保持 `Corruptor=腐化者`，这两处仍留「堕落者」割裂职业识别（4） | **精灵腐化者** / **兽人腐化者** | 含描述引用约 5 处 |
| **P1-51** | `mod-tome.lua:40512`、`tome-cults.lua:4474` | `thalore wilder` (`entity name`) | **自然精灵自然师**（旧核心/官方 DLC 均作 `精灵自然师`） | `core@624a67329f` `town-shatur/npcs.lua:72`、DLC `cults/.../test/npcs.lua`（跨组件共享键） | 重字病句「自然精灵自然师」，且 `Wilder` 大类译作「野性系」（1、4） | **自然精灵野性使**（备选：**自然精灵荒野行者**） | **跨组件共享键**：两文件须同步修改 |
| **P1-52** | `tome-orcs.lua:826`、`848` | `attack yeti` / `Sawtree` (`entity name`) | **雪人攻击者** / **锯树**（官方 DLC：同） | DLC 源码（来源未固定）`domestic-yeti.lua:82`（受训套铁刺爪的攻击型雪人，与宠物/守卫雪人并列）；`plant-add.lua:22`（链锯主题树怪） | 「雪人攻击者」易误读为「攻击雪人的人」；「锯树」易读成动词「伐木」（1） | **战雪人**（备选：**突击雪人**） / **链锯树**（备选：**锯刃树**） | 各 1 处 |
| **P1-53** | `tome-orcs.lua:968` | `sunwall vindicator` (`entity name`) | **太阳堡垒维护者**（官方 DLC：同） | DLC 源码（来源未固定）`sunwall-warrior.lua:133`：手持大型双手武器的凶悍太阳堡垒精锐战士 | 「维护者」像后勤维修/代码维护工，毫无重武精锐威慑力（1、2） | **太阳堡垒惩戒者**（备选：**太阳堡垒裁决者**） | 1 处 |
| **P1-54** | `tome-cults.lua:4451`（对比 `449, 609–614, 4450`） | `Kroltar the Scourge` (`entity name`) vs `scourge` (`entity subtype`) | **天灾巨龙库洛塔**（官方 DLC：同） vs 亚型与幼龙 **天谴**（官方 DLC：`鞭笞`） | DLC 源码（来源未固定）`scourged-pits/npcs.lua:61–62`：同实体 61 行亚型作「天谴」，62 行 Boss 名作「天灾巨龙」，同区名作「天灾之穴」 | 检视 Boss 当场显示「天灾巨龙库洛塔（龙 / 天谴）」，全区/全族命名当场分裂（4） | **二选一统一**：首选全族与地形亚型随副本名统一作 **天灾**（天灾龙幼仔/天灾巨龙/亚型天灾）；备选 Boss 改 **天谴巨龙库洛塔** | 涉及 `tome-cults.lua` 约 7 处（地形/龙亚型/3 种龙/Boss） |
| **P1-55** | `tome-cults.lua:4132, 4313`、`4520, 844` | `The One That Writes` / `That Which Teaches History` (`entity name`) | **写故事的东西** / **教历史的东西**（官方 DLC：`故事撰写者` / `历史教师`） | DLC 源码（来源未固定）`ft-horrors/npcs.lua:36`（触手改写现实的禁忌之书 Boss）；`town-kroshkkur/npcs.lua:127`（图书馆管理员） | 过度大白话严重跳戏，与同城「深渊之貌」「防御者」画风断裂，且前者原文无 story（1、4） | **执笔之物**（备选：**书写者**） / **授史之物**（备选：**传史之存**） | 各 2 处同键同步 |

---

### 3.5 地点与势力（5 组）

| 编号 | 组件与行号 | 英文原文（`source_tag`） | 现行中文（旧官译） | 源码/机制实证 | 为何难以理解（类别） | 建议译名（首选 / 备选） | 联动影响范围 |
| --- | --- | --- | --- | --- | --- | --- | --- |
| **P1-56** | `tome-cults.lua:4184` | `shortcut to chapter` (`entity name`) | **近路：到章节**（官方 DLC：同） | DLC 源码（来源未固定）`ft-illusory-castle/grids.lua:40`：虚幻城堡跳至目标章节的捷径书格 | 机翻残句，语序断裂（1） | **章节捷径**（备选：**章节近路**） | 1 处 |
| **P1-57** | `mod-tome.lua:40677` | `Sign` (`entity name`) | **标志**（旧：`标记`） | `core@624a67329f` `tutorial-combat-stats/grids.lua:97–101`：贴图 `signpost.png`，新手教程可读机制告示牌 | 「标志」过于抽象，新手在地图上看不出是可阅读的牌子，且割裂本体「告示牌」（1、4） | **告示牌**（备选：**路牌**） | 仅 1 处 `("Sign","entity name")` |
| **P1-58** | `mod-tome.lua:41027–41029` | `Westreach lake` / `Irondeep lake` / `Spellmurk lake` (`entity name`) | **维斯特瑞湖** / **艾恩迪普湖** / **斯拜尔莫克湖**（同） | `core@624a67329f` `wilderness/grids.lua:350–352`：世界地图三座语义透明的英语地理复合名湖泊 | 纯音译冗长难记，损失西方/深铁（邻近矮人）/魔浊（大爆炸污染）地理信息（3） | **西境湖** / **铁渊湖** / **魔浊湖**（备选：**西隅湖** / **深铁湖** / **晦魔湖**） | 3 处 |
| **P1-59** | `mod-tome.lua:40179/40487, 40521/40567, 40566, 40568–40570, 40349`（及 Cults `4483, 4544`） | `Death from Afar` / `Nature's Punch` / `Slice & Dice` / `Nature's Reach` / `A Million Cuts` / `Slash & Dash` / `Delver's Delights` (`entity name`) | **远方之死** / **自然的重击** / **切成碎块** / **自然的延伸** / **千刀万剐** / **冲锋与砍杀** / **挖掘者的快乐** | `core@624a67329f` `class/Trap.lua:113–126` 证实城镇悬停提示**只显示店铺名与 `<商店>`，不显示所售品类**；这些店分别是弓箭/锤/斧/弓/匕首/剑/工具店 | 新手村德斯与伊格城悬停一片抽象动词/短语，完全看不出卖什么装备，且 `Punch` 误导为拳套（1、2） | 保留趣味并补品类锚点，如 **远方之死（弓箭店）**、**自然重锤（锤店）**、**利斧碎骨（斧店）**、**自然远矢（弓箭店）**、**千刃匕首铺**、**疾斩剑铺**、**掘进者工具铺** | 共 10 处商店入口（`Nature's Punch` 跨 `tome`/`cults` 须同步） |
| **P1-60** | `mod-tome.lua:40219, 13395`；`38049` | `Shady Library` / `shady library` (`entity name`)；`Old Conclave Vault` (`_t`) | **幽暗图书馆 / 鬼祟的图书馆**；**古老的孔克雷夫宝库**（旧：`古老的孔克雷夫地下实验室`） | `core@624a67329f` `stores/basic.lua:553`（埃尔瓦拉售卖魔法大爆炸禁忌秘史的地下书店）；`conclave-vault/zone.lua:21` & `grids.lua`（手术台/培养槽/休眠舱地下研究设施） | 图书馆内外割裂且「幽暗/鬼祟」均偏义；孔克雷夫地下设施译「宝库」误导设定且撞 `Hidden Vault`（4、2） | 统一 **隐秘图书馆**（备选：**地下书库**）；**古老的孔克雷夫密库**（备选：回调 **古老的孔克雷夫地下实验室** / **地堡**） | 3 处（注意核对 `Old Conclave Vault` 入口/手札引用） |

---

### 3.6 成就与职业种族（3 组）

| 编号 | 组件与行号 | 英文原文（`source_tag`） | 现行中文（旧官译） | 源码/机制实证 | 为何难以理解（类别） | 建议译名（首选 / 备选） | 联动影响范围 |
| --- | --- | --- | --- | --- | --- | --- | --- |
| **P1-61** | `tome-orcs.lua:22` | `Make Him Squirm` (`achievement name`) | **榨干他**（官方 DLC：同） | DLC 源码（来源未固定）`orcs/.../achievements/special.lua:94`：耗光冒牌独角兽神裔纳克托什的充能后故意留他活着直到通关，看他惶恐煎熬（`squirm`） | 偏离 `squirm` 本义且在中文语境带明显不雅双关（1、2） | **让他坐立不安**（备选：**看他煎熬** / **让他如坐针毡**） | 1 处 |
| **P1-62** | `mod-tome.lua:2686`、`tome-possessors.lua:8` | `You know who's to blame (reprise)` / `Unneshasshhary Kryl'ty (Redux)` (`achievement name`) | **你知道谁才是罪人（重复）！** / **相爱相杀（重复）** | `core@624a67329f` `achievements/kills.lua:232`（另一条线击杀米歇尔，非重复杀大腐化者）；`possessors.lua:8–9`（另一对角色约翰杀艾琳） | `(reprise)`/`(Redux)` 硬译「（重复）」误导玩家以为要重复刷前一条成就或属于重复条目 bug（1、2） | **你知道谁才是罪人（重演）！** / **相爱相杀（重演）**（备选：**（其二）** / **（续）**） | 2 处 |
| **P1-63** | `tome-cults.lua:2584` | `The Worm That Devours` (`_t`) | **吞噬蠕虫**（官方 DLC：同） | DLC 源码（来源未固定）`cults/.../quests/start-cults.lua:20–24`：阻止正向避难所逼近、企图吞噬克诺什库尔的庞大腐化巨虫 | 在动宾任务列表里，「吞噬蠕虫」极易被主被动倒置读成「去吃掉一条蠕虫」（1、2） | **吞噬之虫**（备选：**吞噬巨虫**） | 1 处 |

---

## 四、P2 级：轻度可优化、拼接瑕疵或局部不统一（共 50 组）

### 4.1 技能与技能树（12 组）

1. **P2-01** `mod-tome.lua:28681`｜`Shock Hands` (`talent name`) → 现行 **闪电之触**（旧同）｜`core@624a67329f` `spells/enhancement.lua:113`｜与紧邻 `燃烧之手`/`霜冻之手` 割裂且像主动触摸技（4、2）｜建议：**雷电之手** / **闪电之手**。
2. **P2-02** `mod-tome.lua:30601`｜`Incendiary Ammunition` (`talent name`) → 现行 **燃烧弹药**（旧：`燃烧弹`）｜`core@624a67329f` `techniques/munitions.lua:75`｜同树为 `剧毒弹`/`穿甲弹` 且本树 5 处正文全称「燃烧弹」（4）｜建议：**燃烧弹**（若为避 Orcs `Incendiary Shell`，将后者标明炮弹）。
3. **P2-03** `mod-tome.lua:30098`｜`Bleeding Edge` (`talent name`) → 现行 **撕裂鞭笞**（旧同）｜`core@624a67329f` `battle-tactics.lua:57`｜近战武器流血降疗技，与「鞭笞」无关且丢失流血意象（2）｜建议：**血刃重伤** / **利刃割裂**。
4. **P2-04** `mod-tome.lua:22791`、`23849`、`23996`、`24430`｜`Empathic Hex` / `Blood Clot` / `Relentless` / `Self-Loathing` (`talent name`) → 现行 **转移邪术** / **血栓** / **鲜血渴望** / **自愤**（旧同）｜`core@624a67329f` `hexes.lua:99`（反噬而非转移）、`bloodstained.lua:21`（减流血伤害）、`cursed-form.lua:79`（四项控免而非吸血）、`self-hatred.lua:66`（生造词）｜建议：**反噬邪术** / **快速凝血** / **冷酷不屈** / **自我厌恶**。
5. **P2-05** `mod-tome.lua:26872`｜`Skirmisher` (`talent name`) → 现行 **散兵**（旧同）｜`core@624a67329f` `misc/races.lua:773`｜兽人肉搏种族 3 级被动，与游侠系职业 `Skirmisher`（散兵）撞名（4、2）｜建议：**百战悍卒** / **久经战阵**。
6. **P2-06** `mod-tome.lua:29549`、`30854`、`22729`｜`necrosis` / `superiority` / `sanguisuge` (`talent type`) → 现行 **坏死**（`talents.tsv:12` preferred） / **战术优化** / **水蛭**｜`core@624a67329f` `spells.lua:72`、`techniques.lua:85`、`corruptions.lua:21`｜病理/职场/动物实体直译偏离技能树抽象主题（1、5）｜建议：**凋亡（或死灵）** / **战场压制** / **汲血**。
7. **P2-07** `mod-tome.lua:23372`、`23824`、`26387`、`28578`、`28902`、`30052`｜`Toxic Death` / `Stone` / `Strike` / `Eldritch Infusion` / `Eye Beam` / `Coup de Grace` → 现行 **剧毒之死** / **石击** / **打击** / **秘法灌注** / **眼睛光束** / **致命一击！**｜`core@624a67329f`（分别为敌死传毒、暗影撞击、远程石拳、奥盾树割裂前缀、直译生硬、多余叹号）｜建议：**亡毒扩散** / **掷影猛撞** / **石拳打击** / **奥术灌注** / **眼部射线** / **终结一击**。
8. **P2-08** `mod-tome.lua:31085`、`31372`、`21521`｜`Second Wind` / `Roll With It` / `Sun Ray` (`talent name`) → 现行 **宁神之风** / **随波逐流** / **阳光烈焰**（均旧官译）｜`core@624a67329f` `warcries.lua`（回体力非风）、`uber/dex.lua`（顺势卸力非贬义从众）、`sun.lua`（纯光伤非火伤）｜*注：三者属资深玩家较熟悉的经典老译名，列 P2 供维护者权衡是否改动*｜建议：**重振体力** / **顺势卸力** / **日光射线**。
9. **P2-09** `tome-ashes-urhrok.lua:995`｜`Bind Demon` (`talent name`) → 现行 **恶魔结合**｜DLC 源码（来源未固定）`demonic-pact.lua:736`｜将恶魔种子绑定至装备槽，「结合」易生怪异联想（1）｜建议：**恶魔契缚** / **绑定恶魔**。
10. **P2-10** `tome-orcs.lua:5074, 5115, 5831, 5853, 5403`｜`Uncanny Reload` / `Trick Shot` / `gadgets` / `Molten Iron Blood` / `Life Support` → 现行 **神秘装填** / **魔术射击** / **工具** / **铁水血液** / **生命支持系统**｜DLC 源码（来源未固定）`gunner-training.lua`、`gunslinging.lua:167`（物理弹射非魔法）、`steam.lua`（正文称「装置」）、`thoughts-of-iron.lua`、`other.lua`｜建议：**妙手装填** / **花式弹射** / **战术装置** / **熔铁之血** / **维生系统**。
11. **P2-11** `tome-cults.lua:2740, 3078`｜`oblivion` (`talent type`) / `Reality Fracture` (`talent name`) → 现行 **毁灭** / **实境撕裂**（`talents.tsv:309`）｜DLC 源码（来源未固定）`demented.lua:45`、`rift.lua:24`｜「毁灭」过于泛化；「实境」系港台 VR 词与全库「现实」割裂（4）｜建议：**湮灭** / **现实撕裂**。
12. **P2-12** `tome-possessors.lua:220` & `terminology/talents.tsv:107`｜`Improved Form` → 现行 **身体改进**（同职业全称「躯体」，建议 **躯体强化**）；另术语库 `talents.tsv:107` `Ghoulish Leap` 仍留陈旧 **定向跳跃**（实装早已为 **食尸鬼跳跃**，建议顺手同步术语库）。

### 4.2 状态与伤害（8 组）

13. **P2-13** `mod-tome.lua:35460, 35463, 35465`｜`Entropy` (`+Entropy`/`-Entropy`) → 现行 **熵 / +熵 / -熵**｜`core@624a67329f` `magical.lua:3763`｜每回合关一项持续技，单字飘字抽象且混同 Cults 熵能（5、1）｜建议：**熵蚀**（`+熵蚀` / `-熵蚀`）。
14. **P2-14** `mod-tome.lua:7043`（及 `35067`）、`7112`、`7038`｜`blazing light` / `Blazing Light` / `flare light` / `impeding nature` → 现行 **光炽** / **炽焰之阵** / **闪光弹光** / **自然障碍**｜`core@624a67329f` `damage_types.lua:3065, 4176`、`magical.lua`｜倒装/含焰误导火系/叠字/像地形阻挡（1、2、5）｜建议：**炽光** / **炽光之阵** / **闪光照明** / **阻滞自然**。
15. **P2-15** `tome-cults.lua:254, 255, 258`｜`slowing / draining / obliterating void` (`damage type`) → 现行 **减速之虚 / 汲取之虚 / 湮灭之虚**（`combat.tsv:31–33`）｜DLC 源码（来源未固定）`cults/.../damage_types.lua:70`｜文言截断感强，与同文件 `voidburn`「虚空灼烧」割裂（5、4）｜建议：**减速虚空 / 汲取虚空 / 湮灭虚空**。
16. **P2-16** `mod-tome.lua:37565–37568`、`37556`｜`Sentinel` (`+Sentinel!`) / `Bullseye` (`_t`) → 现行 **哨兵** / **靶心**｜`core@624a67329f` `physical.lua:3871`（敌方被盯防施技失败减益）、`physical.lua`（自身攻速增益）｜敌减益像召唤物、自身增益像被标靶（2、1）｜建议：**哨兵盯防** / **正中靶心**。
17. **P2-17** `mod-tome.lua:36830`、`37288`、`37617`、`36081`｜`Scoured` / `Luminescence ` / `Crooked` / `Guarded` (`_t`) → 现行 **冲刷** / **冷光** / **扭曲** / **守护**｜`core@624a67329f`（酸蚀降三强度；反隐显形光；退化减命中强度撞 `Distortion`；近战偏斜撞 `Ward`）｜建议：**酸液蚀刷（或蚀弱）** / **微光显形** / **畸变退化** / **近战守御**。
18. **P2-18** `mod-tome.lua:36045`、`35103`｜`Halflings's Luck` / `Flawed Design` (`_t`) → 现行 **小不点的幸运** / **不完美设计**｜`core@624a67329f` `mental.lua:1690`（割裂种族名「半身人」）、`magical.lua`（直译生硬）｜建议：**半身人的幸运** / **设计缺陷**。
19. **P2-19** `mod-tome.lua:34934–34935`、`37024–37026`、`tome-orcs.lua:612`｜状态名与飘字/伤害名微分裂：`Power Overload`（力量超载）配 `+过载`；`Primal Attunement`（自然协调）配 `+原初`；`temporal ripples`（时空波纹）vs 状态「时空涟漪」（4）｜建议统一 **+超载**、**自然共鸣/+自然共鸣**、**时空涟漪**。
20. **P2-20** `tome-cults.lua:3751, 3754, 3756`、`tome-orcs.lua:6213`｜`Suspend` / `Celestial Acceleration` (`_t`) → 现行 **暂停** / **天体加速**｜DLC 源码（来源未固定）`cults/.../timed_effects.lua:1397`（移出时间流时停）、`orcs/.../other.lua`｜口语单薄 / 天文学腔（1、5）｜建议：**时间暂停** / **星界加速**。

### 4.3 物品与词缀（12 组）

21. **P2-21** `mod-tome.lua:12050`（对比 `12238`）｜`rod` (`entity subtype`) → 现行 **魔杖**（与 `wand` 子类完全撞名）｜`core@624a67329f` `objects/rods.lua:22`｜两类不同充能机制护符同显「护符 / 魔杖」（4）｜建议：`rod` 改 **权杖**（备选：**魔棒**），保留 `wand`=**魔杖**。
22. **P2-22** `mod-tome.lua:9772–9773, 10155–10156`｜` of the deep` / ` of the depths` (`entity name` / `keyword`) → 现行 **深渊之 / 深渊**｜`core@624a67329f` `egos/armor.lua:259`、`helm.lua:114`｜核心实用属性为**水下呼吸**与冰/酸抗，「深渊」易误解为恶魔暗影（2）｜建议：**深海之 / 深海**。
23. **P2-23** `mod-tome.lua:9931–9934`｜`supercharged ` / `overpowered ` (`entity name` / `keyword`) → 现行 **过载的** / **超载的**｜`core@624a67329f` `egos/charms.lua:81–177`｜护符两档提强词缀（1.3–1.5x vs 1.6–1.9x），中文「过载/超载」同义无法辨高低（2、4）｜建议：**增压的 / 超载的**（备选：**充盈的 / 过载的**）。
24. **P2-24** `mod-tome.lua:9840`、`9641, 10346, 10911`｜`noble's ` / `manaburning ` (`entity name`) → 现行 **贵族之** / **法力燃烧之**｜`core@624a67329f` `belt.lua:456`、`ammo.lua:523`｜源码为 `prefix=true` 却误用后缀字「之」，双词缀拼出连续两「之」（如「蓄能之贵族之粗制皮腰带」）（4）｜建议：**贵族的** / **法力燃烧的**（或 **燃魔的**）。
25. **P2-25** `mod-tome.lua:10373, 10357, 10507, 10444, 10529, 9798, 9981, 10625, 10679, 10735, 9762/10077`｜高频轻度生硬词缀群：`honing `（研磨的→**磨砺的**）、`creative `（创造力的→**巧思的**）、`mule's `（骡的→**驮骡的**）、`throat-seeking `（伤喉的→**封喉的**）、` of luminosity`（发光之→**辉光之**，不加光照）、`blurring `（模糊的→**朦胧的**）、`enveloping `（遮盖的→**护身的**）、` of purity`（纯洁之→**纯净之**）、` of shrapnel`（弹片之→**破片之**）、` of greater warding`（超级守护之→**高阶守护之**）、`radiant `（灿烂的→**光耀的**）。
26. **P2-26** `mod-tome.lua:10633–10634, 10071–10072, 10422–10423, 10131–10132/10295–10296`｜4 组轻度 keyword 不一致：`icy `（冰冻的/冰冷→统一 **寒冰的/寒冰**）、`storm `（暴风的/风暴→统一 **风暴的/风暴**）、`warden's `（时空守卫的/守卫→短名改 **时空守卫**）、`hardened `（硬化的/硬→短名改 **硬化**）。
27. **P2-27** `mod-tome.lua:13177`、`13363`、`37860`｜`Lightbringer's Wand`（光明使者之棒→**光明使者魔杖**，对齐 `wand`=魔杖）；`Lightning Catcher`（雷电接收器→**捕雷之链**，螺旋金属腰带）；`rough leather sling of flare`（闪光弹的粗制皮投石索→**闪光弹之粗制皮投石索**，对齐同组「之」）。
28. **P2-28** `tome-orcs.lua:1449, 7357`、`1524`、`1603`｜`Life Support Suit`（生命支持服→**维生战服**）；`S.H. Spear`（`BASE_STEAMGUN` 蒸汽枪译「S.H.长矛」易当近战长柄→**S.H.矛枪**）；`Golden Gun`（金枪易生不雅歧义→**黄金手枪**）。
29. **P2-29** `tome-orcs.lua:1474, 1482`（及 `1384`）｜`Steam Powered Boots` / `Anti-Gravity Boots` → 现行 **蒸汽动力鞋 / 反重力鞋**｜DLC 源码（来源未固定）说明正文自称「靴子」且同文件同类均用「靴」（4）｜建议：**蒸汽动力靴 / 反重力靴**。
30. **P2-30** `tome-orcs.lua:6769, 6767, 6598/6675/6806`｜工匠配件：`Silver Filigree`（银质花边→**银丝雕饰**，武器金属累丝非布蕾丝）、`Spike Attachment`（附着尖刺→**尖刺挂件**）、`Acid/Incendiary/Poison Groove`（酸液之槽/燃烧油槽/淬毒凹槽→统一 **酸液凹槽 / 燃烧凹槽 / 淬毒凹槽**）。
31. **P2-31** `tome-orcs.lua:1086`｜` of tinkering (#STATBONUS#)` → 现行 **工匠之(#STATBONUS#)**｜本体全部同类后缀在「之」后留空格，此处缺空格格式不统一（4）｜建议：**工匠之 (#STATBONUS#)**。
32. **P2-32** `tome-cults.lua:753, 807, 831`｜`Cut Drem Arm`（被切下来的德瑞姆手臂→**德瑞姆断臂**）、`Glowing Core`（光亮之核→**辉光之核**）、`Seeds of the Black Tree`（黑色树之种→**黑树之种**）。

### 4.4 怪物与 Boss（9 组）

33. **P2-33** `mod-tome.lua:9018`｜`spire dragon` (`entity name`) → 现行 **螺旋巨龙**（旧同）｜`core@624a67329f` `wild-drake.lua:47`｜描述强调满身尖刺与脊冠（`spire` 尖刺），旧译疑误看成 `spiral`（螺旋）（2）｜建议：**棘刺巨龙** / **尖刺巨龙**。
34. **P2-34** `mod-tome.lua:8243`｜`necrotic mass` (`entity name`) → 现行 **亡灵集合**（旧同）｜`core@624a67329f` `horror-undead.lua:47`｜腐烂蠕动肉团，「集合」偏数学/队列且割裂同库「肉团」（1、4）｜建议：**腐朽肉团** / **亡灵肉团**。
35. **P2-35** `mod-tome.lua:40471`｜`Temporal Defiler` (`entity name`) → 现行 **时空污秽魔**（旧同）｜`core@624a67329f` `town-point-zero/npcs.lua:204`｜细长金属利爪时空恐魔，非污秽腐臭怪（1、2）｜建议：**时空亵渎者**（同步 `40815` 等 3 处）。
36. **P2-36** `mod-tome.lua:37695, 37704`｜`Greater Mummy Lord` / `greater mummy` (`entity name`) → 现行 **巨型木乃伊领主 / 巨型木乃伊**（旧同）｜`core@624a67329f` `ancient-elven-ruins/npcs.lua:38`｜误将位阶词 `greater` 译作体型「巨型」，与全库「高阶/强化」割裂（2、4）｜建议：**高阶木乃伊领主 / 高阶木乃伊**。
37. **P2-37** `mod-tome.lua:8740, 8742, 8752`（及 `engine.lua:1595, 1598`、`mod-boot.lua:181, 184`）｜`degenerated skeleton warrior/archer`、`armoured skeleton warrior` → 现行 **退化骷髅… / 装甲骷髅战士**｜`core@624a67329f` `npcs/skeleton.lua:59`｜「退化」偏生物演化，「装甲」偏现代载具（1、2）｜建议：**残破骷髅战士/弓箭手**、**重甲骷髅战士**（跨 3 组件同键同步）。
38. **P2-38** `mod-tome.lua:39656`｜`Weirdling Beast` (`entity name`) → 现行 **异形触手**（`creatures.tsv:80`）｜`core@624a67329f` `shertul-fortress/npcs.lua:25`｜无头人形畸变怪兽而非单根触手（2）｜建议：**异形怪兽**（需同步 6 处引用与 `creatures.tsv:80`）。
39. **P2-39** `tome-orcs.lua:982`、`7440, 7443`｜`titan vile spewer`（泰坦呕吐魔→**泰坦腐秽喷吐者**，非恶魔且呼应 0582 `Retch`→喷吐）；`Amakthel's Mouth / Eye`（阿马克泰尔的嘴/的眼睛→**阿马克泰尔之口 / 之眼**，对齐紧邻 `7432` **阿马克泰尔之手**）。
40. **P2-40** `tome-cults.lua:534–565`｜巨蛆体内细胞系生物集群（`blob` 生物质团、`mastocytic feeder` 肥大胞吞噬者、`dendritic hemospinner` 树突胞织血者、`protosentient globula` 原知觉球体等）｜DLC 源码（来源未固定）`blobs.lua:66`｜生造简称「肥大胞/树突胞/浆胞」过度医学腔（5）｜建议：**细胞团**、**肥大细胞吞噬者**、**树突织血者**、**质浆破坏者**、**酸液消化者**、**初智原生球**。
41. **P2-41** `tome-cults.lua:4341`（及对话/成就 4 处）、`4530/849`｜`Malyu`（女性永恒精灵音译「马虑」极违和→**玛露** / **玛莉尤**）；`The Conjointed`（连体恐魔译「合体者」像机甲合体→**连体者**）；另顺手清理 `terminology/society.tsv:25` 与 `:19` 重复冲突的 `High Sun Paladin Aeryn` 旧行。

### 4.5 地点与势力（5 组）

42. **P2-42** `mod-tome.lua:13384`（及 `40216, 40306, 40489`）、`40344`、`tome-orcs.lua:1804–1805`｜商店名混用人物称谓与谐音梗：`Staff carver` 店内作 **制杖师**（谐音「智障师」）而门牌作 **法杖雕刻者**；钢铁议会 `Sword smith` 作 **铸剑师** 而相邻两店叫「制斧/制锤铁匠铺」；Orcs 两商店直译 **收集者**（4、1）｜建议统一为 **制杖铺（或法杖工坊）**、**制剑铁匠铺**、**奥术灵能商店 / 符文与纹身商店**。
43. **P2-43** `tome-orcs.lua:7328–7329`｜`primal tree` / `tall thick primal tree` → 现行 **远古树木 / 高大茂密的远古树木**｜DLC 源码（来源未固定）`primal-forest/grids.lua:65`｜同副本名「原始森林」、已定稿「原始树干」「晶化原始之根」均用「原始」（4）｜建议：**原始树木 / 高大茂密的原始树木**。
44. **P2-44** `tome-orcs.lua:7507`、`7325`｜`bottom of the mountain` / `bottom of forest` (`entity name`) → 现行 **山脚 / 森林的底部**｜DLC 源码（来源未固定）`sunwall-observatory/grids.lua:28`：`type = "void", does_block_move = true`（不可踏足深渊），译「山脚」易误以为可行走（1、2）｜建议：**山崖下方（或山下深渊）** / **林底深渊**。
45. **P2-45** `tome-cults.lua:275`｜`Things from above` (`faction name`) → 现行 **来自天上的某物**｜DLC 源码（来源未固定）`cults/data/factions.lua:27`｜复数阵营名被译成单数「某物」且阵营感弱（2、1）｜建议：**天外异物** / **天降之物**。
46. **P2-46** `mod-tome.lua:37726`、`17863`、`16124`、`38518`、`41094`、`tome-orcs.lua:7743`｜多处微分裂对齐：`Elven Ruins`（精灵废墟）/ 手札（古代精灵废墟）vs 入口「远古精灵遗迹」；`Ruined Dungeon` 手札（地城废墟）vs 地图「废弃地城」；`Training Dummy`（训练傀儡 vs 训练假人，且 `dummy` 子类作「傀儡」撞 `golem`）；`valley of the moon`（月之山谷 vs 月之谷）；`DESTRUCTICUS!`（多余引号「“毁灭号！”」→**毁灭号！**）。

### 4.6 成就与职业种族（4 组）

47. **P2-47** `tome-orcs.lua:3797`｜`Hunter, Quarry` (`_t` 任务标题) → 现行 **猎手与猎物**｜DLC 源码（来源未固定）`orcs/.../quests/quarry.lua:20–24`｜任务目标是潜入**蒸汽采石场（Steam Quarry）**炸毁蒸汽阀，英文双关 `Quarry`（猎物/采石场），现译丢失地点目标（1、2）｜建议：**狩猎采石场** / **猎袭采石场**。
48. **P2-48** `mod-tome.lua:2806`｜`Curse Lifter` (`achievement name`) → 现行 **诅咒超度者**（旧同）｜`core@624a67329f` `achievements/quests.lua:207`｜「超度」用于亡魂而非诅咒，且紧邻 `:208` 作「快速除咒」（1、4）｜建议：**除咒者** / **破咒者**。
49. **P2-49** `tome-orcs.lua:28`｜`Sufficiently Advanced Technology` (`achievement name`) → 现行 **高科技**｜DLC 源码（来源未固定）`orcs/.../achievements/special.lua:115`｜法师职业点满蒸汽工匠技能的成就，典出克拉克第三定律「足够先进的科技与魔法无异」，译「高科技」丢失笑点且出戏（1、2）｜建议：**足够先进的科技** / **科技即魔法**。
50. **P2-50** `mod-tome.lua:2840`｜`Orbituary` (`achievement name`) → 现行 **轨道学者**（旧同）｜`core@624a67329f` `achievements/quests.lua:298`｜稳住次元浮岛轨道，英文系 `Orbit`+`Obituary` 混成词，并无「学者」身份（1、2）｜建议：**定轨者** / **轨道守护者**。

---

## 五、已裁决专名复议备注（供参考，与主清单严格隔离）

以下 2 组已在 2026-12-04 维护批次 `0581`（`evidence/quality/ego-names-20261204.md`）中由维护者明确裁决保留，**未计入上述主清单**；仅因本次全量词缀拼接排查中观察到清晰的一致性新证据，单列于此供维护者酌情参考：

1. **`short ` / `short`（`mod-tome.lua:10753–10754`，`egos/staves.lua:491`）**
   - **现行与原裁决**：**短的 / 短**（0581 在将紧邻 `magewarrior's short ` 定稿为「魔战士短柄的 / 魔战士短柄」时，保留独立 `short ` 为「短的 / 短」）。
   - **复议新证据**：经查固定源码 `egos/staves.lua:489–511`，该词缀同样是让双手长法杖变为单手双持短杖的核心机制词缀，且 `("short ", "entity name")` 与 `("short", "entity keyword")` 全库各仅此 1 处（无共享键外溢）。当前双词缀拼接出「破抗之短的榆木法杖」「短的破抗之榆木法杖」与短名「榆木, 短」，若统一为 **短柄的 / 短柄**，既与「魔战士短柄的 / 魔战士短柄」体例完全一致，又不重名，且一眼能辨单手短杖功能。
2. **`guide`（`mod-tome.lua:10270`，`egos/lite.lua:194` `entity keyword`）**
   - **现行与原裁决**：**向导**（0581 将 4 处 `dreamer's ` 全名统一为「织梦的」，因灯笼源码 keyword 字面为 `guide`，保留了「向导」）。
   - **复议新证据**：经查全库 `("guide", "entity keyword")` 仅此 1 处；该词缀（`lite.lua:192–204`）属性为精神豁免、精神强度、精神暴击，与「向导」毫无关联（旧官译当年亦按全名译作「梦想家」）。当前「织梦的黄铜灯笼」的短名显示「黄铜, 向导」，而靴子/灵晶/长袍的同词缀短名均为「织梦」。若未来再做 ego 清理，可考虑统一为 **织梦**。

*(其余 18 条 `reject` 红线、`handoff.md` 经典回调名以及 `0578–0583` 全部定稿项经逐一核验，均无强机制误导新证据，全部尊重维持。)*

---

## 六、建议的分批修订实施路线（供维护者批示）

若维护者批准基于本报告开展后续译文维护，建议按「风险隔离 + 联动清晰」切分为 4 个有界批次（遵循现行 T2 双盲审与 17 项完整门禁流程）：

1. **第一批（核心战斗状态与技能 P0 止血，零运行时冲突）**：
   - 优先修复极性反转状态（`P0-09`–`P0-15`、`P0-17`）与核心错位技能（`P0-02`–`P0-05`），共约 25–35 条译文，玩家战斗直觉改善最立竿见影。
2. **第二批（核心装备词缀与经典神器 P0/P1）**：
   - 修复 `P0-21`–`P0-22`、`P0-25`–`P0-27` 及 `P1-35`–`P1-42` 核心词缀，并配套 LuaJIT 拼接抽检（参照 `0581` 经验）。
3. **第三批（DLC 专名、怪物、地形与成就集中清理）**：
   - 集中处理 `tome-orcs.lua`（`P0-06`, `P0-16`, `P0-18`–`P0-20`, `P0-23`–`P0-24`, `P0-28`, `P0-32`, `P0-34`）、`tome-cults.lua`（`P0-07`–`P0-08`, `P0-30`, `P0-33`, `P1-54`–`P1-56`）、`tome-ashes-urhrok.lua`（`P0-29`, `P1-17`）及 `tome-possessors.lua`（`P0-01`, `P0-35`），一并清理 `crack in spacetime`（`P0-31`）与 3 处陈旧术语库行（`talents.tsv:107, 154`、`society.tsv:25`）。
4. **第四批（插件代码级共享键专项，单独立项）**：
   - 评估是否为 `("Cloak", "_t")`（`P1-22`）与 `("d.steel", "entity short_name")`（`P1-46`）在 `tome4-chn-mod` 中参照 `light` 子类型（`4dd38b0`）增加上下文局部覆写钩子。

---

## 七、官方 DLC 原译核校与社区改动影响五档分级（2026-12-09 补校）

初稿仅比对了核心固定 commit 的 `data/locales/zh_hans.lua`，漏查本地三大官方 DLC 源码树自带的官方简中文件（来源未固定）：
- `/workspace/tome4-dlcs/ashes-urhrok/tome-ashes-urhrok/data/locales/zh_hans.lua`
- `/workspace/tome4-dlcs/orcs/tome-orcs/data/locales/zh_hans.lua`（3,345 独立键）
- `/workspace/tome4-dlcs/cults/tome-cults/data/locales/zh_hans.lua`（1,755 独立键）

经 LuaJIT 全量核对，报告中涉及三大官方 DLC 的 P0/P1/P2 条目中，**绝大多数（50+ 处）实际上直接沿用自官方 DLC 多年原译**（并非无社区包袱的新译）；同时揪出 **11 组本仓库改离官方 DLC 原译后反而更生僻、拗口或制造割裂的退化项**。

### 7.1 偏离官方 DLC 原译的 11 组退化/差异对照

| 报告编号 | 组件 | 英文原文 | 官方 DLC `zh_hans.lua` | 当前译文 | 退化评估与建议 |
| --- | --- | --- | --- | --- | --- |
| **P1-55** | Cults | `The One That Writes` / `That Which Teaches History` | **故事撰写者 / 历史教师** | 写故事的东西 / 教历史的东西 | 明显退化为低幼口语；建议直接回调或微调为「执笔存在 / 授史存在」。 |
| **P1-44** | Cults | `Rags of the Sanctuary` / `rags` | **庇护所布衣 / 布衣** | 庇护所敝衣 / 敝衣 | 「敝衣」生僻；官方「布衣」更自然，建议回调。 |
| **P1-45** | Cults | `Spinal Cage` | **脊髓笼** | 脊笼 | 过度缩略成生造词；建议回调「脊髓笼」或「脊椎骨笼」。 |
| **P1-51** | Core & Cults | `thalore wilder` | **精灵自然师** | 自然精灵自然师 | 叠词病句；建议改「自然精灵荒野行者」或回调避免叠词。 |
| **P0-08** | Cults | `Pierce the Veil` | **刺破境界线** | 刺破境界 | 删去「线」字变成修仙词；建议改「刺穿帷幕」或回调「刺破境界线」。 |
| **P0-07** | Cults | `chronophage` | **耗竭** | 噬宙 | 官方丢失时间意象、现译易误读为吞噬宇宙；建议改「噬时」。 |
| **P0-24** | Orcs | `Payload` / `Steamgun: Payload` | **荷载 / 蒸汽枪：荷载** | 有效载荷 / 蒸汽枪：有效载荷 | 现译加重航天术语味；官方「荷载」亦偏抽象，建议评估「高爆弹头」或回调。 |
| **P2-20** | Cults | `Suspend` | **窃命凝固** | 暂停 | 现译过于口语单薄；建议改「时流停滞」或参考官方原译。 |
| **P2-40** | Cults | `mastocytic feeder` / `dendritic hemospinner` / `protosentient globula` | **饲育者肥大细胞 / 树突血细胞 / 原生球状细胞** | 肥大胞吞噬者 / 树突胞织血者 / 原知觉球体 | 现译生造简称「肥大胞/树突胞」，反不如官方清晰；建议恢复完整「细胞」称谓。 |
| **P2-41** | Cults | `Malyu` | **马吕乌** | 马虑 | 现译「马虑」极违和；建议改「玛露 / 玛莉尤」或回调「马吕乌」。 |
| **P2-47** | Orcs | `Hunter, Quarry` | **石匠与猎人** | 猎手与猎物 | 均未同时传达“猎杀+蒸汽采石场”双关；可改「狩猎采石场」。 |

*(另：`P0-06` `Forced Gestalt` 官方「强力格式塔」/现译「强制格式塔」；`P1-54` `scourge` 亚型官方「鞭笞」/现译「天谴」，与 Boss「天灾巨龙库洛塔」分裂；`P1-29` `-Devoured` 官方原错作「-烈焰」，本仓库已改为「-吞噬」。)*

---

### 7.2 维护者裁决后的改动影响分级（执行前以此表为准）

结合仓库 `0571–0575` 回调社区经典译名的维护经验，以及 **2026-12-09 维护者明确裁决（「状态增益/减益与战斗飘字不处理」）**，现将全报告条目重新收敛为以下档位：

#### 已裁决免改：状态增益/减益极性与战斗飘字（**全部跳过，不作任何改动**）
- **P0 状态/飘字**：`P0-09` `Expose Weakness`、`P0-10` `Punctured Armour`、`P0-11` `Brutalized`、`P0-13` `Faded`、`P0-14` `Haunted`、`P0-15` `Receptive Mind`、`P0-17` `Shocked`（注：`P0-12` `Hit Penalty`「命中惩罚→双手惩罚」系常驻被动面板退化而非飘字问题，暂留 A 档供确认，若所有状态一并跳过也可移出）。
- **P1/P2 状态/飘字**：`P1-22` `Cloak`/`+Cloak`/`-Cloak`、`P1-23` `Counterstrike`、`P1-24` `Dazzled`/`Immobilized`、`P1-25` `Fumble`、`P1-26` `Surging mana`、`P1-27` `Wet`、`P1-28` `Exposed`/`Startled`、`P1-29` `+Devoured`/`-Devoured`/`Suffered`、`P1-32`–`P1-34` 状态项、`P2-19`、`P2-20` `Suspend`/`Celestial Acceleration`。

#### A 档：退化回调 & 已授权红线漏网（**最高优先，零阻力/负摩擦**）
改完即回归社区共识或修正近期改坏项（已剔除状态/飘字项）：
- **核心**：
  - `P1-07` `Over Mind`：回调旧官译 **具象之弧：支配**（`0573` 遗漏）
  - `P1-08` `Mana Gale`：避撞红线 `符文：法力风暴`，回调 **魔法风暴**（或 **法力狂风**）
  - `P1-10` `Splatter Sigils`：正文已作咒印，避撞红线 `Taint=污印`，改 **溅射咒印**
  - `P1-05` `Resolve`：收口实装「抗逆决意」与术语库「坚定意志」内部不一致
  - `P1-51` `thalore wilder`：消除近期改出的叠词病句「自然精灵自然师」
  - *(待确认)* `P0-12` `Hit Penalty`：旧官译 **双手惩罚** 退化为「命中惩罚」（若所有状态条目一并免改则跳过）
- **DLC**：
  - `P0-28` `gunslinger's ` / `gunslinger`：落实已授权红线 **枪手的 / 枪手**（不碰敌对 NPC「快枪手」）
  - `P1-55` `The One That Writes` / `That Which Teaches History`：回调官方 DLC **故事撰写者 / 历史教师**
  - `P1-44` `Rags of the Sanctuary` / `rags`：回调官方 DLC **庇护所布衣 / 布衣**
  - `P1-45` `Spinal Cage`：回调官方 DLC **脊髓笼**
  - `P0-08` `Pierce the Veil`：官方 DLC「刺破境界线」被删字成「刺破境界」，建议改 **刺穿帷幕** 或回调 **刺破境界线**
  - `P0-07` `chronophage`：现译「噬宙」偏离官方「耗竭」且易误读吞噬宇宙，建议 **噬时**
  - `P2-40` 巨蛆细胞系生物：恢复完整「细胞」称谓（消除生造简称「肥大胞/树突胞」）
  - `P2-41` `Malyu`：现译「马虑」极违和，建议改 **玛露 / 玛莉尤** 或回调官方 **马吕乌**（顺手清理 `terminology/society.tsv:25` 重复行与 `talents.tsv:107, 154` 陈旧行）

#### B 档：客观错译 / 同屏致命撞名 / 机翻残句（**低社区包袱，建议修复**）
虽多源自旧官译或 DLC 原译，但属显性错译、同屏撞名或语法残句，社区极少拿错译当黑话（已剔除全部状态/飘字项）：
- **核心**：
  - `P0-02` `Epoch`（技能）：误套无关 Boss 人名「亚伯契」→ **纪元更迭**
  - `P0-31` `crack in spacetime`（实心墙）：与同图传送门 `Temporal Rift` 撞名「时空裂隙」→ **时空裂缝**（保留传送门名）
  - `P1-57` `Sign`（新手教程告示牌）：「标志」→ **告示牌**
- **DLC**：
  - `P0-01` `Possess`（支配者）：保留 `Assume Form=附身`，仅 `Possess` 改 **夺躯** 解同技能树撞名
  - `P0-33` `slimy_godfeaster` 组地形：误把 `slimy` 译怪物名「史莱姆噬神者墙/门」→ **黏液噬神者墙/门**
  - `P0-32` `giant mole hull`：载具误译「巨大的鼹鼠外壳」→ **巨型掘地机船体**
  - `P0-30` `The Sightless Acolyte`：「盲目的侍僧」→ **无目侍僧**
  - `P0-34` `Imp'ing Away`：「飞走的小鬼」（语义反转）→ **一炮轰飞小鬼**
  - `P0-35` `Bill Kill!`：语法残缺「比尔杀死！」→ **比尔反杀！**
  - `P1-56` `shortcut to chapter`：机翻残句「近路：到章节」→ **章节捷径**

#### C 档：中度灰色地带（**有一定旧译认知，需维护者逐条拍板**）
- **核心**：`P0-03` `Repel`（无所畏惧）、`P0-04` `Vault`（撑杆跳）、`P0-05` `Flee the Sun`（阴走）、`P0-26` `of deeplife / of grasping`（深渊生命之/抓握之）、`P1-50` `elven/orc corruptor`（堕落者 vs 职业名腐化者）、`P1-58` 三湖音译、`P1-59` 商店牌名。
- **DLC**：`P0-24` `Payload`（有效载荷 vs 官方「荷载」）、`P0-29` `wretch titan`（腐化泰坦）、`P1-52` `attack yeti / Sawtree`、`P1-53` `sunwall vindicator`、`P1-54` `scourge` 亚型、`P1-61` `Make Him Squirm`、`P1-63` `The Worm That Devours`。

#### D 档：高社区包袱区（**官方沿用多年 / 高频攻略黑话，建议默认保留不动**）
- **核心觉醒技与高频技能**：`P1-06` `Irresistible Sun`（**无御之日**）、`P1-13` `Contingency`（**意外术**）、`P1-15` `Brain Storm`（**头脑风暴**）、`P1-11` `Cleave`（**分裂攻击**）、`P1-04` `Chronomancy`（**时空**）。
- **核心经典神器、老怪与高频挑装词缀**：`P0-21` `Coral Spray`（**云雾珊瑚**）、`P0-22` `Great Caller`（**伟大的召唤师**）、`P1-49` `Chronolith Twin`（**双生琼纳里斯**）、`P1-47` `maulotaur`（**玛诺陶**）、`P1-48` `naga myrmidon/nereid`（**娜迦侍从/海卫**）、`P1-60` `Old Conclave Vault`（**古老的孔克雷夫宝库**）；以及 `P0-25`（**魔术之/祈祷之**）、`P0-27`（**健忘之/感觉之/侥幸的**）、`P1-36`（**分解之**）、`P1-37`（**通彻之**）、`P1-38`（**忍耐之**）、`P1-40`（**光彩夺目的**）。
- **DLC 官方长期高频名**：`P0-06` `gestalt`（**格式塔**）、`P0-16` `occult`（**玄机**）、`P0-18` `Rogue's Gallery`（**盗贼画廊**）、`P0-19` `The Long-Arm`（**长手**）、`P0-20` `Nimbus of Enlightenment`（**启蒙灵气**）、`P0-23` `Brain Cap/Flare`（**脑帽/脑耀**）、`P1-18/19/20` 蒸汽/异教常用职业技能名。

#### E 档：运行时共享键代码级项（**不可仅改 `.lua`，需单独在 `tome4-chn-mod` 评估**）
- `P1-46` `("d.steel", "entity short_name")`（深钢三叉戟与 18 处矮人钢装备撞键；`P1-22` `Cloak` 已按状态/飘字裁决免改）。

> **精简执行建议**：剔除全部状态/飘字项与高包袱 D 档后，真正高价值且零摩擦的仅剩 **A 档（13 组）+ B 档（10 组）** 共 **23 组**（`P0-12` 视是否一并跳过状态项决定）。只需 1 个紧凑的 T2 维护批即可全部收口。
