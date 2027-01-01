# 出生描述（`birth`）、成就（`achievements`）与开场/教程/解锁文本（`texts`）质量审核与修订记录（2027-01-01）

以 `master @ 820e76709` 为基线，对全库出生描述（`birth`）、成就（`achievements`）及开场/信件/教程/解锁弹窗文本（`texts`）共 **870** 条条目执行 4 路并行只读审校（`BA1`–`BA4`）。

4 路审核产出 **86** 条 `POLISH`（`accuracy` 13 条、`fluency` 2 条、`formatting` 71 条），其余 **784** 条 `KEEP` 保持原样；结合跨分路与批外相邻短条目联动统筹，另追加 **3** 条批准的联动修订（`tome-ashes-urhrok.lua:1882` 同步消除职业 `Doomed`「末日使者」撞名、`mod-tome.lua:2671` 与 `tome-ashes-urhrok.lua:5` 对齐紧邻成就的数字/英文半角空格），合计精准落地 **89** 条译文修订（`mod-tome.lua` 69 条、`tome-ashes-urhrok.lua` 7 条、`tome-cults.lua` 5 条、`tome-orcs.lua` 8 条）。全部现译与修订文本均通过 S2.4 `reject` 红线（0 命中）及全库 11 组件共享运行键核查（0 冲突）。

- **基线提交**：`master @ 820e76709`
- **源码核验锚点**：
  - 核心与引擎组件（`mod-tome.lua` 69 处；`engine.lua` 6 条参审、0 处改动）：固定提交 **`t-engine4 @ 624a67329`**（`624a67329fe2ad440c5b344785a9c73fcf22ae63`）
  - 三大官方 DLC（`tome-ashes-urhrok.lua` 7 处、`tome-cults.lua` 5 处、`tome-orcs.lua` 8 处）：核验 `/workspace/tome4-dlcs` 中的 GPL v3 公开源码（**注：DLC 源码提交未固定**）
  - 独立职业扩展（`tome-possessors.lua` 共 9 条参审、0 处改动）：无公开固定源码，结合全文件上下文与 `terminology/*.tsv` 审校

## 四路与联动统计

| 分路 | 范围 | 候选 | 机制准确 | 流畅度 | 排版格式 | 落地 | KEEP | S2.4 命中 | 键冲突 |
| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| BA1 | 核心出生描述前段（`mod-tome.lua:2875–3252`，`birth/classes` 与难度） | 189 | 1 | 0 | 5 | 6 | 183 | 0 | 0 |
| BA2 | 出生描述后段与 DLC/扩展（`mod-tome`、`ashes`、`cults`、`orcs`、`possessors`） | 189 | 5 | 0 | 4 | 9 | 180 | 0 | 0 |
| BA3 | 成就专题（`engine`、`mod-tome`、`ashes`、`cults`、`orcs`、`possessors`） | 268 | 4 | 2 | 57 | 63 | 205 | 0 | 0 |
| BA4 | 开场白/信件/教程/解锁文本（`mod-tome`、`ashes`、`cults`、`orcs`） | 224 | 3 | 0 | 5 | 8 | 216 | 0 | 0 |
| 联动补充 | `tome-ashes-urhrok.lua:1882`（同步 `BA2-116`）、`mod-tome.lua:2671`、`tome-ashes-urhrok.lua:5` | — | 1 | 0 | 2 | 3 | — | 0 | 0 |
| **合计** | **全量 870 条审校 + 3 条批外联动（4 文件落地）** | **870** | **14** | **2** | **73** | **89** | **784** | **0** | **0** |

> 按文件分布：`mod-tome.lua` **69** 条（`BA1` 6 + `BA2` 4 + `BA3` 55 + `BA4` 3 + 联动 `:2671` 1）、`tome-ashes-urhrok.lua` **7** 条（`BA2` 1 + `BA3` 2 + `BA4` 2 + 联动 `:5`, `:1882` 2）、`tome-cults.lua` **5** 条（`BA2` 1 + `BA3` 1 + `BA4` 3）、`tome-orcs.lua` **8** 条（`BA2` 3 + `BA3` 5）。

## 跨分路统筹与共享运行键同步

