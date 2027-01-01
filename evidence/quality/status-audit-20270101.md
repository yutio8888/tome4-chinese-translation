# 状态文本（`timed_effects`）质量审核与修订记录（2027-01-01）

以 `master @ 89bb7d863` 为基线，对全库 11 组件共 3,810 条状态文本（`timed_effects`）执行预扫描，确认 `+/-` 飘字与状态名不一致 0 处、多行缺失 `\t\t` 缩进 0 处；从中抽提 192 条候选进入 4 路 Carbon 并行只读审核。

审核共产出 36 条 `POLISH` 与 2 处同状态/同名技能联动行，合计落地 38 处修订；156 条 `KEEP` 保持原样。全部现译与修订文本均通过 S2.4 `reject` 红线（0 命中）及跨组件/同组件共享运行键核查（0 冲突）。

- **基线提交**：`master @ 89bb7d863`
- **源码核验锚点**：
  - 核心组件（`mod-tome.lua` 29 处）及引擎辅助函数：固定提交 **`t-engine4 @ 624a67329`**（`624a67329fe2ad440c5b344785a9c73fcf22ae63`）
  - 三大官方 DLC（`tome-ashes-urhrok.lua` 1 处、`tome-cults.lua` 5 处、`tome-orcs.lua` 3 处）：核验 `/workspace/tome4-dlcs` 中的 GPL v3 公开源码（**DLC 源码提交未固定**）

## 四路统计

| 分路 | 范围 | 候选 | 机制准确 | 流畅度 | 排版格式 | 联动行 | 落地 | KEEP | S2.4 命中 | 键冲突 |
| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| ST1 | 核心 `magical` / `mental`（前段） | 44 | 4 | 1 | 4 | 0 | 9 | 35 | 0 | 0 |
| ST2 | 核心 `mental` / `other`（中段） | 44 | 2 | 4 | 5 | 1 | 12 | 33 | 0 | 0 |
| ST3 | 核心 `other` / `physical`（后段） | 44 | 1 | 2 | 5 | 0 | 8 | 36 | 0 | 0 |
| ST4 | 官方 DLC（Ashes / Cults / Orcs / Possessors） | 60 | 3 | 1 | 4 | 1 | 9 | 52 | 0 | 0 |
| **合计** | **核心 + 4 DLC** | **192** | **10** | **8** | **18** | **2** | **38** | **156** | **0** | **0** |

## 38 处变更分类清单

核心源码路径相对于 `game/modules/tome/data/`（`Actor.lua`、`Combat.lua` 分别位于 `game/modules/tome/class/` 与 `game/modules/tome/class/interface/`，`engine/` 位于 `game/engines/default/engine/`）；DLC 源码路径相对于各组件目录（提交未固定）。

### 机制准确（10 条 `POLISH` + 1 处联动）

| ID | `file:line` | 修订要点 | 源码锚点 |
| --- | --- | --- | --- |
| ST1-13 | `mod-tome.lua:35117` | 明确白骨护盾按最大生命值百分比限制单次攻击伤害，消除「降至原伤害百分比」歧义。 | `timed_effects/magical.lua:1831–1853`、`damage_types.lua:519–526` |
| ST1-14 | `mod-tome.lua:35123` | 纠偏时空回响状态说明：施放的下一个冷却时间不超过 `%d` 回合的任意主动技能不进冷却。 | `timed_effects/magical.lua:1855–1869`、`talents/chronomancy/energy.lua:153–164`、`Actor.lua:6935–6941` |
| ST1-28 | `mod-tome.lua:35425` | 明确破防为乘算减半（「降至原有的 `50%%`」），呼应「破防」术语并去口语化。 | `timed_effects/magical.lua:3527–3556`、`Combat.lua:1355–1358` |
| ST1-39 | `mod-tome.lua:35790` | 纠偏 `remains` 误译（「只剩躯体沦为 `%s` 的奴仆」），对齐术语「奴仆」。 | `timed_effects/mental.lua:147–218` |
| ST2-31 | `mod-tome.lua:36400` | 删去无主语增益中误增的「你」，避免敌方半身人 NPC 状态面板受众错位。 | `timed_effects/other.lua:765–780`、`Actor.lua:789` |
| ST2-32 | `mod-tome.lua:36402` | 还原进行时「正被切断」并消除「目标」重复，与同状态获得日志一致。 | `timed_effects/other.lua:791–806` |
| ST3-29 | `mod-tome.lua:37459` | 删去绞杀徒手攻击中衍译的「武器」（源码 `force_unarmed = true`），与技能说明一致。 | `timed_effects/physical.lua:3261`、`Combat.lua:91–93` |
| ST4-04 | `tome-ashes-urhrok.lua:1549` | 修正自然末日失败爆炸施动主语并补译「火焰伤害」。 | `ashes-urhrok/data/timed_effects.lua`（`EFF_DEMON_SEED_DOOMED_NATURE`） |
| ST4-37（联动） | `tome-orcs.lua:5103–5107` | 同名技能惊魂射击末行同步纠偏为「伤害变为原来的 `%d%%`」，保留原有 `\t\t` 缩进与前两行。 | `orcs/data/talents/steam/gunslinging.lua:117`、`orcs/superload/mod/class/interface/Archery.lua:50–57` |
| ST4-37 | `tome-orcs.lua:6314` | 纠偏倍率偏差 +100%（实际为乘算 `data.mult * eff.power`）并统一作「射击伤害变为原来的 `%d%%`」。 | `orcs/data/timed_effects/physical.lua:30`、`orcs/superload/mod/class/interface/Archery.lua:50–57` |
| ST4-41 | `tome-orcs.lua:6346` | 补译句首、明确死亡阈值累加下调（「死亡阈值降低 `%d` 点」）并补齐 `0` 两侧空格。 | `orcs/data/timed_effects/physical.lua:155–158` |

