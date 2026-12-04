# 0580 B 档实体名称核验

基线为本仓库 `e0896f0449bf32055b0cd26a45e94f32779b0ddf`。核心核验使用 manifest 固定的 `624a67329fe2ad440c5b344785a9c73fcf22ae63`。下文核心 `data/`、`class/` 和 `resolvers.lua` 相对 `game/modules/tome/`。表中旧译的行号来自各组件的 `data/locales/zh_hans.lua`。Cults、Orcs、Ashes 指三份公开 DLC 树，所引路径相对各自的 `tome-*` 模块根目录。DLC 的源码仓库、commit 和发行版本未固定，证据使用本次实读的公开源码与简中 locale。

按 2026-11-08 定名规则，以误译、撞名和通行专名冲突为纠正依据。本批授权下，既有准确且自然的译名尽量保留。回查以英文全名、大小写变体、现译、旧译、定义 ID 和消费者为锚点。跟踪的 `engine.copy.lua`、`mod-tome.copy.lua`、`_not_merged.lua` 属备份或历史输入。前两批名称及成就标题从本批排除，成就正文仅同步实证的直接引用。以下仓库行号以本批基线为准。

## 1–17 实体名称

| 组 | 旧译及 locale 行 | 基线 → 定稿 | 源码、关联与范围 |
| --- | --- | --- | --- |
| 1. searing horror | 灼热恐魔（Cults 580；核心 engine locale 1852、boot locale 431 的 DLC 简介同译） | **灼光恐魔**，保留 | Cults `data/general/npcs/horror.lua:24–89` 定义光、火抗性与亲和，兼用灼热射线和火焰技能，并给金色恐魔与光芒恐魔施加反射护盾。核心 `data/general/npcs/horror.lua:444–483` 的 radiant horror 是独立实体，亦为灼光恐魔的随从。“灼光”兼顾灼烧和光系特点，与“光芒恐魔”可区分。“灼热”本身也说得通。核对五处同名运行译文——Cults 实体、护盾喊话、发光核心残骸说明（`tome-cults.lua:579,581,809`，后者对应 Cults `data/general/objects/world-artifacts.lua:905`），以及 `mod-boot.lua:417–430`、`engine.lua:1831–1844` 的平行简介。动态光脉冲日志通过 `self:getName()` 取名。 |
| 2. Unflinching Eye | 怒视之眼（核心 12697） | 坚定之眼 → **凝视之眼** | `data/general/objects/world-artifacts.lua:2194–2215` 定义穿绳的充血眼球护符，免疫致盲，感知恐魔并施放 2 级奥术之眼。名字写目光持续凝视，避开抽象的“坚定”与旧译的怒意。持续睁眼是词义联想；充血来自物件说明。奥术之眼在 `data/talents/spells/divination.lua:20–54`、`class/Player.lua:610–620` 有等级条件，强制识破隐形的 `true_seeing` 需 5 级；此护符所用的 2 级无此保证。未鉴定名“充血的眼球”和说明原样适用。 |
| 3. Tooth of the Mouth | 深渊之牙（核心 9349） | **大嘴怪之牙**，保留 | `data/general/objects/boss-artifacts-maj-eyal.lua:1421–1437` 定义挖掘工具 `TOOTH_MOUTH`，装备附带近战生命汲取，未鉴定为“一颗牙齿”。`data/zones/deep-bellow/npcs.lua:26–50` 的 The Mouth 持有这颗牙，可被替代掉落；实体与牙齿说明分别用“大嘴怪”和“取自深渊咆哮中大嘴怪”（`mod-tome.lua:38144,9342`）。旧译只写地点，现名可以直接辨识来源。第 4 组是独立战斧。 |
| 4. The Gaping Maw | 贪婪之胃（核心 9434） | 洞开巨口 → **怒张巨口** | `data/general/objects/boss-artifacts.lua:180–219` 定义花岗岩战斧，攻击附加黏液和酸液。199–212 行的暴击回调在锥形范围造成法力燃烧，装备属性确实缩短吞噬等技能的冷却；但 gaping 修饰张大的巨口，定稿“怒张巨口”保留原名画面，最新裁决覆盖 SPEC 最末此前暂定名。未鉴定名及描述保持。固定核心以全名及 `GAPING_MAW` 回查，仅有该实体定义与 `data/general/npcs/orc.lua:292` 的按 ID 装备引用，无其他需同步的同源译文直指。与大嘴怪及其牙齿无实体关联。 |
| 5. Voratun Hammer of the Deep Bellow | 沃瑞钽的咆哮（核心 12581） | 沃瑞钽深渊咆哮之锤 → **深渊咆哮沃瑞钽锤** | `data/general/objects/world-artifacts.lua:1222–1249` 定义矮人锻匠使用的 `BASE_GREATMAUL`，附火焰打击及火伤。定名沿用同名区域“深渊咆哮”（`data/zones/deep-bellow/zone.lua:21`）及材料、器型，省去虚词。武器说明只交代矮人锻匠长期用它锻造武器。“被火烧焦的沃瑞钽锤”所指材料仍是 `terminology/items.tsv:53` 的沃瑞钽。区域、挖掘报告和其他物件沿用该地名。 |
| 6. Eldritch Pearl | 埃尔德里奇珍珠（核心 40000） | 骇异珍珠 → **埃尔德里奇珍珠** | `data/zones/temple-of-creation/objects.lua:26–54` 定义圣殿神器灯具，提供水下呼吸和照明，第 53 行调用潮汐技能，`data/zones/temple-of-creation/npcs.lua:61–62` 按 `ELDRITCH_PEARL` 配给萨拉苏尔，可按配置替换。其胸口的珍珠在同文件 33 行以普通名词描述。固定核心仅一条正式运行名称（`mod-tome.lua:39985`），按名称显示的消费者随该键更新；“闪亮的珍珠”及说明保留。将旧有音译实例补进 `terminology/creatures.tsv:24` 的 notes；恐魔亚型仍用“骇异”，独立的 Eldritch eye、Eldritch Channeler 各用原字形。 |
| 7a. Ureslak the Prismatic | 七色闪光，乌瑞斯拉克（核心 8521） | 棱彩的乌瑞斯拉克 → **棱彩巨龙乌瑞斯拉克** | `data/general/npcs/multihued-drake.lua:139–216` 定义名称及红、白、蓝、绿、暗、紫六种变色配置，配置随颜色切换抗性和技能。定稿保留棱彩头衔与通行人名，并同步股骨说明中的 prismatic dragon（`mod-tome.lua:12707`）。`mod-tome.lua:8507` 等泛称“七彩龙”保留。`terminology/creatures.tsv:51` 的 notes 记录头衔、核心与 DLC 的专名关系，并保留“待审 #40”来源及“不作乌尔斯拉克”的历史。 |
| 7b. Ureslak's Femur / Ureslak's Molted Scales | 乌尔斯拉克的大腿／乌尔斯拉克之皮（核心 12655、12668） | **乌瑞斯拉克的股骨／乌瑞斯拉克的蜕鳞**，保留 | `data/general/objects/world-artifacts.lua:1882–2003` 的 `URESLAK_FEMUR` 是截短的股骨棍棒，会变色与改名；`URESLAK_CLOAK` 是蜕鳞斗篷。两件互作套装。股骨比腿骨精确，统一说明与现有实体、动态 `%s` 名和闪光日志（`mod-tome.lua:12705–12710`）。Orcs `data/general/objects/objects.lua:25–37` 先加载核心物品；`data/zones/ureslak-host/npcs.lua:82,95–98` 按同一 `URESLAK_FEMUR` 查已装备物件并触发成就，未找到另译的 DLC 股骨定义。Orcs 成就说明 `tome-orcs.lua:15` 已用“股骨”（旧 locale 16 为“大腿”），成就标题沿用前批。独立的永恒形态、其晶化遗物 `URESLAK_FOCUS`（Orcs `data/general/objects/boss-artifacts.lua:222–241`）、沉睡处和手札类别保留原条目。Orcs `data/lore/misc.lua:32–40` 的巢穴手札是陷阱留言，正文无股骨名称。 |
| 8. Animated Sword / Distorted Animated Sword | 次元之刃／极·次元之刃（核心 8335、8339） | **活化之剑／扭曲活化之剑**，保留 | `data/general/npcs/horror.lua:1133–1247` 中两者是悬浮构装武器，经裂缝出现并扭曲时空。扭曲型有额外技能并携带可能被替代的 `RIFT_SWORD`。`data/talents/misc/horrors.lua:623–660` 的活化召唤优先走普通剑，阿克吉希尔在未出过扭曲型时有概率召出该型。日志按实体显示名；独立装备 `RIFT_SWORD`（`data/general/objects/boss-artifacts.lua:113`）保留。 |
| 9. maelstrom | 灵能漩涡（核心 8317） | **大漩涡**，保留 | `data/general/npcs/horror.lua:830–869` 是 30 级起、稀有度 20 的冰雷恐魔，普通攻击雷伤，近战命中叠加冰雷伤害，免疫并吸收部分冰雷伤害。源码按普通实体生成字段定义，无额外召唤触发。库内“灵能漩涡”是 `data/talents/psionic/distortion.lua:172–267` 的独立技能及其动态构装名；`Psionic Maelstrom` 技能和泰恩手札中的普通漩涡亦各有语境。 |
| 10. wretchling / wretchling eyeball | 酸液树魔／酸液树魔之眼（核心 8473、11116、13618；Ashes 129、516–517） | **小劣魔／小劣魔之眼**，保留 | `data/general/npcs/minor-demon.lua:66–88` 是成群的低等恶魔，死亡提供 `WRETCHLING_EYE`。对照 `data/general/objects/elixir-ingredients.lua:393–403` 和 `data/ingredients.lua:304–311`，运行译文的两个实体标签、配料标签及炼金正文全用“小劣魔”，通用未鉴定键 `eyeball` 仍为“眼球”。Ashes `data/general/grids/demon_statues.lua:42`、`data/lore/demon.lua:292–316` 证实雕像及手札同指小劣魔，连同其他手札和变异个体的称呼已统一。保留 `terminology/creatures.tsv:77` 的全局术语及火焰小鬼等独立种类。 |
| 11. patchwork troll | 憎恶巨魔（核心 8927） | **拼凑巨魔**，保留 | `data/general/npcs/troll.lua:114–146` 描述以亡灵法术强化的巨魔残块和破碎武器拼成的构装体，沿用拼凑之意。“缝合”会指定连接方式，源码只说明原料杂凑。 |
| 12. midge swarm | 蚊群（核心 8864） | **蠓群**，保留 | `data/general/npcs/swarm.lua:51–61` 定义吸血的 midges 群，图库也是 midge swarm。说明“一群蠓，它们渴望鲜血”与物种相符。相邻蜂群是独立生物。 |
| 13. The Dreaming One | 梦境之眼（核心 38629） | **梦境者**，保留 | `data/zones/heart-gloom/npcs.lua:104–146` 的沉睡蓝色光球不能移动，以梦境侵袭心智，死亡推动净化黑暗之心；`data/quests/start-thaloren.lua:36` 的击杀正文已连动。其装备 Eye of the Dreaming One 仍叫“梦境之眼”（`data/general/objects/boss-artifacts-maj-eyal.lua:1878`），可随机替换，故术语 notes 写装备而非必掉。其他 Dreamer 称号各有实体和玩法。 |
| 14a. Varsha the Writhing | 巨龙瓦莎（核心 38130） | 蜷曲的瓦莎 → **翻腾的瓦莎** | `data/zones/daikara/npcs.lua:96–131` 的具名火龙使用振翼、咆哮、火息，图层和说明保持火龙身份。Writhing 写动态扭动，现用“翻腾”体现动作，不妄定受伤或痛苦。龙爪掉落按 `VARSHA_CLAW`（`data/general/objects/boss-artifacts-maj-eyal.lua:1846`），爪的正式名字与说明没有瓦莎的外号。 |
| 14b. Shax the Slimy | 水上巨魔夏克斯（核心 40618） | 黏糊糊的夏克斯 → **黏滑的夏克斯** | `data/zones/trollmire/npcs.lua:112–163` 的巨魔适应水生环境、使用水箭。“黏滑”延续旧外号意象并缩短措辞。任务源码称 Shax the Troll，日志仅称 Shax，`mod-tome.lua:20644,40605` 的“巨魔夏克斯／夏克斯”分别沿用身份和人名。普罗克斯、比尔等巨魔是独立实体。 |
| 15. Arch Zephyr | 阿克·伊法（核心 39260） | **西风大君**，保留 | `data/zones/rak-shor-pride/npcs.lua:303–339` 基底是吸血鬼。风卷法袍，使用雷系法术和闪电弓，移速高。“西风”作头衔与其属性相称，种族由说明表达。 |
| 16. Qog's Essentials | 寇格的精华（Orcs 1620） | 寇格的必需品 → **寇格的常备品** | Orcs `data/general/objects/world-artifacts.lua:1156–1192` 定义可随机生成的注射器，内含不明液体，使用时随机施加一项有益效果。按用户裁决定为“常备品”，保留名称表达的用途和物品说明中未揭明的液体成分。未鉴定“奇怪的注射器”、随机增益说明保留。公开 Lua 未检得独立的寇格持有者或指定掉落源。 |
| 17a. Sceptre of the Archlich | 死灵权杖（核心 12731） | **大巫妖权杖**，保留 | `data/general/objects/world-artifacts.lua:2634–2686,6534–6560` 定义黑骨法杖，增强死灵系技能，与“大巫妖之戒”成套。现名指明 Archlich，与套装一致。未鉴定骨制权杖、亡灵穿戴日志和套装说明保持各自语境。 |
| 17b. Telos Spire of Power | 泰勒斯之力（核心 12107） | 泰勒斯之力尖塔 → **泰勒斯之力** | `data/general/objects/special-artifacts.lua:27–73` 是重组完成的法杖 `TELOS_SPIRE`，`data/talents/uber/cun.lua:224` 按 ID 生成。“尖塔”容易误判为地点，旧名可识别为神器。泰尔玛是说明里的地点；法杖两半、水晶、未鉴定名“脉动的法杖”仍使用各自的键。 |
| 17c. Helm of the Dwarven Emperors | 矮人王头盔（核心 12528） | **矮人皇帝头盔**，保留 | `data/general/objects/world-artifacts.lua:801–833` 定义宝钻头盔与矮人穿戴加成，日志同用“矮人皇帝”。同族的“矮人皇帝的十字镐”（同文件 2217–2241）是独立挖掘工具，没有头盔的穿戴逻辑。 |

