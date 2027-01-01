# 技能描述精修复核记录（2027-01-01）

以 `master @ 9a69af4f2` 为基线，从全仓 2,239 条技能描述中筛出 201 条候选。4 路 Carbon 初筛后，GPT-6.3 Astra 逐条对照源码复核 43 条 `POLISH`。直接采用 39 条，另 4 条按下表「微调」说明修订后采用。158 条 `KEEP` 未改。

| 分路 | 候选 | 机制准确 | 流畅度 | 缩进排版 | 落地 |
| --- | ---: | ---: | ---: | ---: | ---: |
| TP1 | 49 | 6 | 5 | 1 | 12 |
| TP2 | 49 | 6 | 4 | 2 | 12 |
| TP3 | 50 | 5 | 3 | 3 | 11 |
| TP4 | 53 | 2 | 2 | 4 | 8 |
| 合计 | 201 | 19 | 14 | 10 | 43 |

## 逐条记录

类别沿用初筛主分类。位置为基线译文条目首行，TP3-07 多出一行，其后的核心条目在本提交中顺延一行。核心 35 条按 `t-engine4 @ 624a67329` 核验，Ashes 3 条、Orcs 5 条按 `/workspace/tome4-dlcs` 中的 GPL v3 公开源码核验，DLC 提交未固定。

技能锚点相对于各组件的 `data/talents/`，同目录文件省略重复路径。伤害类型与状态相对于 `data/`，`Actor.lua` 和 `Combat.lua` 分别位于核心 `class/` 和 `class/interface/`。