### 流畅度与术语统一（8 条 `POLISH` + 1 处联动）

| ID | `file:line` | 修订要点 | 源码锚点 |
| --- | --- | --- | --- |
| ST1-21 | `mod-tome.lua:35245` | 改为「`#Target#`获得了`%s`守护！」，消除伤害类型定语拼接病句并统一同状态「守护」用词。 | `timed_effects/magical.lua:2519–2539`、`chats/ward.lua:34–89` |
| ST2-15 | `mod-tome.lua:36230` | 反击日志「灵能武器」统一为「念力武器」，与同状态说明及装备栏标签一致。 | `timed_effects/mental.lua:2745、2762` |
| ST2-40 | `mod-tome.lua:36599` | 增补「外表」（「让`%s`外表看起来像人类」），修复女性亡灵代入 `her`→「她的」时的病句。 | `timed_effects/other.lua:2614`、`engine/Actor.lua:610`、`engine/utils.lua:946–950` |
| ST2-42（联动） | `mod-tome.lua:36639` | 同状态相邻说明行同步将「时空复制体」统一为「时间复制体」。 | `timed_effects/other.lua:2925–2931` |
| ST2-42 | `mod-tome.lua:36640` | 「时空复制体」统一为「时间复制体」，对齐分身实体名并避免与 `Temporal Clone` 混同。 | `timed_effects/other.lua:2931` |
| ST2-43 | `mod-tome.lua:36649` | 补齐资源规范术语「紊乱值」，与 `terminology/resources.tsv` 及弥散现实技能说明统一。 | `timed_effects/other.lua:3008–3010` |
| ST3-11 | `mod-tome.lua:36912` | 改为「目标陷入燃烧」，消除「受到……受到」叠词并避免与「灼烧（Cauterize）」状态名混淆。 | `timed_effects/physical.lua:417–427` |
| ST3-44 | `mod-tome.lua:37601` | 旧译孤例「暴击系数」统一为「暴击伤害加成」，与影袭技能说明及术语表对齐。 | `timed_effects/physical.lua:4096–4106` |
| ST4-27 | `tome-cults.lua:3843` | 理顺分句主谓结构并补齐「点」，消除英文分词语序翻译腔。 | `cults/data/timed_effects.lua`（`EFF_ILLUSORY_CASTLE_MADNESS`） |

### 排版格式（18 条 `POLISH`）