## 18–20 地点与入口

18. **Old forest 保留“古老森林”。** 世界地图旧译“远古森林”（核心 locale 41023、41076），区域标题旧译“古老树林”（39183），任务和手札类别旧译已用“古老森林”（18553、20524、20717–20723）。`data/zones/wilderness/grids.lua:125–146,595–601` 分别定义 Old forest 地形与区域入口，`data/zones/old-forest/zone.lua:24` 定义区域标题，`data/zones/lake-nur/grids.lua:27–30` 定义回程路。`data/zones/old-forest/npcs.lua:85,99,136` 的首领说明及传闻、`data/quests/starter-zones.lua:27–38` 与 `data/quests/shertul-fortress.lua:23` 的进度说明、`data/lore/misc.lua:94` 与 `data/lore/old-forest.lua:26–71` 的标题、正文、手札类别均复核为同一地点。日志拿其平常的名字做文章，保留“古老森林”与正文“而且很古老”的呼应。Cults `data/lore/fay-willows.lua:809` 的大写 Old Forest 已同译。保留 `terminology/narrative.tsv:20` 的 `newLore category` 原行。核心 `data/texts/intro-{cornac,halfling,higher}.lua` 的小写 an old forest 描述巨魔沼泽一带的一般林地；Orcs `data/zones/primal-forest/zone.lua:21`、`data/zones/wilderness-add/grids.lua:159–161` 是独立的“原始森林”。固定核心和三份公开 DLC 的 Lua 未发现名为 Ancient Forest 的独立运行键，核对时也排除了 `cold forest` 和 elvala 手札的泛称。