| ID | 基线 file:line | 类别 | 精修要点 | 源码锚点 |
| --- | --- | --- | --- | --- |
| TP1-05 | `mod-tome.lua:21602` | 机制准确 | 还原阴影酷似原形却并非完美复制品的转折。 | `celestial/twilight.lua:244` |
| TP1-10 | `mod-tome.lua:21826` | 流畅度 | 精简箭矢命中后向设定值调谐紊乱值的说明。 | `chronomancy/bow-threading.lua:291–299` |
| TP1-13 | `mod-tome.lua:21960` | 流畅度 | 理顺随机转移伤害、额外获得命运之丝及层数上限翻倍的表述。 | `chronomancy/fate-weaving.lua:118–124` |
| TP1-15 | `mod-tome.lua:22019` | 流畅度 | 明确从第二个被牵引的目标起增加伤害，保留每格衰减的原文表述。 | `chronomancy/gravity.lua:178–182` |
| TP1-21 | `mod-tome.lua:22340` | 流畅度 | 明确传送起点与终点各自的脉冲范围及每格触发几率。 | `chronomancy/spacetime-weaving.lua:295–297` |
| TP1-23 | `mod-tome.lua:22545` | 机制准确 | 箭矢和近战命中分别缩短冷却中的灵刃、灵弓技能冷却，共用每回合上限。 | `chronomancy/threaded-combat.lua:156–204` |
| TP1-26 | `mod-tome.lua:22690` | 机制准确 | 法术暴击触发 5 回合「鲜血狂怒」，对应枯萎和酸性增伤。 | `corruptions/blood.lua:174–196`、`timed_effects/magical.lua:1103–1113` |
| TP1-33 | `mod-tome.lua:22877` | 机制准确 | 理顺首句，统一召唤物和数量上限所用的「腐肉虫群」。 | `corruptions/rot.lua:220–224` |
| TP1-36 | `mod-tome.lua:22965` | 流畅度 | 统一「暗影烈焰」，按火焰、暗影、半径的顺序说明爆炸效果。 | `corruptions/shadowflame.lua:64–80` |
| TP1-46 | `mod-tome.lua:23778` | 机制准确 | 按吸取量造成奥术伤害，明确驱散正面魔法效果或魔法持续技能，保留末尾提示。 | `cunning/traps.lua:1837–1860、1880–1912、1957–1960`、`Actor.lua:7130–7141` |
| TP1-47 | `mod-tome.lua:23821` | 缩进排版 | 恢复摧毁阴影回复 8 点仇恨值一行的双制表符。 | `cursed/advanced-shadowmancy.lua:36–62` |
| TP1-49 | `mod-tome.lua:23913` | 机制准确 | 微调，明确只作用于流血的敌人。受伤过多缩短睡眠，保留失眠逐回合衰减说明。 | `cursed/crimson-templar.lua:186–198、231–270`、`timed_effects/mental.lua:2305–2339、2490–2522` |
| TP2-05 | `mod-tome.lua:24414` | 机制准确 | 暴走期间主动猛击相邻敌人，首次同时猛击至少两人才延长 1 回合。 | `cursed/rampage.lua:175–220` |
| TP2-09 | `mod-tome.lua:24789` | 流畅度 | 理顺每回合首次受伤回复法力、降低失衡值的比例和上限，以及盾击效果。 | `gifts/earthen-power.lua:34–48`、`Actor.lua:2992–2997` |
| TP2-11 | `mod-tome.lua:24933` | 流畅度 | 说明回复效果按比例延长、向上取整并额外增加 1 回合。 | `gifts/fungus.lua:50–62` |
| TP2-19 | `mod-tome.lua:25465` | 机制准确 | 微调，三头蛇毒雾使雾中敌人中毒，无须先踏入。补明火龙幼仔随火龙出现。 | `gifts/summon-advanced.lua:63–86`、`summon-distance.lua:532–540、777–786`、`damage_types.lua:1801–1815` |
| TP2-26 | `mod-tome.lua:26451` | 流畅度 | 理顺抓取与断筋的条件，补明习得抓取技能时的效果。 | `misc/npcs.lua:2422–2424` |
| TP2-30 | `mod-tome.lua:26587` | 缩进排版 | 明确前方锥形范围、击退 4 格和解除自身维持的抓取。 | `misc/npcs.lua:3426–3452` |
| TP2-31 | `mod-tome.lua:26689` | 机制准确 | 统一「格挡」和「反击」状态名，明确完全格挡的效果和格挡状态的移除时机。 | `misc/objects.lua:339–345` |
| TP2-35 | `mod-tome.lua:27084` | 流畅度 | 合并重复表述，明确提高护甲穿透且每次武器命中回复灵能值。 | `psionic/augmented-striking.lua:326–335`、`Combat.lua:1023` |
| TP2-38 | `mod-tome.lua:27543` | 机制准确 | 精神强度影响对睡眠目标的增伤与抗性穿透，暗夜恐魔随角色等级成长。 | `psionic/nightmare.lua:251–306、327–341`、`damage_types.lua:234–236、365` |
| TP2-46 | `mod-tome.lua:28218` | 机制准确 | 明确提高所有豁免，保留技能达到 5 级后跨过生命值界限的条件。 | `spells/age-of-dusk.lua:155–157` |
| TP2-47 | `mod-tome.lua:28256` | 机制准确 | 四个阶级统一为每隔指定回合至多窃取 1 个灵魂，保留颜色参数。 | `spells/animus.lua:30–79`、`timed_effects/magical.lua:4871–4887` |
| TP2-48 | `mod-tome.lua:28413` | 缩进排版 | 删除缩进后的多余空格，明确视野和传送时限。 | `spells/death.lua:122–157` |
| TP3-07 | `mod-tome.lua:28939` | 缩进排版 | 毒性吐息改用 Lua 长字符串，另起一行说明魔力加成。 | `spells/golem.lua:498–509` |
| TP3-19 | `mod-tome.lua:29407` | 流畅度 | 冰魂优先远处目标，沿途治疗友方，对敌人的寒冷伤害完全无视伤害护盾。 | `spells/rime-wraith.lua:65–75`、`timed_effects/magical.lua:5244–5277` |
| TP3-20 | `mod-tome.lua:29573` | 机制准确 | 法杖掌握提高武器伤害和 30 物理强度，避免误作法术增伤。 | `spells/staff-combat.lua:95–105`、`Combat.lua:1161、1223` |
| TP3-22 | `mod-tome.lua:29672` | 流畅度 | 分列闪电术、连锁闪电与闪电风暴的眩晕几率。 | `spells/storm.lua:157–188` |
| TP3-24 | `mod-tome.lua:29712` | 缩进排版 | 微调，射线造成伤害时判定额外施法。恢复正文和法术列表缩进。 | `spells/thaumaturgy.lua:72–102、128–136` |
| TP3-30 | `mod-tome.lua:30146` | 机制准确 | 弓术专精统一为武器伤害，保留额外装填量。 | `techniques/bow.lua:25–39`、`Combat.lua:1159、1223` |
| TP3-32 | `mod-tome.lua:30192` | 机制准确 | 冲锋执行一次 120% 武器伤害的近战攻击，命中可造成 3 回合眩晕。 | `techniques/combat-techniques.lua:56–89` |
| TP3-34 | `mod-tome.lua:30245` | 机制准确 | 匕首掌握限定为武器伤害。 | `techniques/combat-training.lua:199–207`、`Combat.lua:1156、1223` |
| TP3-35 | `mod-tome.lua:30247` | 流畅度 | 特殊武器掌握与相邻专精统一句式。 | `techniques/combat-training.lua:217–225`、`Combat.lua:1157–1158、1223` |
| TP3-37 | `mod-tome.lua:30504` | 机制准确 | 法术强度和技能等级加成作用于奥术球伤害，补齐末尾缩进。 | `techniques/magical-combat.lua:235–248`、`Combat.lua:850–857、1724–1725` |
| TP3-45 | `mod-tome.lua:31404` | 缩进排版 | 恢复两棵技能树系数提高 1.0 一行的缩进，保留动态技能列表。 | `uber/mag.lua:108–132` |
| TP4-02 | `tome-ashes-urhrok.lua:821` | 机制准确 | 微调，明确无光地格、灯具和负面效果判定，主动移动才取消暗影融合。 | `corruptions/demon-seeds.lua:357–387` |
| TP4-09 | `tome-ashes-urhrok.lua:1168` | 缩进排版 | 恢复火焰伤害随法术强度提高一行的缩进。 | `corruptions/fearfire.lua:201–221` |
| TP4-13 | `tome-ashes-urhrok.lua:1296` | 机制准确 | 统一「致盲灾祸」「混乱灾祸」状态名。 | `corruptions/spellblaze.lua:140–169` |
| TP4-30 | `tome-orcs.lua:4240` | 流畅度 | 理顺格式塔激活期间使用蒸汽科技技能形成精神护盾的表述。 | `psionic/gestalt.lua:65–71` |
| TP4-42 | `tome-orcs.lua:5534` | 缩进排版 | 恢复锯刃伤害和蒸汽强度两行缩进，保留 5 回合总计一半的流血伤害。 | `steam/other.lua:1187–1204`、`核心 damage_types.lua:1908–1917` |
| TP4-43 | `tome-orcs.lua:5565` | 缩进排版 | 恢复照明、致盲和免耗弹药说明的缩进。 | `steam/other.lua:1360–1388` |
| TP4-44 | `tome-orcs.lua:5609` | 缩进排版 | 恢复磁性弹续行缩进，闪避和疲劳值共用数值，去掉共用的「点」。 | `steam/other.lua:1620–1640`、`timed_effects/physical.lua:710–721` |
| TP4-50 | `tome-orcs.lua:6064` | 流畅度 | 明确暴击后除力量外的五项基础属性各提高力量的 50%，持续 6 回合。 | `uber/str.lua:29–37`、`timed_effects/physical.lua:491–508` |

## 复核与验证

- 用 LocaleLoader 对照 11 组件共 30,317 条记录，43 个 `(source, source_tag)` 键在全库各出现一次。仅这 43 条中文译文变化，英文源串、来源标签、参数顺序、占位符与颜色标记不变。
- TP1-49 的非空续行保留 7 个制表符，段间空行不加空白。TP2-47、TP2-48 保留末尾 `\n\t\t`，TP3-37 恢复相同结尾。