| 统筹项 | 覆盖位置 | 最终决策与依据 |
| --- | --- | --- |
| 跨组件共享运行键同步（`Undead are humanoids ...`） | `mod-tome.lua:3693`（`BA2-061`）、`tome-orcs.lua:169`（`BA2-158`） | 全库 11 组件仅此 2 处共享 `("Undead are humanoids (Humans, Elves, Dwarves, ...) that have been brought back to life by the corruption of dark magics.", "_t")`，双处同步修改为 `不死族是被黑暗魔法复活的人形生物（人类、精灵、矮人……）。`，确保跨组件 0 冲突。其余 87 条落地修订在全库 11 组件中均为唯一运行键。 |
| 联动 1（消除 `Doomed`「末日使者」撞名） | `tome-ashes-urhrok.lua:61`（`BA2-116`）、`tome-ashes-urhrok.lua:1882`（批外联动） | `BA2-116` 与魔化精灵解锁弹窗 `unlock-race_doomelf.lua` 首句均将普通名词 `harbingers of doom` 译为与职业 `Doomed` 撞名的「末日使者」；联动将 `:1882` 首句 `改造成了末日使者。` 改为 `改造成了末日的先驱。`，其余段落与末尾 `\n` 原样保留。 |
| 联动 2（对齐相邻短成就空格排版） | `mod-tome.lua:2671`（紧邻 `BA3-078` `:2673`）、`tome-ashes-urhrok.lua:5`（紧邻 `BA3-195/196` `:7,:9`） | 两处短成就因预筛长度未入 `BA3.json`，落地时一并对齐：`吃掉20个BOSS。` → `吃掉 20 个 BOSS。`，`杀死1000个恶魔。` → `杀死 1000 个恶魔。`；两者均为全库唯一运行键。 |

## 89 处变更分类清单

核心源码路径相对于 `game/modules/tome/`；DLC 源码路径相对于 `/workspace/tome4-dlcs` 下各组件目录（提交未固定）。

### 机制准确与专名/实装纠偏（14 条：13 条 `POLISH` + 1 条联动）