19. **Exploratory Farportal 定为“探索远行传送门”。** 核心旧译“异度传送门”（locale 19996、39637、39645、39650、39710；engine locale 19），基线“探索用远行传送门”。`data/zones/shertul-fortress/grids.lua:108–202` 定义入口、标题、能量检查、提示、返程格与随机去向，`data/chats/shertul-fortress-butler.lua:108,127–130` 说明用途及每次 45 能量。精简“用”并保留 Farportal。堡垒成就说明、两段管家对话、回归之杖警告、激活及任务进度、实体、弹窗和出口一同更新（`mod-tome.lua:2839,5946,5960–5961,11646,20045,20584–20593,39621,39629,39634,39694`）。`data/maps/zones/shertul-fortress.tmx:255` 的 subtype 由 `engine.lua:15` 的 .always_merge 译文覆盖；`_tdef_append.lua:15` 是提取键，仍保留其英文。Caldizar 区域的同名格和地图标记是独立入口语境（`data/zones/shertul-fortress-caldizar/grids.lua:36–57`、`data/maps/zones/shertul-fortress-caldizar.lua:43`），共享原名，均同步。Orcs `data/lore/misc.lua:147` 中卡西罗斯与马基·埃亚尔英雄会面时提到同一类别的门，未证实是同一座，`tome-orcs.lua:2635` 按同类设施同步。既有 `terminology/items.tsv:38` 行保留 `_t` 与类别，适用范围调整为 `multi` 并加语境。普通远行传送门、返程门的泛称、地图键及成就标题 Explorer 不随专名替换。