| ID | `file:line` | 修订要点 | 源码锚点 |
| --- | --- | --- | --- |
| ST1-24 | `mod-tome.lua:35306` | 补齐 `%d%%` 前半角空格（与 `ST1-25` 动态拼接联动）。 | `timed_effects/magical.lua:2863–2879` |
| ST1-25 | `mod-tome.lua:35307` | 去除拼接在中文句号后的前导空格，补齐 `0%` 前半角空格。 | `timed_effects/magical.lua:2866` |
| ST1-26 | `mod-tome.lua:35334` | 补齐未汉化英文实体类型 `%s` 两侧半角空格，与洞察符文说明对齐。 | `timed_effects/magical.lua:3096–3109`、`talents/misc/inscriptions.lua:1358` |
| ST1-34 | `mod-tome.lua:35635` | 补齐 `%d%%` 两侧半角空格，保留中文伤害类型 `%s` 紧凑拼接。 | `timed_effects/magical.lua:4694–4726` |
| ST2-01 | `mod-tome.lua:35853` | 将上游漏闭合的半角左括号规范为全角闭合括号「（法术强度：`%d`，精神强度：`%d`）」。 | `timed_effects/mental.lua:510–514` |
| ST2-11 | `mod-tome.lua:36147` | 补齐 `%d%%` 两侧空格并增补「身上」，严格保留第 4 参数 `{2,1}`。 | `timed_effects/mental.lua:2285` |
| ST2-22 | `mod-tome.lua:36259` | 补齐 `%d%%` 与 `%d` 两侧半角空格。 | `timed_effects/mental.lua:3042` |
| ST2-23 | `mod-tome.lua:36261` | 补齐 `%0.2f` 两侧半角空格，与吸血鬼印记技能说明一致。 | `timed_effects/mental.lua:3084–3085` |
| ST2-37 | `mod-tome.lua:36544` | 补齐 `%d` 两侧半角空格并补译 `tiny`（「细小碎片」）。 | `timed_effects/other.lua:2105` |
| ST3-21 | `mod-tome.lua:37239` | 补齐 `10%` 后空格，并明确「物理暴击率和物理暴击伤害加成」。 | `timed_effects/physical.lua:1965–1981`、`Combat.lua:1952–1954、1987–1989` |
| ST3-33 | `mod-tome.lua:37495` | 补齐 `%0.1f` 两侧空格，并将「体力恢复」统一为「体力回复」以匹配同句动态拼接。 | `timed_effects/physical.lua:3432–3442` |
| ST3-36 | `mod-tome.lua:37525` | 补齐 5 处数值占位符空格并将并列属性分隔符规范为顿号（与 `ST3-37` 成对修订）。 | `timed_effects/physical.lua:3626–3654` |
| ST3-37 | `mod-tome.lua:37526` | 补齐 4 处数值占位符空格并规范顿号（与 `ST3-36` 成对修订）。 | `timed_effects/physical.lua:3632–3634` |
| ST3-43 | `mod-tome.lua:37589` | 单字符省略号 `…` 改为 `……`，删去衍译「目标」，与「停止瞄准。」对称。 | `timed_effects/physical.lua:3996–4006`、`talents/techniques/sniper.lua:216–224` |
| ST4-13 | `tome-cults.lua:3688` | 补齐 `%d` 两侧空格与量词「点」（与 `ST4-14` 成对修订）。 | `cults/data/timed_effects.lua`（`EFF_ENTROPIC_WASTING`） |
| ST4-14 | `tome-cults.lua:3689` | 补齐 `%d` 两侧空格与量词「点」（与 `ST4-13` 成对修订）。 | `cults/data/timed_effects.lua`（`EFF_ENTROPIC_WASTING`） |
| ST4-16 | `tome-cults.lua:3703` | 半角单引号 `'%s%s'` 改为中文双引号 `“%s%s”`，并删去冗余「的」字。 | `cults/data/timed_effects.lua`（`EFF_PROPHECY_OF_MADNESS`）、`engine/Entity.lua:685` |
| ST4-17 | `tome-cults.lua:3705` | 半角逗号改顿号，补「以下」以对齐 `falling below` 跨阈值判定。 | `cults/data/timed_effects.lua`（`EFF_PROPHECY_OF_RUIN`） |

## 门禁校验与核验结果

- **改动边界**：仅修改 4 个 locale 文件合计 38 处译文行（`mod-tome.lua` 29 处、`tome-ashes-urhrok.lua` 1 处、`tome-cults.lua` 5 处、`tome-orcs.lua` 3 处）及新增本证据报告；未触碰 `terminology/*.tsv` 或任何工具脚本。
- **结构与标记**：38 处译文的英文 `source`、第 3 参数 `source_tag`、第 4 参数 `args_order`（`mod-tome.lua:36147` 保留 `{2,1}`）、全部 `%s`/`%d`/`%0.1f`/`%0.2f`/`%%` 占位符及顺序、`#COLOR#`/`#{bold}#`/`#Target#`/`#Source#` 标记、多行 `\t\t` 缩进均原样保留。
- **全量门禁**：
  - `bash tools/quick-gate.sh`：全部 PASS（含 `02-strict-lint` 0 errors / 0 warnings、`06-runtime-collision-scan`、`09-terminology-dynamic-audit`、`12-core-addon-build`）。
  - `bash tools/ci-gates.sh`：全部 15 项本地 CI 门禁 PASS（0 errors / 0 warnings）。