| ID | `file:line` | 修订要点 | 源码锚点 |
| --- | --- | --- | --- |
| BA1-009 | `mod-tome.lua:2890` | 升级即时弹出的大字横幅由将来时「你将学会技能树：」修正为完成态「你学会了技能树：」，匹配升级回调已当场习得该技能树的实际行为；保留 `#GOLD#`/`#LIGHT_BLUE#%s`。 | `data/birth/classes/adventurer.lua:141–165` |
| BA2-013 | `mod-tome.lua:3267` | 冒险模式死亡机制纠偏：将陈旧遗留描述「可在本层起点复活」简洁纠偏为「死亡后可通过艾德隆位面复活」，并将等级列表半角逗号规范为中文顿号 `1、2、5、7、14、24、35`。 | `data/birth/descriptors.lua:349`、`class/Actor.lua:4064–4073`、`dialogs/DeathDialog.lua:173–250`、`data/zones/eidolon-plane/zone.lua:115–172` |
| BA2-116 | `tome-ashes-urhrok.lua:61` | 将魔化精灵背景中的普通名词 `harbingers of doom` 由与职业 `Doomed` 撞名的「末日使者」改为「末日的先驱」。 | `ashes-urhrok/tome-ashes-urhrok/data/birth/doomelf.lua:28` |
| 联动 1 | `tome-ashes-urhrok.lua:1882` | 与 `BA2-116` 同步，将魔化精灵解锁弹窗首句 `改造成了末日使者。` 改为 `改造成了末日的先驱。`，其余段落、颜色标记及末尾 `\n` 原样保留。 | `ashes-urhrok/tome-ashes-urhrok/overload/data/texts/unlock-race_doomelf.lua` |
| BA2-135 | `tome-cults.lua:109` | 克罗格种族技能 `#GOLD#自然之怒#WHITE#` 实装仅施加 `EFF_STUNNED`（震慑），不存在 `daze`（眩晕），删去上游残留虚标的 `/眩晕`。 | `cults/tome-cults/data/birth/krog.lua:31`、`data/talents/misc/races.lua:191–211`、`data/timed_effects.lua:1938–1959` |
| BA2-149 | `tome-orcs.lua:104` | 将歼灭者出生描述中的「重型武器」对齐 `terminology/talents.tsv:96` 及实装技能树名「重装武器」。 | `orcs/tome-orcs/data/birth/classes/tinker.lua:264–292`、`data/talents/steam/heavy-weapons.lua` |
| BA2-184 | `tome-orcs.lua:280` | 将余烬怒火战役简介中的 `steam powered armours` 由泛化译法「蒸汽护甲」对齐 `terminology/talents.tsv:320` 与配方/实体名「蒸汽动力装甲」。 | `orcs/tome-orcs/data/birth/worlds.lua:50`、`data/tinkers/mechanical.lua:21, 104` |
| BA3-142 | `mod-tome.lua:2779` | 巅峰双巫师零关门成就需双巫师全灭后才结算发放，将「与两名巫师交战」纠偏为「击败两名巫师」，与相邻 `BA3-143`–`BA3-146` 一致。 | `data/quests/high-peak.lua:51–96` |
| BA3-214 | `tome-cults.lua:15` | 神秘的出口成就 `glyph sequences` 由易与刻印 `Rune` 混淆的「符文序列」对齐组件通用译名「符号序列」，顺补数字 `5` 空格。 | `cults/tome-cults/data/achievements/all.lua:147–160`、`overload/mod/class/CultsDLC.lua:602–615` |
| BA3-240 | `tome-orcs.lua:27` | 原始森林未腐化 `treants` 由「任何一名未腐化的树精」纠偏为实装实体名「任何一棵未腐化的树人」，避免与允许击杀的「晶化树精」（`crystalbark`）混淆。 | `orcs/tome-orcs/data/zones/primal-forest/npcs.lua:25–36, 115–120` |
| BA3-242 | `tome-orcs.lua:29` | 成就条件判定大类 `descriptor.class == "Mage"`，将「任意法师职业」对齐 `terminology/classes.tsv:6` 规范大类译名「任意法师系职业」，顺补数字 `5` 空格。 | `orcs/tome-orcs/data/talents/steam/steam.lua:201–208` |
| BA4-026 | `mod-tome.lua:32462` | 新手教程物品说明消除分号导致的主语辖域歧义，改为「纹身源于自然之力，符文则使用魔法；两者刻印后都可以无限次使用。」，保留末尾 `\n`。 | `data/texts/tutorial/objects.lua`、`data/talents/misc/inscriptions.lua` |
| BA4-178 | `tome-ashes-urhrok.lua:1821` | 纠偏上游复制粘贴笔误 `Corruptor (Demonologist)`：将解锁标题由「新职业：#LIGHT_GREEN#腐化者（恶魔使者）」修正为「新职业：#LIGHT_GREEN#恶魔使者（堕落系）」，无末尾 `\n`。 | `ashes-urhrok/tome-ashes-urhrok/overload/data/texts/unlock-corrupter_demonologist.lua`、`data/birth/corrupted.lua:22, 111`、`superload/mod/class/Game.lua:22` |
| BA4-179 | `tome-ashes-urhrok.lua:1822` | 纠偏上游复制粘贴残留的两处 `Corruptors`：将定位误述由「腐化者是使用魔法的远程施法者。」与「腐化者使用“活力值”……」修正为「恶魔使者是结合腐化魔法与盾牌战技的近战战士。」与「恶魔使者使用活力值……」，保留全部颜色标记与末尾 `\n`。 | `ashes-urhrok/tome-ashes-urhrok/overload/data/texts/unlock-corrupter_demonologist.lua`、`data/birth/corrupted.lua:111–139` |

### 流畅度与术语统一（2 条 `POLISH`）

| ID | `file:line` | 修订要点 | 源码锚点 |
| --- | --- | --- | --- |
| BA3-071 | `mod-tome.lua:2657` | `humanoids` 由「人形怪物」对齐 `terminology/creatures.tsv:10` 及收割者解锁文本「人形生物」，顺补数字 `1000` 两侧半角空格。 | `data/achievements/kills.lua:77–89` |
| BA3-261 | `tome-orcs.lua:57` | 最终首领 `Sher'tul Priest` 孤例译法「夏·图尔牧师」统一为实体名、对话与任务日志通用译名「夏·图尔祭司」。 | `orcs/tome-orcs/data/achievements/story.lua:53–57`、`data/quests/amakthel.lua` |

### 排版格式与共享键同步（73 条：71 条 `POLISH` + 2 条联动）