20. **Tannen's Door 定为“泰恩家门”。** 核心旧译“泰恩的住所”（locale 40430），基线“泰恩的门”（`mod-tome.lua:40415`）。`data/maps/towns/last-hope.lua:49` 把 `TANNEN` 聊天点放在 `HARDWALL` 上。`data/zones/town-last-hope/traps.lua:99–103` 设门图层并调用 `resolvers.chatfeature("tannen", "allied-kingdoms")`。固定核心 `resolvers.lua:591–620` 在玩家试走时阻挡并打开对话，普通欢迎或等待研究分支（`data/chats/tannen.lua:40–65`）可交谈或无人应门。特定对话分支才揭示脚下的传送阵（同文件 170–183），随后 `data/quests/east-portal.lua:150–153` 把玩家送至 `tannen-tower` 并记录被困。“家门”说清门前交互；独立实体泰恩、泰恩之塔和塔中返程门保持各自原名。

## 21 弹药与箭袋

十条 `entity name` 都保留基线译名。固定核心 `data/general/objects/bows.lua:103–120` 的 `BASE_ARROW` 是 `ammo/arrow`，`data/general/objects/slings.lua:97–114` 的 `BASE_SHOT` 是 `ammo/shot`，均使用 `QUIVER` 槽，弹药数由附加模板显示。现有底材和历史裁决对应各自短名，“弹丸”符合 `terminology/items.tsv:79`。省略“一袋”也给汉语前置词缀留出自然词序；蒸汽枪用语、容器图层和弹药计数键照旧。

| 正式英文 | 现译／最终 | 核心旧译（locale 行） | 核心实体定义与运行译文 |
| --- | --- | --- | --- |
| quiver of elm arrows | 榆木箭矢 | 一袋榆木箭矢（9460） | `bows.lua:122`，`mod-tome.lua:9451` |
| quiver of ash arrows | 白蜡箭矢 | 一袋白蜡箭矢（9461） | `bows.lua:137`，`mod-tome.lua:9452` |
| quiver of yew arrows | 紫杉箭矢 | 一袋紫杉箭矢（9462） | `bows.lua:152`，`mod-tome.lua:9453` |
| quiver of elven-wood arrows | 精灵木箭矢 | 一袋精灵木箭矢（9463） | `bows.lua:167`，`mod-tome.lua:9454` |
| quiver of dragonbone arrows | 龙骨箭矢 | 一袋龙骨箭矢（9464） | `bows.lua:182`，`mod-tome.lua:9455` |
| pouch of iron shots | 铁制弹丸 | 一袋铁制子弹（12093） | `slings.lua:117`，`mod-tome.lua:12142` |
| pouch of steel shots | 钢制弹丸 | 一袋钢制子弹（12095） | `slings.lua:132`，`mod-tome.lua:12144` |
| pouch of dwarven-steel shots | 矮人钢弹丸 | 一袋矮人钢子弹（12097） | `slings.lua:147`，`mod-tome.lua:12146` |
| pouch of stralite shots | 蓝锆石弹丸 | 一袋蓝锆石子弹（12099） | `slings.lua:162`，`mod-tome.lua:12148`；底材“蓝锆石”见 `terminology/items.tsv:45` |
| pouch of voratun shots | 沃瑞钽弹丸 | 一袋沃瑞钽子弹（12101） | `slings.lua:177`，`mod-tome.lua:12150`；底材“沃瑞钽”见 `terminology/items.tsv:53` |

## 22 普通与炼金宝石