| 组件 | 落地条数 | 修订要点与覆盖行号 |
| --- | ---: | --- |
| `mod-tome.lua` | 64 | **出生描述（`BA1` 5 条 + `BA2` 3 条）**：中文与数字间补半角空格（`BA1-004`–`006` `:2884–2886`、`BA2-057` `:3673`）；直角引号 `「导引」` → `“导引”`（`BA1-121` `:3136`）；单字符省略号 `…` → `……`（`BA1-142` `:3179`、`BA2-061` `:3693` 兼改括号内逗号为顿号并与 `BA2-158` 跨组件同步）；去除零宽 `#{normal}#` 后冗余空格（`BA2-038` `:3484`）。<br>**成就描述（`BA3` 53 条 + 联动 `:2671` 1 条）**：补齐中文与阿拉伯数字及 `BOSS`/`ToME`/`ToME4` 间的半角空格——竞技场 5 条（`:2535, 2537, 2539, 2541, 2547`）、无尽地下城 15 条（`:2597, 2599, 2601, 2603, 2605, 2607, 2609, 2611, 2613, 2615, 2617, 2619, 2621, 2623, 2625`）、金币积累 3 条（`:2633, 2635, 2637`）、击杀成就 10 条含联动 `:2671`（`:2643, 2647, 2653, 2655, 2659, 2671, 2673, 2677, 2691, 2695`）、文献收集 3 条（`:2701, 2703, 2705`）、角色等级与死后杀首领 7 条（`:2711, 2713, 2715, 2717, 2719, 2727, 2729`）、教程与主线通关 8 条（`:2739, 2761, 2763, 2767, 2769, 2771, 2775, 2777`）、技能伤害与驱散 3 条（`:2863, 2865, 2869`）。<br>**开场与教程文本（`BA4` 2 条）**：`BA4-011`（`:32111`）首句补全呼语逗号 `欢迎你，#LIGHT_GREEN#@name@#WHITE#。` 并保留末尾 `\n`；`BA4-025`（`:32421`）修复 `数字键盘的 5 键` 空格、`莫名其妙地死掉` 助词及 `按下“L”键` 中文引号，保留末尾 `\n`。 |
| `tome-ashes-urhrok.lua` | 3 | 成就数字空格对齐（`BA3-195` `:7`、`BA3-196` `:9` 及批外联动 `:5` `杀死 1000 个恶魔。`）。 |
| `tome-cults.lua` | 3 | 解锁标题中文后残留半角 ` : ` 规范为全角冒号 `：`（`BA4-190` `:4648`、`BA4-192` `:4662`、`BA4-194` `:4698`），均严格保留 `#LIGHT_GREEN#` 且无末尾 `\n`。 |
| `tome-orcs.lua` | 3 | `BA2-158`（`:169`）与 `BA2-061` 跨组件同步修正 `（人类、精灵、矮人……）`；成就数字与英文缩写空格对齐（`BA3-244` `:33` `7 个游戏回合`、`BA3-248` `:39` `一个 AAA 的库存`）。 |
| **合计** | **73** | 全部 89 处修订均严格保留英文 `source`、`source_tag`、`args_order`、全部 `#COLOR#`/`#{bold}#`/`#{italic}#`/`#{normal}#`/`@name@`/`%s` 控制符与占位符及原始尾随换行结构。 |

## 门禁校验与核验结果

- **改动边界**：仅修改 4 个 locale 文件合计 **89** 处译文条目（`mod-tome.lua` 69、`tome-ashes-urhrok.lua` 7、`tome-cults.lua` 5、`tome-orcs.lua` 8）及新增本证据报告；未触碰 784 条 `KEEP` 或任何范围外条目，未触碰 `terminology/*.tsv` 或工具脚本。
- **结构与标记校验**：通过 `tools/i18nlib/locale_model.py`（`LocaleLoader`）比对 `HEAD` 与工作区全部变更文件，确认总记录数不变，恰好 **89** 条 `target` 发生预期变更，`source`、`source_tag`、`args_order`、`special`、`section`、`line` 改动数均为 **0**；`BA2-061` 与 `BA2-158` 译文字节级一致；`BA4-011`、`BA4-025`、`BA4-026`、`BA4-179`、`tome-ashes-urhrok.lua:1882` 均保留末尾 `\n`，单行标题 `BA4-178`、`BA4-190`、`BA4-192`、`BA4-194` 均无末尾 `\n`。
- **全量门禁**：
  - `bash tools/quick-gate.sh`：全部 PASS（0 errors / 0 warnings，0 runtime-collision，0 S2.4 reject）。
  - `bash tools/ci-gates.sh`：全部 15 项本地 CI 门禁 PASS（0 errors / 0 warnings，0 runtime-collision）。