以固定核心 locale 和基线同一 `gem.lua` 段比对，确定名称成对有变化的六种。固定核心 `data/general/objects/gem.lua:22–31,69–93` 对每次 `newGem` 调用建立一对实体：普通 `gem` 继承 `BASE_GEM`，按 `GEM_*` ID 生成并可随机掉落；炼金版采用 `alchemist-gem`、`ALCHEMIST_GEM_*` ID，可装在弹药槽，由技能制作。两者共享同一源名称、材质等级和颜色。本次保留 12 个实体名称，同时核实动态的 `gem name`、`alchemist gem` 译名各自一致。蓝色子类型用于游戏能力映射，对应宝石名称以 `newGem` 的第一个参数为准。蓝色的 Topaz 仍是黄玉，Opal 仍是蛋白石。Onyx 的旧译“黑刚玉”会混同矿物种类，Lapis Lazuli 现名“青金石”也避免与天青石混同。

| 源实体名称（普通／炼金） | 核心旧译，普通／炼金（locale 行） | 现译及最终，普通／炼金 | `gem.lua` 调用和颜色／等级 | `mod-tome.lua` 实体行；动态标签行（均普通／炼金） |
| --- | --- | --- | --- | --- |
| fire opal / alchemist fire opal | 火焰石／炼金火焰石（11159／11160） | 火蛋白石／炼金火蛋白石 | 107，red／5 | 11205／11206；11151／11150 |
| sapphire / alchemist sapphire | 青玉／炼金青玉（11175／11176） | 蓝宝石／炼金蓝宝石 | 131，blue／4 | 11221／11222；11167／11165 |
| lapis lazuli / alchemist lapis lazuli | 天青石／炼金天青石（11182／11183） | 青金石／炼金青金石 | 143，blue／3 | 11228／11229；11173／11172 |
| onyx / alchemist onyx | 黑刚玉／炼金黑刚玉（11186／11187） | 缟玛瑙／炼金缟玛瑙 | 151，black／3 | 11232／11233；11178／11176 |
| opal / alchemist opal | 猫眼石／炼金猫眼石（11192／11193） | 蛋白石／炼金蛋白石 | 159，blue／2 | 11238／11239；11183／11182 |
| topaz / alchemist topaz | 蓝刚玉／炼金蓝刚玉（11194／11195） | 黄玉／炼金黄玉 | 163，blue／2 | 11240／11241；11185／11184 |

## 执行端验证

- `python3 -B tools/i18n doctor` 通过。运行环境为 Lua 5.1／LuaJIT 2.1.0-beta3、LPeg 0.10.2-1。三个 DLC 均有 manifest 预期的来源未固定提示。
- `python3 -B tools/i18n lint --strict` 检查 30,317 条译文，0 错误、0 警告。
- LuaJIT 加载 `engine.lua`、`mod-tome.lua`、`tome-orcs.lua` 和同文件的基线版本。25 条译文变动，逐条确认 section、source、参数数量、顺序和值不变，所改译文的格式占位符、模板表达式、控制标记及换行不变。核对探索远行传送门各标签、股骨变色拼接和 Orcs 成就正文。对照固定 `gem.lua` 的实际注册执行验证六对实体的原名、类型、颜色与等级，同时断言 12 个实体和动态标签译名、10 种弹药显示名。使用固定泰恩格子定义和任务回调验证聊天点、切入泰恩之塔及 `trapped` 状态。探针使用最小注册和游戏对象桩，未启动游戏画面。
- `python3 -B tools/scan_runtime_collisions.py` 与 `python3 -B tools/classify_runtime_keys.py` 执行成功，0 个跨组件多译冲突，1,711 个重复键均为跨 section。
- `python3 -B tools/audit_static.py`、`python3 -B tools/audit_dynamic.py`、`python3 -B tools/annotate_domains.py` 执行成功，术语域仍为 931 行。动态审计的唯一用法差异是既有的 Air 条目。词组 `exploratory farportal` 在原标签下只作为完整句片段出现，精确原键查询仍标未用；运行引用已逐处核对。域推导仍提示既有 Ureslak 类别建议，本次仅编辑该行 notes。
- `git diff --check`、`git diff --cached --check` 和未跟踪证据文件的单独空白检查均通过。冻结、proposal、独立复审、完整门禁和提交按 SPEC 由宿主处理。
