# 第六批：区域、文献、未鉴定名与成就

本轮基线为 `961fb9d03ef41dfb5ec3ad8b38787ea612075af8`。EXECUTOR 按 SPEC/PLAN 及宿主冻结前收口授权核验并写入；本文是逐项裁决证据，不代替宿主的独立复审、proposal 或最终门禁。全批累计只改四份授权 Lua、既有 `terminology/society.tsv` 两行及本文；本轮最新合并裁决仅写 `mod-tome.lua` 五键、`tome-orcs.lua` 一键及本文，保留其它既有改动；未改状态、规则、测试或历史证据，未暂存、提交、推送或派发 agent。

## 来源、授权差异与取证方法

- 核心均读取 Git blob `624a67329fe2ad440c5b344785a9c73fcf22ae63`；下文核心路径相对 `game/modules/tome/`。实查时核心工作树 HEAD 是 `a8fcbf20bab14ed757b7c7da2ab3e32e12ccf67c`，没有拿该工作树覆盖清单版本。核心旧 locale 也是固定 commit 的 `data/locales/zh_hans.lua`。
- DLC 实查真实公开 GPL v3-or-later 树 `orcs/tome-orcs`、`cults/tome-cults`、`ashes-urhrok/tome-ashes-urhrok`，下文各自相对该组件根目录。三者 `init.lua:1–18` 均有 GPL 声明；`:23–24` 自报兼容版本 1.7.4，addon_version 分别为 1.1.10、1.0.12、1.1.4。这些目录没有可用 Git 元数据，来源仓库及 commit 未固定，不能把兼容版本或提取基线当作来源 pin；来源确定性仍为 pending。下文机制结论只针对实读字节，文件 SHA-256 列于文末供复核。
- A1 实际在 **Orcs** 的 `data/lore/gem.lua:74`，是 `erratic scribblings` 的 **正文**，并非独立标题；当前键在 `tome-orcs.lua:2190`。A7 的 ornate gun 也实际属于 Orcs；thick coral plate 属于核心且是盾牌。上述均按真实组件及字段执行，没有按提示误归类。
- A2 按授权首选统一为“启迪者”，不声称源码明定这是教师、宗教或启蒙运动头衔；同人别名“米尔维妮娅”只在一条正式对话中联动成“米雯尼雅”，其它句子不重译。A6 沿实际事件／技能／状态调用链联动，没有全库替换“粘”。
- 先更新已有 Shunned Kruk 两条术语 target，再改 Lua；保留 category、source_tag、status、scope 与 notes，不新增一次性术语。两行末尾空的 `reject` 字段改用 TSV 引号空串 `""`，解码仍为空值，避免已存在的末尾分隔制表符在本轮 diff 中触发空白错误；列数与语义不变。
- LuaJIT 5.1 加载基线及修改后的四文件，并按行比较全部记录：前轮为首轮 30 条加名词字形收口 31 条，合计 61 条；最新六键裁决修改其中四条并新增两条，最终合计 63 条 target 改动（核心 53、Orcs 7、Cults 2、Ashes 1）。本轮六键的 source、source_tag、section、args_order、special、调用种类、行号、占位符顺序、缩进和换行均未变化；两条技能说明按指定文本调整行内空格。严格 lint 校验占位符和 markup。
- 全库以 exact 英文、大小写别名、中文旧名及 lore/实体 ID 检索规范 Lua、copy/manual/未合并文件与 `terminology/`；源码检索固定核心及三棵 DLC，并剔除 locale 的重复翻译命中。历史 `evidence/`、归档与备份只作为排除项，不反向改写。

## A 档逐项证据

### A1 惊恐短句

旧 Orcs locale `:2181`：“为什么，他们进来了！他们到处都是！”；本轮前“它为什么会在下面？它为什么会出现在任何地方？”；定稿“它怎么会在下面？这东西怎么会存在啊？！”（`tome-orcs.lua:2190`）。

实证：Orcs `data/lore/gem.lua:70–75`，`id=gem-erratic-1`，`name=erratic scribblings`，原文是单数 it。此前 `:39–55` 记录接触阿马克泰尔之眼后的惨叫、变形与逃跑，`:63–65` 记录惊恐撤退。ANYWHERE 在此采用“怎么会存在于世上”的惊恐反问，是语境推断；源码没有证明它真的无处不在，也没有明确指认该句 it 的实体 ID。保留两拍、单数指代和夸张语气，不额外添加怪物名。exact 正文只此一条运行译文；不重译其它潦草字迹。

### A2 女王尊号与同人引用

`mod-tome.lua:16807`“鼓舞者米雯尼雅女王万岁！”→“启迪者米雯尼雅女王万岁！”；`:19864`“鼓舞者米雯尼雅女王的雕像”→“启迪者米雯尼雅女王的雕像”。旧核心 locale 分别为 `:16747`“尊敬的米雯尼雅女王万岁！”与 `:19815`“智慧王后米雯尼雅的雕像”，两个旧译并不构成一致的更高优先级固定尊号；相关术语表没有独立 Inspirer 条目。

核心 `data/maps/towns/last-hope.lua:22` 的雕像阻挡回调直接 `learnLore("last-hope-mirvenia-statue")`，链接 `data/lore/last-hope.lua:122–130` 同名碑文。碑文称她为最后的希望之战的救星、统一的带来者、抚慰人心者，并比喻她把悲伤化为欢乐、绝望化为希望、失败化为胜利。`:78–82` 补充她的战术才华、知识及对全军和图库纳的影响。“启迪者”采用授权候选以容纳智慧与精神引领；“鼓舞者”也有情绪语境依据，不能声称被源码判定为词义错误。“启明者”可能引入额外光明意象，本轮不采用。

全库同人联动：`data/chats/alchemist-hermit.lua:116` 的 MIRVENIA'S MAMMARIES 确指同人；只把 `mod-tome.lua:4054` 的“米尔维妮娅”改为“米雯尼雅”。`data/lore/last-hope.lua:68–104,211–221`、`data/lore/misc.lua:396,473`、`data/lore/fun.lua:219`、`init.lua:33,98` 的正式正文／加载提示已用“米雯尼雅”，并没有再出现 Inspirer 尊号，全部保留。碑文正文也没有另一个需要补入尊号的字段。不新增术语、不全局改写人物称谓。

### A3 The Shunned Kruk

Orcs 旧 locale `:2633,:7608` 均“隐逸的克鲁克部族”；本轮前两处均“遭排斥的克鲁克部族”；定稿均“受排挤的克鲁克部族”（`tome-orcs.lua:2643,:7640`）。既有 `terminology/society.tsv:13–14` 的 `_t`／`entity name` 两行同步。

Orcs `data/lore/orcs.lua:21–40` 是 `kruk-history-1`。`:24` 明言其它部族轻视补给、道路与医疗者，讥为懦夫、弱者，战败后又指控其自私与背叛；`:26` 叙述仓促撤离、烧桥隔绝追兵；`:38` 叙述巨人谴责并疏远他们。“受排挤”保留被动且持续的社会处境，未淡化为主动隐逸。`data/zones/town-kruk/objects.lua:23–26` 的同名物件直接 `lore="kruk-history-1"`，两处是同一文献，不是新的部族官方全称。

排除：普通 Kruk／Kruk tribe／Kruk Pride 叙事与阵营名不添加“受排挤的”。尤其 `tome-orcs.lua:634` 的 `Kruk Pride`／`faction name` 和 `terminology/society.tsv:8`“克鲁克部落”保留。没有按“克鲁克”词形把所有部落／部族用词统一。

### A4 两组日志标题

核心 `data/lore/old-forest.lua:27,41,51,61,71` 共享 `journal entry (old forest)`；内容从探险家 Darwood Oakton 的笔记展开，`:28–35` 是古老森林及夏·图尔调查。旧 locale `:18554`“古老森林冒险日志”；本轮前“日志条目（古老森林）”；定稿“日志一则（古老森林）”（`mod-tome.lua:18602`）。五次源码命中共用一个运行键，没有漏改五段正文标题。

核心 `data/lore/kor-pul.lua:27,40,51,63,72` 共享 `journal page (kor'pul)`；`:28–34` 起是泰尔萨的自述，后续记录探险直到 `:73–77` 戛然而止。旧 locale `:16602`“卡·普尔游记”；本轮前“日记书页（卡·普尔）”；定稿“日记残页（卡·普尔）”（`mod-tome.lua:16663`）。地名与 `terminology/narrative.tsv:39` 保持一致；古老森林对应 `:20`。

实体链排除：`data/zones/old-forest/objects.lua:22–29` 只生成 NOTE1–4，`data/zones/ruins-kor-pul/objects.lua:22–29` 生成 NOTE1–5；两者用通用 `journal page` 实体名。该键还服务其它日志，故 `mod-tome.lua:37943,:38867,:38899,:39162,:39498` 与 Orcs `:7355` 的“日记书页”及各自描述保留。其它括号系列如 expedition journal entry (daikara) 是独立标题，不套用本轮格式。

### A5 Time-locked Vault

Orcs 旧 locale `:7286`“时间停止之间”；本轮前“时间锁定宝库”；定稿“时锁宝库”（`tome-orcs.lua:7318`）。

Orcs `data/zones/pocket-time/zone.lua:20–27`：只有第 1 层 display_name 是该名，第 2、3 层仍用 Pocket of Distorted Time。`:52–78` 的首层是 40×40 Roomer 随机房间地图，向上 POCKET_PORTAL_OUT、向下 POCKET_PORTAL；不是可据字面判定的单间停时房。`data/general/encounters/fareast.lua:21–38` 在世界地图创建 Strange temporal disruption，并连接 `orcs+pocket-time` 第 1 层；`data/zones/pocket-time/grids.lua:23–43` 下行入口 change_level=1，首层出口 change_zone=wilderness。`:111–120` 进入每层学习 `pocket-time-<层数>` 文献，后续剧情围绕扭曲时间与故事草稿（`data/lore/pocket-time.lua:43–67,69–97`）。因此用“时锁”保留时间隔离／锁定意象，不把整个地图机制宣称为时间完全停止。

exact 名称只有该首层显示键；“扭曲时间之隙”、入口、出口通用模板与三篇消息均无相同称号，不重命名、不重译。

### A6 黏液、黏性沥青、黏性烟雾

1. 核心 `data/zones/infinite-dungeon/zone.lua:192` 的 `desc=slimey` 选择 `id_grids_name=slime` 与 SLIME_FLOOR/WALL/DOOR/DOWN。旧 locale `:38796`“史莱姆”；本轮前“粘液”→“黏液”（`mod-tome.lua:38783`），与第五批已定实体亚型／地形用字一致。
2. 同源污染事件 `data/general/events/slimey-pool.lua:24–33` 克隆 SLIME_FLOOR，施加 EFF_SLIMEY_POOL。事件名 `slimey pool`“史莱姆池”→“黏液池”（`:7412`）；`:48` 的 `%s (slimey)` 已为“%s（黏滑）”，原样保留。`data/timed_effects/floor.lua:154–158` 的 Slimey Pool“史莱姆池”→“黏液池”（`:34802`），说明首句“目标行走在史莱姆上”→“目标行走在黏液上”（`:34803`）；其余数值、近战命中条件与伤害名称“史莱姆伤害”保持原样，因为实际反伤调用 DamageType.SLIME，伤害类别不在这次实体／物质用词替换范围。旧 locale 两项分别“史莱姆之沼”与“史莱姆地板”。
3. 核心 `data/damage_types.lua:1480–1487` 的 STICKY_SMOKE 施加 DIM_VISION；`data/talents/misc/npcs.lua:2909,2928–2935` 的 Sticky Smoke 技能调用它。伤害类型、技能名及技能说明中的“粘性烟雾”均改为“黏性烟雾”（`:6947,:26513,:26514`）。`data/timed_effects/physical.lua:1133–1141` 的状态／日志是 Dim Vision／浓烟，不含同名且描述合理，保持原样。旧 locale 伤害类型为“浓烟”、技能为“粘性烟雾”。
4. 核心 `data/damage_types.lua:4194–4201` 的 PITCH 施加 STICKY_PITCH；`data/talents/techniques/munitions.lua:306,389` 的 Explosive Shot 燃烧弹投射该类型；`data/timed_effects/physical.lua:3908–3919` 是对应状态及覆盖日志。伤害类型“粘性沥青”及状态名“粘稠沥青”统一“黏性沥青”（`:7113,:37571`），技能说明“粘稠的沥青”→“黏性沥青”（`:30622`），日志只将“粘稠易燃”改为“黏稠易燃”（`:37573`），保留形容词，不生硬加完整状态名。旧 locale 伤害类型“粘性”，状态名“粘稠沥青”。

宿主补充授权后，另逐项核对 mucus／slime／ooze 物质名词，将 31 条译文中的 48 处“粘液”改为“黏液”，完整分布与证据见文末收口表。前轮仅作该词形变化；最新合并裁决再精确修订下文六键（包括三处“粘稠→黏稠”及三句改写）。其它物态的“粘稠”、动词“粘住／粘贴”、史莱姆类生物名、既定伤害标签及保留块不变。slimey 弹药 ego `data/general/objects/egos/ammo.lua:537` 对应 `mod-tome.lua:9643` 的“黏液的”已一致；不触碰 source 的尾随空格。全库无仍用“粘性烟雾”“粘性沥青”或“粘稠沥青”的现役同名译文。

### A7 未鉴定名与动态展示

**thick coral plate 保留“厚重的珊瑚板”**（`mod-tome.lua:12973`）。旧固定核心 locale `:12925` 误作“厚重的珊瑚板甲”。核心 `data/general/objects/world-artifacts.lua:4785–4789` 明确 `base=BASE_SHIELD`、鉴定名 Coral Spray、描述是一块从海里捞起的锯齿珊瑚；`data/general/objects/shields.lua:23–26` 指明 OFFHAND、type=armor、subtype=shield，不能因大类 armor 当成躯干板甲。`:4798–4814` 有 shield special_combat、block 与 T_BLOCK。无另一个同名实体或独立模板需改。

**ornate gun “华丽的枪”→“华丽的蒸汽手枪”**（`tome-orcs.lua:1057`），旧 Orcs locale `:1062`“华丽的手枪”。Orcs `data/general/objects/boss-artifacts.lua:61–79` 定义 `TALOSIS_GUN`／Talosis' Counterpoint，继承 BASE_STEAMGUN、power_source.steam，`:64` 是该未鉴定名；`data/general/objects/steamgun.lua:23–35` 给出主／副手槽、weapon/steamgun、steam 消耗、射程战斗配置及蒸汽直接推动弹丸的说明。这里 subtype 字面是 steamgun，而不是独立的 steampistol；“手枪”依据单手主／副手器型及旧 locale，不把术语库通用 steamgun“蒸汽枪”全局改成“手枪”。未发现第二个 ornate gun。

动态展示链共用固定核心 `game/engines/default/engine/interface/ObjectIdentify.lua:77–78` 的 getUnidentifiedName（直接返回 unided_name），核心 `class/Object.lua:585` 未鉴定时取该字段，`:634` 的 `%s, %sspecial#LAST#` 使用相同返回值。`:453–455` 的 COMBAT 只格式化战斗威力／穿透，不负责判断或翻译器型；本件没有另一个需要硬编码修改的 COMBAT 名称模板。盾牌同样走这条未鉴定链。检查 Orcs `superload/mod/class/Object.lua` 未发现覆盖此命名链的 getName／unided_name／COMBAT 改写。只改字段译文，不改鉴定名、ID 或共享动态模板。

## B 档逐项评价

### B1 两条诗歌简介

`mod-tome.lua:11447`“一首诗歌，作者是……死灵法师？”→“一首……死灵法师写的诗？”；`:11449`“一首写给某个盗贼的诗歌？”→“写给盗贼的一首诗？”。旧核心 locale 分别 `:11401`“一首由……死灵法师？所写的诗歌”、`:11403`“一首由盗贼所写的诗歌？”。

核心 `data/general/objects/lore/fun.lua:28–40` 分别是物件 desc，链接 necromancer-poem 与 rogue-poem，明确 by 与 for 不同；并非正式 lore 标题。`data/lore/fun.lua:58–87` 是死灵法师自辩诗，`:164` 起是 Rogues do it from behind。保留停顿、疑问、作者与受众的区别；巨魔诗以及其它诗的标题／正文均为独立内容，不联动改写。

### B2 创世分析

物件与文献两个键（`entity name` 与 `_t`，`mod-tome.lua:11477,:17772`）均由“对创世的逻辑分析，哲学家斯迈森著”改为“创世的逻辑分析，哲学家斯迈森著”。旧核心 locale `:11431,:17724` 均“创世传说的逻辑分析，哲学家斯迈森著”。核心 `data/general/objects/lore/misc.lua:53` 物件链接 creation-halfling；`data/lore/misc.lua:215–234` 同一标题，内容以半身人立场作创世推论。仅精简标题虚词，不暗示这些带偏见的推论是客观世界史，也不修改正文或作者名。

### B3 醒来之前

`mod-tome.lua:18316`“若我死于醒来之前”→“若我在醒来前死去”。旧核心 locale `:18267`“从噩梦中惊醒，还是在梦魇中永眠？”。核心 `data/lore/misc.lua:621–628` 是 dreamscape-entry：看似醒来却仍在梦中，身体不能动，敌人侵入梦境，玩家操控投影迎敌。自然化条件句并保留梦中死亡的担忧。exact 仅一个标题键。

宿主提供的版面证据：Duquesne 馆藏 [The Pittsburgh Catholic，1911-08-17，第 14 页](https://digital.library.duq.edu/digital/api/collection/pc3/id/35275/download#page=1)，OUR YOUNG READERS 栏下 “Now I Lay Me Down to Sleep.” 一节，其 modern English form 段有 “If I should die before I wake”。本次浏览工具可检索到该扫描页全文，但直接下载及截图接口不可用，因此没有声称完成图像截图核验。这足以支持标题与既有祷词文本呼应；游戏作者可能借用该句仍只是推断，不能以字句相同证明作者意图。本轮不引用该报同文的历史起源叙事，也不补写祷告内容或改变定稿。

### B4 The Dream's End

`mod-tome.lua:16453`“梦的终结”→“梦境终结”。旧核心 locale `:16391`“噩梦初醒”。核心 `data/lore/keepsake.lua:92–104` 的 keepsake-dreams-end 开头明确在草地醒来、梦似乎卸下负担，随后手中梦里的橡子与染血／铁的痛感又引出仇恨及 Kyless 洞穴。标题仍是梦境结束，不改为整个复仇故事结束，也不添加原文没有的“噩梦”。全库未发现另一个同名运行标题；keepsake 的章节名及正文不重译。

### B5 Cults 随机层名

`tome-cults.lua:4269` Jaundiced Outlook“偏见的看法”→“有色眼镜”；`:4290` Zero Gravitas“零庄重感”→“全无庄重”。旧 Cults locale `:4345`“黄疸”、`:4366`“零重力”。

Cults `data/zones/ft-illusory-castle/zone.lua:24–81` 将两项置于 possible_names，随机不放回选出 14 个层名。`:158–207` 构造路径和地图，其中地图类型独立随机选择，`:207–209` 的 display_name 仅把层名放入 `Illusory Castle - %s`；`:340` 的欢迎日志再读取 getZoneName。没有以这两个名字分支切换重力、黄疸或视野机制；不能把名字译成实际机制断言。

“有色眼镜”取对事物怀偏见的惯用义，同时保留颜色联想；“全无庄重”表达 gravitas 的庄重／威望义，避免用 gravity 的“重力”。[Iain M. Banks 在 Guardian 的直接问答（2000-09-11）](https://www.theguardian.com/books/2000/sep/11/iainbanks-science-fiction)中，MattB242 以 Very Little Gravitas Indeed 与 Zero Gravitas 船名提问；Banks 回答这是 Culture 的船名遭另一个文明批评缺乏庄重后，造船方持续反讽命名的梗。此为小说作者本人对船名的解释，可支持这里 gravitas 的庄重语义。游戏名称表恰好并列这两项，构成文学呼应的有力线索，但游戏开发者的借用意图仍为推断，不把来源问答说成游戏机制证据。该问答没有解释 Jaundiced Outlook，也不据此替其它层名补出处。“Very Little Gravitas Indeed”等非 B5 清单条目、其它普通形容词及共享显示模板保留。

### B6 恶魔成就

`tome-ashes-urhrok.lua:12`“魔受辱，怒胜地狱！”→指定“恶魔受辱，怒胜地狱！”。旧 Ashes locale `:13`“地狱逃脱”。Ashes `data/achievements/all.lua:70–75`，id=ASHES_ESCAPED，名称为指定英文，描述 Escaped the Searing Halls。只补足“恶魔”，不随手改相邻成就或逃离描述。此项实际属于 Ashes，不是 Cults 的层名列表。

## 两组保护项与排除

**日历**：所有 12 条 `calendar allied` 均与基线逐记录相同，包含明确保护的 Decay=凋零月、Pyre=烈火月、Summertide=炎华月、Wintertide=霜华月（`mod-tome.lua:3894–3905`）。没有改回旧 locale 月名，没有替换正文里的其它月份。

**深渊咆哮**：核心 `data/zones/deep-bellow/zone.lua:21` 的 The Deep Bellow、`data/lore/iron-throne.lua:130,143,157` 的 excavation report 1–3、`data/zones/deep-bellow/objects.lua:25` 的报告 `%d` 动态实体、`data/zones/deep-bellow/npcs.lua:83` 的低语日志，以及同区域物件／说明、锤名与 Orcs pocket-time 草稿中的完整引用均逐记录与基线相同。所有 source 大小写不敏感包含 deep bellow 的 12 条记录全部保留；加上 12 条日历与 1 条珊瑚板，共 25 条自动保护记录。

现役锚点：核心 `mod-tome.lua:9342,:9345,:12631,:16324,:16338,:16352,:20179,:38148,:38162,:38171,:40322`；Orcs `tome-orcs.lua:2960` 起的 pocket-time 草稿整条（中文引用在 `:2986`）。源路径分别为 general/objects/boss-artifacts-maj-eyal.lua、general/objects/world-artifacts.lua、lore/iron-throne.lua、quests/deep-bellow.lua、zones/town-iron-council/grids.lua、zones/deep-bellow/{npcs,objects,zone}.lua 与 Orcs lore/pocket-time.lua；具体 section 和完整 target 的摘要校验见文末。

规范 Lua、`*.copy.lua`、`_tdef_append.lua`、`_not_merged.lua` 与术语中没有以“无尽深渊”翻译同一来源的现役条目，也没有现役“无尽深渊”残留。扩展全文检索命中的是历史 evidence 里的旧译／报告（例如 Cults 魔法大爆炸叙述的普通深渊意象），并不是 Deep Bellow 地名的当前运行译文。其它 abyss/depth/deep 类词、历史提案、备份与已完成批次证据不改。

## 验证与交付边界

- `python3 -B tools/i18n doctor`：退出 0，Lua 5.1／LuaJIT 2.1.0-beta3、LPeg 0.10.2-1 和固定仓库均通过；三份 DLC 的 source-unpinned 提示与上文一致。
- `python3 -B tools/i18n lint --strict`：30317 条，0 errors、0 warnings。
- `python3 -B tools/scan_runtime_collisions.py`：0 冲突；`python3 -B tools/classify_runtime_keys.py`：1711 个重复运行键，均为不同 section，无同 section 冲突。
- `python3 -B tools/audit_static.py`、`python3 -B tools/audit_dynamic.py`、`python3 -B tools/annotate_domains.py` 均退出 0。静态报告仍提示同源多译 1（High Sun Paladin Aeryn）、类别边界 19；动态报告 unused=82、mismatch=1（Air→空气／空气量）、multi=30、rejected=0；领域无未映射，7 个既有 domain advisory。这些条目不在本轮修改范围，未自动修复；不能把退出 0 描述成全库无提示。
- LuaJIT 对照核验：四文件全部记录的 source／tag／section／args_order／special 与 ASCII 空白结构保持；25 条保护记录保持；既有 Shunned Kruk 两条术语均能在实际 Lua 加载结果中以 source／target／tag 命中。
- 空白检查覆盖工作树、暂存区和新建本文。派生比对清单位于被忽略的 `.artifacts/i18n/proper-names-20261204-executor/`，不可重生成的选择理由、源码锚点及保护结果收在本文。
- 宿主后续负责严格 proposal、独立复审、完整门禁、full/addon 构建、发布 dry-run 与本地提交。本次没有执行这些宿主阶段，也没有写状态。除 DLC 未固定来源与已明确标注的文学语义推断外，无未完成的范围内实现项。

## 改动记录索引（与基线逐条比较）

此表是首轮 30 条 Lua 改动的完整索引；另 31 条“黏液”字形收口见文末表，两表合计为当前批次的 61 条。长正文仅显示开头，具体局部差异与理由见上文。旧 locale 行号指前述固定核心或实读 DLC 的 `data/locales/zh_hans.lua`，不表示 DLC 已固定版本。

| 当前位置 | source／tag | 旧 locale（行号） | 改前 → 定稿 |
| --- | --- | --- | --- |
| `mod-tome.lua:4054` | SON OF A RITCH! YOU SHOW UP TEN MINUTES AFTER I GET THE NE… / `_t` | 4075: 见鬼！在我收到消息说某个蠢货已经制成了药剂并且加入了兄弟会之后10分钟… | …米尔维妮娅的奶子！… → …米雯尼雅的奶子！… |
| `mod-tome.lua:6947` | sticky smoke / `damage type` | 6962: 浓烟 | 粘性烟雾 → 黏性烟雾 |
| `mod-tome.lua:7113` | sticky pitch / `damage type` | 7128: 粘性 | 粘性沥青 → 黏性沥青 |
| `mod-tome.lua:7412` | slimey pool / `_t` | 7427: 史莱姆之沼 | 史莱姆池 → 黏液池 |
| `mod-tome.lua:11447` | A poem written by a... Necromancer? / `_t` | 11401: 一首由……死灵法师？所写的诗歌 | 一首诗歌，作者是……死灵法师？ → 一首……死灵法师写的诗？ |
| `mod-tome.lua:11449` | A poem written for a rogue? / `_t` | 11403: 一首由盗贼所写的诗歌？ | 一首写给某个盗贼的诗歌？ → 写给盗贼的一首诗？ |
| `mod-tome.lua:11477` | a logical analysis of creation, by philosopher Smythen / `entity name` | 11431: 创世传说的逻辑分析，哲学家斯迈森著 | 对创世的逻辑分析，哲学家斯迈森著 → 创世的逻辑分析，哲学家斯迈森著 |
| `mod-tome.lua:16453` | The Dream's End / `_t` | 16391: 噩梦初醒 | 梦的终结 → 梦境终结 |
| `mod-tome.lua:16663` | journal page (kor'pul) / `_t` | 16602: 卡·普尔游记 | 日记书页（卡·普尔） → 日记残页（卡·普尔） |
| `mod-tome.lua:16807` | All Hail Queen Mirvenia the Inspirer! / `_t` | 16747: 尊敬的米雯尼雅女王万岁！ | 鼓舞者米雯尼雅女王万岁！ → 启迪者米雯尼雅女王万岁！ |
| `mod-tome.lua:17772` | a logical analysis of creation, by philosopher Smythen / `_t` | 17724: 创世传说的逻辑分析，哲学家斯迈森著 | 对创世的逻辑分析，哲学家斯迈森著 → 创世的逻辑分析，哲学家斯迈森著 |
| `mod-tome.lua:18316` | If I Should Die Before I Wake / `_t` | 18267: 从噩梦中惊醒，还是在梦魇中永眠？ | 若我死于醒来之前 → 若我在醒来前死去 |
| `mod-tome.lua:18602` | journal entry (old forest) / `_t` | 18554: 古老森林冒险日志 | 日志条目（古老森林） → 日志一则（古老森林） |
| `mod-tome.lua:19864` | Statue of Queen Mirvenia the Inspirer / `_t` | 19815: 智慧王后米雯尼雅的雕像 | 鼓舞者米雯尼雅女王的雕像 → 启迪者米雯尼雅女王的雕像 |
| `mod-tome.lua:26513` | Sticky Smoke / `talent name` | 26478: 粘性烟雾 | 粘性烟雾 → 黏性烟雾 |
| `mod-tome.lua:26514` | Throws a vial of sticky smoke that explodes in radius %d o… / `tformat` | 26479: 向你的敌人投掷一小瓶在半径 %d 码范围内爆炸的粘性烟雾，使他们的视野… | 向你的敌人投掷一小瓶在半径 %d 格范围内爆炸的粘性烟雾，使他们的视野范围减少 %d， 持续5回合。 /   受烟雾弹影响的生物永远不会阻止你潜行，即使通常情况下接近它们会导致无法潜行。 /   使用这个技能不会打破潜行。 → 向你的敌人投掷一小瓶在半径 %d 格范围内爆炸的黏性烟雾，使他们的视野范围减少 %d， 持续5回合。 /   受烟雾弹影响的生物永远不会阻止你潜行，即使通常情况下接近它们会导致无法潜行。 /   使用这个技能不会打破潜行。 |
| `mod-tome.lua:30617` | Fires a special shot based on your currently loaded ammo: / … / `tformat` | 30565: 根据当前装填的弹药进行一次特殊的射击 / 燃烧弹- %d%% 火焰武器伤害… | …用粘稠的沥青包裹目标… → …用黏性沥青包裹目标… |
| `mod-tome.lua:34802` | Slimey Pool / `floorEffect desc` | 34818: 史莱姆地板 | 史莱姆池 → 黏液池 |
| `mod-tome.lua:34803` | The target is walking on slime. Decreasing movement speed … / `_t` | 34819: 目标行走在史莱姆上。减少 20% 移动速度并对任何攻击它的目标造成 2… | 目标行走在史莱姆上。减少 20% 移动速度并对任何近战命中它的生物造成 20 点史莱姆伤害。 → 目标行走在黏液上。减少 20% 移动速度并对任何近战命中它的生物造成 20 点史莱姆伤害。 |
| `mod-tome.lua:37571` | Sticky Pitch / `_t` | 37586: 粘稠沥青 | 粘稠沥青 → 黏性沥青 |
| `mod-tome.lua:37573` | #Target# is covered in sticky, flammable pitch. / `_t` | 37588: #Target#被粘稠易燃的沥青覆盖。 | #Target#被粘稠易燃的沥青覆盖。 → #Target#被黏稠易燃的沥青覆盖。 |
| `mod-tome.lua:38783` | slimey / `_t` | 38796: 史莱姆 | 粘液 → 黏液 |
| `tome-orcs.lua:1057` | ornate gun / `_t` | 1062: 华丽的手枪 | 华丽的枪 → 华丽的蒸汽手枪 |
| `tome-orcs.lua:2190` | why is it down there why is it ANYWHERE / `_t` | 2181: 为什么，他们进来了！他们到处都是！ | 它为什么会在下面？它为什么会出现在任何地方？ → 它怎么会在下面？这东西怎么会存在啊？！ |
| `tome-orcs.lua:2643` | The Shunned Kruk / `_t` | 2633: 隐逸的克鲁克部族 | 遭排斥的克鲁克部族 → 受排挤的克鲁克部族 |
| `tome-orcs.lua:7318` | Time-locked Vault / `_t` | 7286: 时间停止之间 | 时间锁定宝库 → 时锁宝库 |
| `tome-orcs.lua:7640` | The Shunned Kruk / `entity name` | 7608: 隐逸的克鲁克部族 | 遭排斥的克鲁克部族 → 受排挤的克鲁克部族 |
| `tome-cults.lua:4269` | Jaundiced Outlook / `_t` | 4345: 黄疸 | 偏见的看法 → 有色眼镜 |
| `tome-cults.lua:4290` | Zero Gravitas / `_t` | 4366: 零重力 | 零庄重感 → 全无庄重 |
| `tome-ashes-urhrok.lua:12` | Hell has no fury like a demon scorned! / `achievement name` | 13: 地狱逃脱 | 魔受辱，怒胜地狱！ → 恶魔受辱，怒胜地狱！ |

## 实读 DLC 文件指纹

SHA-256 仅锚定本次观察的公开文件字节，不替代来源仓库／commit pin。下列路径相对 DLC 输入根目录。

| 路径 | SHA-256 |
| --- | --- |
| `orcs/tome-orcs/init.lua` | `861fcb6c297112535bd7fef24237f9de27ea4b4bb5884c794114d7455f154881` |
| `orcs/tome-orcs/data/locales/zh_hans.lua` | `51003a67022fade62b0fa2744362b3023e5ceaf2649210a6bb1a16dd7aa2a0b9` |
| `orcs/tome-orcs/data/lore/gem.lua` | `556355e204d6760cbb5e378a17c5fe601ce79fb689c4c8a74e337a78d5eb3186` |
| `orcs/tome-orcs/data/lore/orcs.lua` | `658594985ebc49a65679a21e8fc6396ab0c49c0e28053440dbbf187282f3fabc` |
| `orcs/tome-orcs/data/lore/pocket-time.lua` | `a5f2acd61ec4a5ac80bdd6ae7481d6ec55d8973e496a273e19a922ed7f2782ab` |
| `orcs/tome-orcs/data/zones/town-kruk/objects.lua` | `51e714663d2e6712198767f32f9b7308b87ec840758440b4d5c8530760ab91f1` |
| `orcs/tome-orcs/data/general/objects/boss-artifacts.lua` | `36df9dd238870ae38eb0031eca88284db37f7f855144b8cd373a4e3286514827` |
| `orcs/tome-orcs/data/general/objects/steamgun.lua` | `ec31d31e88ad60683a8556316a9efa29c2897c8fb7dc02ce9d543166a2ea8726` |
| `orcs/tome-orcs/data/zones/pocket-time/zone.lua` | `e9f0b03ecbcd41ea12f4d06689e3ab945a909f7033aed3fc4eb2b83d545aa67e` |
| `orcs/tome-orcs/data/zones/pocket-time/grids.lua` | `37dc6fed04dc92dd16f27b9f0938f6baa7612fbc006047423a367db77867fb85` |
| `orcs/tome-orcs/data/general/encounters/fareast.lua` | `5872355b00b562938913bf45f5793de2b4828bd26e8831969c165dbb5027a677` |
| `orcs/tome-orcs/superload/mod/class/Object.lua` | `581c4f1a1144f3a3f88a458ebc52fa053ac3cf2a6067e97d644e0e8a2d003dff` |
| `cults/tome-cults/init.lua` | `a26acc6da3bdc154fe21434f771ca9c54b190fda1c96b201b63eafc6cd3cc726` |
| `cults/tome-cults/data/locales/zh_hans.lua` | `4c322f7d6636e8a5306007ac90f21dd3006b45c1021e398b5156d0210e2be197` |
| `cults/tome-cults/data/zones/ft-illusory-castle/zone.lua` | `5aaa62fc2e0145ad1b50b34a1543cdefce34acdfdc43f234ce72b2bd88ac9b22` |
| `ashes-urhrok/tome-ashes-urhrok/init.lua` | `6455aebad70e32db818749cba5d16f7b92500e7c267dcc7f6191156b0924db4d` |
| `ashes-urhrok/tome-ashes-urhrok/data/locales/zh_hans.lua` | `dae5cb246eefd60031fd01ce4f5200dd1b28a290e78949c7e9e4629fafa260bd` |
| `ashes-urhrok/tome-ashes-urhrok/data/achievements/all.lua` | `9dac1c92bd16c04a0f5521fd497a09aa363103720888fcbffeba32b458bc456c` |

## 保护项核验索引

每项 target SHA-256（UTF-8 字节）在基线与当前 LuaJIT 加载结果中相同，完整 source/tag/section 及 target 也逐记录相等。长文献的摘要覆盖完整译文，而非只覆盖地名片段。

| 位置 | source | target／完整 target SHA-256 |
| --- | --- | --- |
| `mod-tome.lua:3894` | Wintertide | 霜华月 / `13fcedfcc17977482be5fd223625941b801a2e478703175ae2eed79060df8ca3` |
| `mod-tome.lua:3895` | Allure | 厄流月 / `8998e2b7b5b36b7887cf7ff94bd820e6fad8d9c711f45529b90a6debca51ad3f` |
| `mod-tome.lua:3896` | Regrowth | 复苏月 / `a15a4fd883fc5791c22ecee01185b8a554ceb461ef63d86987db6af0302d415c` |
| `mod-tome.lua:3897` | Time of Balance | 平衡之日 / `51b2b11f1049b49c2d651eab0c19694027b364593e19cb0c86c6423c6b3028b0` |
| `mod-tome.lua:3898` | Pyre | 烈火月 / `e560eb167aab61fce4d9faba382ffca4f89260ae10d9ed0943899148a9f97bff` |
| `mod-tome.lua:3899` | Mirth | 狂欢月 / `031cf2710ff36db61da7b6a5195583b08151f5319e517d0b6c68c4eba66fc7a0` |
| `mod-tome.lua:3900` | Summertide | 炎华月 / `5a1c26883a22d543e8e825f18dc515b7e659dc5b68747eb65e02d3d95927e9e5` |
| `mod-tome.lua:3901` | Flare | 辉耀月 / `0bc45a3b35644afd18861ea3c1f03b457322e472bc5588ff25c90983885f5779` |
| `mod-tome.lua:3902` | Dusk | 黄昏月 / `32982f5ac3c86d06ac55cba53e5a559c9e18002e24c20fee4d38f1f64e6bd20f` |
| `mod-tome.lua:3903` | Time of Equilibrium | 均衡之日 / `a0d79622574a58f02dc976e80232403e91cf691819512ac96cfa96ceb6c51868` |
| `mod-tome.lua:3904` | Haze | 混沌月 / `2f6b89f719dd070489f522a315d447f06f74bf602d6e53b8b777c730ca3224d7` |
| `mod-tome.lua:3905` | Decay | 凋零月 / `2fc0686278210dbbd7130d9301c1770a071b49198b35ba154a34c25d3f1ceec2` |
| `mod-tome.lua:9342` | A huge tooth taken from the Mouth, in the Deep Bellow. | 一颗取自深渊咆哮中大嘴怪的巨大牙齿。 / `94f06b0fc1ded89e321ee8853460e3f23338333aaa10939f30c698fc81f1bb03` |
| `mod-tome.lua:9345` | These blackened boots have lost all vestiges of any former glory they might… | 这些熏黑的靴子已经失去昔日的全部荣耀。如今，它们见证着深渊咆哮的腐化及其力量。 / `84d197d700bdc041a8d40581f65c3b9cf1db0600112a4b41cc9cdba752853642` |
| `mod-tome.lua:12631` | Voratun Hammer of the Deep Bellow | 深渊咆哮沃瑞钽锤 / `cba5bfb0f4dcb8eabfa4a5b719d35bb08556da0fc4cdff57e5e24d9b0b8c69eb` |
| `mod-tome.lua:12973` | thick coral plate | 厚重的珊瑚板 / `275532f86384c1890bf44b251732dd8d9a93dbdf2d36ca80574d3d2a39cd5082` |
| `mod-tome.lua:16324` | Deep Bellow excavation report 1 | 深渊咆哮挖掘报告 1 / `84ad92e6a67f848eb66afe21b143e97e45e104009ba26b4ec116031ef9651c54` |
| `mod-tome.lua:16338` | Deep Bellow excavation report 2 | 深渊咆哮挖掘报告 2 / `8b5c1e196ad20bfaa0337373b9329bee87a6ec8b52db5e82490fb47268ccd26d` |
| `mod-tome.lua:16352` | Deep Bellow excavation report 3 | 深渊咆哮挖掘报告 3 / `f24d0fe8e298bbd6997240ede6600c1835c9282a478128976c849df00a497857` |
| `mod-tome.lua:20179` | Maybe it is time for you to start an adventurer's career. Deep below the Ir… | 也许是你开始冒险生涯的时候了，在钢铁王座山脉的深处有个叫深渊咆哮的地下城。 / `c6eda71b72192e4801d031c0562826e5385c53de73108ef3f77d44261d949ba2` |
| `mod-tome.lua:38148` | I have heard a dwarf whispering about some abomination in the deep bellow. | 我听到有个矮人正悄悄谈论深渊咆哮里的某种憎恶。 / `6b2ef7cd340eedcdb684aa46e43fca0f373e39e7c1cb2b5de7d4ac2ac53d9ee1` |
| `mod-tome.lua:38162` | Deep Bellow excavation report %d | 深渊咆哮挖掘报告 %d / `75d6b540d13227eb3e17f939a894938af7cfb80a965cb1c6b0e44b27a9241314` |
| `mod-tome.lua:38171` | The Deep Bellow | 深渊咆哮 / `108d1096a4acf88e8eb95087a2ed9cced5828c1d9c79212b57533e6b7c260f5c` |
| `mod-tome.lua:40322` | The Deep Bellow | 深渊咆哮 / `108d1096a4acf88e8eb95087a2ed9cced5828c1d9c79212b57533e6b7c260f5c` |
| `tome-orcs.lua:2960` | <? Lore.init_pocket_time_data() ?>Once upon a time, there was a Halfling al… | <? Lore.init_pocket_time_data() ?>从前，有个半身人炼金术… / `0aa6edb4262c1b0ba1e5761381d0ad3653fd75ea4a3e7f9c0a35d4015f5f4091` |

## 冻结前“黏液”字形收口（宿主追加授权）

前轮从首轮候选继续，将 31 条运行译文中的 48 处“粘液”改为“黏液”（核心 29、Orcs 2），当时合计 61 条 Lua target 变动。最新补充只执行六个精确键：三处同类“粘稠→黏稠”，另按指定文本修订黏液传送说明、黏性烟雾首行和触手描述。其中四键已在前轮 61 条内，仅 viscous slime 和妻子描述新增两键，最终为 63 条；追加三句不另增计数。下表收口索引扩为 33 条（核心 31、Orcs 2），另一个烟雾键已计入首轮 30 条。两个既有 Shunned Kruk 术语行沿用首轮稿，本轮不写术语。

### 分布、语境与术语对齐

| section | 条目数 | 固定／公开源码语境 |
| --- | --- | --- |
| `mod-tome/data/damage_types.lua` | 1 | 固定核心 :3704–3725，MUCUS 地面物质对应 natural mucus；仍为自然黏液，type/MUCUS、POISONED 与友方失衡恢复代码不动。 |
| `mod-tome/data/general/npcs/horror.lua` | 1 | 固定核心 :554–557，oozing horror 的绿色 slime 物质描述；生物自身名称、亚型不动。 |
| `mod-tome/data/general/objects/elixir-ingredients.lua` | 1 | 固定核心 :350，尸妖灵质未鉴定名 viscous slime，最新裁决仅将“粘稠的黏液”改为“黏稠的黏液”；相邻 Cloudy and thick 描述保留。 |
| `mod-tome/data/general/objects/world-artifacts.lua` | 3 | 固定核心 :4602、4642 的图腾／石柱渗出 slime；:6508–6509 的 slimy gloves 明说覆有浓厚绿色液体；仅材料／表面黏液字形；最新裁决将 :12962 同一短语对齐为“黏稠的黏液”。 |
| `mod-tome/data/talents/gifts/gifts.lua` | 2 | 固定核心 :38，wild-gift/mucus 技树名与铺设 natural mucus 的简介。 |
| `mod-tome/data/talents/gifts/mucus.lua` | 10 | 固定核心 :27、78–83、146–148、180、207–209、259–264、270、299、313–315。MUCUS 状态铺设 DamageType.MUCUS (:48–53,:71)，Living Mucus 从地面生成有 is_mucus_ooze 的召唤物 (:189–239)，Oozewalk 检查同类地面 (:286–305)。先更正名词字形，最新裁决另按指定三行改写 Oozewalk 说明，保留伙伴／探戈、软泥怪和“史莱姆喷吐”。 |
| `mod-tome/data/talents/gifts/ooze.lua` | 1 | 固定核心 :54–58，bloated ooze 的 flesh/oozing 描述，中文原来将渗出物写作粘液；不新增物质判定、不改生物名，只更正现有名词字形。 |
| `mod-tome/data/talents/gifts/oozing-blades.lua` | 1 | 固定核心 :179–180，触发已有 mucus ooze 喷吐的说明；抗性、概率和自然力量条件不变。 |
| `mod-tome/data/talents/gifts/slime.lua` | 1 | 固定核心 :43–46，喷吐及弹射的是 slime 物质；技能名 Slime Spit、伤害类型 BOUNCE_SLIME/NATURE 及既有“史莱姆”标签不动。 |
| `mod-tome/data/talents/gifts/summon-melee.lua` | 2 | 固定核心 :25、56，Jelly Spread 的物质铺地消息和 caustic jelly 说明；不把此物质硬统一为 MUCUS 机制，仍保留原伤害／持续时间公式和名称。 |
| `mod-tome/data/texts/unlock-wilder_oozemancer.lua` | 1 | 固定核心 :22–34，特性表并列 oozes/slimes/mucus/moss；只改 mucus 的粘液，软泥、史莱姆、苔藓与全部 markup 保留。 |
| `mod-tome/data/timed_effects/physical.lua` | 5 | 固定核心 :2736–2746，MUCUS 状态、mucus 亚型、描述与 +/-Mucus；on_timeout 调用 T_MUCUS，同源名词五个字段一并对齐。 |
| `mod-tome/data/zones/dreams/npcs.lua` | 1 | 固定核心 :103，妻子变形后的 Mucus and slime 分泌物；最新裁决仅将“黏液和粘稠的液体”改为“黏液和黏稠的液体”。 |
| `mod-tome/data/zones/grushnak-pride/grids.lua` | 1 | 固定核心 :27–34，SLIME_TUNNELS 入口名 entrance to a slimy pit 与 slime 图像；地形名称仅作黏液坑入口字形更正。 |
| `tome-orcs/data/zones/slumbering-caves/npcs.lua` | 2 | 公开 Orcs :162–165，OOZING_TENTACLE 的名字 oozing tentacle 与 Ooze pours out 描述两条；统一黏液触手，最新裁决将描述定为“黏液从这条恶心的触手中涌出。”；实体定义不改，DLC 来源未 pin。 |

source_tag 分布：`damage type=1`、`talent type=1`、`talent name=3`、`effect subtype=1`、`entity name=2`、`tformat=9`、`logPlayer=1`、`_t=15`（新增两键均为 `_t`，合计 33 条）。按这些标签及 section 精确核证，没有按英文同词跨类改名。

前轮术语对齐检查：`terminology/*.tsv` 中，31 个 source/source_tag 键无既有对应行；也没有“粘液”旧字形。故没有可同步修改的 mucus 专条，未为字形更正新增术语条目；通用 slime／生物／伤害类条目保持。本次明确保留自然黏液的原标签身份，仅将同一中文词形改字，不把既有史莱姆伤害、史莱姆生物名或软泥怪类别换成黏液。

残留检查以 manifest 的 11 份规范运行 Lua 为分母，全部“粘液”字形残留为 0，术语 TSV 为 0；现役 Lua／TSV 的“无尽深渊”残留也为 0。原始文件全文检索仍有 **1 处** `mod-tome.copy.lua:42` 的自然属性随机名称 `syllablesStart`，是明确保留的 copy 代码块，未经修改。该保留项不属于 31 条 `t(...)` 运行译文，不能宣称所有 Lua 字节的“粘液”残留为 0。`mod-tome.copy.lua`、`engine.copy.lua`、`_tdef_append.lua`、`_not_merged.lua` 均与批次基线逐字节一致；两组保护项及珊瑚板共 25 条记录仍完全一致。

### 33 条逐项更正索引

核心源文件行号均指固定 commit `624a67329fe2ad440c5b344785a9c73fcf22ae63`；Orcs 行号指实读公开树。表内长文本保留 source 起句以定位完整运行键；除注明的最新裁决外，target 只发生给定词形替换，次数覆盖整个多行 target。

| 当前位置 | section 内 source／source_tag | 源码行 | 改前 → 定稿／次数 |
| --- | --- | --- | --- |
| `mod-tome.lua:7084` | natural mucus / `damage type` | `data/damage_types.lua:3704` | 自然粘液 → 自然黏液 |
| `mod-tome.lua:8287` | A massive, amorphous blob of green slime crawls on the ground towards you. Eyes drift through the vi… / `_t` | `data/general/npcs/horror.lua:557` | 一团巨大的、无定形的绿色粘液在地面上向你爬来。一只只眼睛在这团黏稠物质中游移，搜寻潜在的猎物。 → 一团巨大的、无定形的绿色黏液在地面上向你爬来。一只只眼睛在这团黏稠物质中游移，搜寻潜在的猎物。 |
| `mod-tome.lua:11097` | viscous slime / `_t` | `data/general/objects/elixir-ingredients.lua:350` | 粘稠的黏液 → 黏稠的黏液（最新新增键） |
| `mod-tome.lua:12958` | This totem of ancient stone oozes a thick slime from myriad cracks. Nonetheless, you sense great pow… / `_t` | `data/general/objects/world-artifacts.lua:4602` | 这个古老的石制图腾的石缝里不断涌出粘液。尽管如此，你仍能感受到它的巨大能量。 → 这个古老的石制图腾的石缝里不断涌出黏液。尽管如此，你仍能感受到它的巨大能量。 |
| `mod-tome.lua:12962` | This massive stone pillar drips with a viscous slime. Nature's power flows through it, obliterating … / `_t` | `data/general/objects/world-artifacts.lua:4642` | 这根巨大的石柱滴落着粘稠的粘液。自然之力在其中奔涌，湮灭周围的一切魔法…… → 这根巨大的石柱滴落着黏稠的黏液。自然之力在其中奔涌，湮灭周围的一切魔法…… |
| `mod-tome.lua:13168` | slimy gloves / `_t` | `data/general/objects/world-artifacts.lua:6508` | 粘液覆盖的手套 → 黏液覆盖的手套 |
| `mod-tome.lua:24990` | mucus / `talent type` | `data/talents/gifts/gifts.lua:38` | 粘液 → 黏液 |
| `mod-tome.lua:24991` | Cover the floor with natural mucus. / `_t` | `data/talents/gifts/gifts.lua:38` | 用自然粘液覆盖地面。 → 用自然黏液覆盖地面。 |
| `mod-tome.lua:25207` | Mucus / `talent name` | `data/talents/gifts/mucus.lua:27` | 粘液 → 黏液 |
| `mod-tome.lua:25208` | For %d turns, you lay down mucus where you walk or stand. / `tformat` | `data/talents/gifts/mucus.lua:78` | 粘液 → 黏液，共 7 处；其它字节不变 |
| `mod-tome.lua:25220` | Calling upon nature, you cause the ground to erupt in an radius %d acidic explosion, dealing %0.1f a… / `tformat` | `data/talents/gifts/mucus.lua:146` | 粘液 → 黏液，共 3 处；其它字节不变 |
| `mod-tome.lua:25229` | Living Mucus / `talent name` | `data/talents/gifts/mucus.lua:180` | 粘液伙伴 → 黏液伙伴 |
| `mod-tome.lua:25230` | %s's mucus ooze / `tformat` | `data/talents/gifts/mucus.lua:207` | %s的粘液软泥怪 → %s的黏液软泥怪 |
| `mod-tome.lua:25231` | It's made from mucus and it's oozing. / `_t` | `data/talents/gifts/mucus.lua:209` | 它由粘液构成，还在不断往外渗。 → 它由黏液构成，还在不断往外渗。 |
| `mod-tome.lua:25232` | Your mucus is brought to near sentience. / `tformat` | `data/talents/gifts/mucus.lua:259` | 粘液 → 黏液，共 6 处；其它字节不变 |
| `mod-tome.lua:25243` | Oozewalk / `talent name` | `data/talents/gifts/mucus.lua:270` | 粘液探戈 → 黏液探戈 |
| `mod-tome.lua:25244` | You can only Oozewalk from one area of mucus to another. / `logPlayer` | `data/talents/gifts/mucus.lua:299` | 你只能从粘液传送到另一处粘液。 → 你只能从黏液传送到另一处黏液。 |
| `mod-tome.lua:25245` | You temporarily merge with your mucus, cleansing yourself of %d physical or magical detrimental effe… / `tformat` | `data/talents/gifts/mucus.lua:313` | 前轮“粘液→黏液”3 处；最新裁决三行全文见下方六键表，缩进、换行及占位符保持 |
| `mod-tome.lua:25257` | It's made from your own flesh and it's oozing. / `_t` | `data/talents/gifts/ooze.lua:58` | 它由你自己的血肉构成，还在不断渗出粘液。 → 它由你自己的血肉构成，还在不断渗出黏液。 |
| `mod-tome.lua:25321` | Surround yourself with natural forces, ignoring %d%% nature resistance of your targets. / `tformat` | `data/talents/gifts/oozing-blades.lua:179` | 你的周围充满了自然力量，忽略目标 %d%% 的自然伤害抗性。 /   同时，每次你使用自然力量造成伤害时，有 %d%% 概率你的一个粘液软泥怪会向目标释放喷吐，这个攻击不消耗时间。 → 你的周围充满了自然力量，忽略目标 %d%% 的自然伤害抗性。 /   同时，每次你使用自然力量造成伤害时，有 %d%% 概率你的一个黏液软泥怪会向目标释放喷吐，这个攻击不消耗时间。 |
| `mod-tome.lua:25387` | Spit slime at your target doing %0.1f nature damage and slowing it down by 30%% for 3 turns. / `tformat` | `data/talents/gifts/slime.lua:43` | 粘液 → 黏液，共 2 处；其它字节不变 |
| `mod-tome.lua:25673` | @source@ oozes over the ground!! / `_t` | `data/talents/gifts/summon-melee.lua:25` | @source@在地上散布粘液！！ → @source@在地上散布黏液！！ |
| `mod-tome.lua:25674` | Ooze over the floor, spreading caustic jelly in a radius of 1 lasting %d turns and dealing %d nature… / `tformat` | `data/talents/gifts/summon-melee.lua:56` | 在 1 格范围内的地板上散布腐蚀性的粘液，持续 %d 回合，每回合对范围内所有敌对生物造成 %d 自然伤害。 → 在 1 格范围内的地板上散布腐蚀性的黏液，持续 %d 回合，每回合对范围内所有敌对生物造成 %d 自然伤害。 |
| `mod-tome.lua:34629` | The long Nature's hatred of all arcane forces has managed to create Oozemancers as the ultimate answ… / `_t` | `data/texts/unlock-wilder_oozemancer.lua:22` | 粘液 → 黏液，共 1 处；其它字节不变 |
| `mod-tome.lua:37378` | mucus / `effect subtype` | `data/timed_effects/physical.lua:2740` | 粘液 → 黏液 |
| `mod-tome.lua:37379` | Mucus / `_t` | `data/timed_effects/physical.lua:2737` | 粘液 → 黏液 |
| `mod-tome.lua:37380` | You lay mucus where you walk. / `tformat` | `data/timed_effects/physical.lua:2738` | 在你行走过的地方留下粘液。 → 在你行走过的地方留下黏液。 |
| `mod-tome.lua:37381` | +Mucus / `_t` | `data/timed_effects/physical.lua:2743` | +粘液 → +黏液 |
| `mod-tome.lua:37382` | -Mucus / `_t` | `data/timed_effects/physical.lua:2744` | -粘液 → -黏液 |
| `mod-tome.lua:38317` | Your wife has been turned into a giant, bloated form that towers above you. Mucus and slime… / `_t` | `data/zones/dreams/npcs.lua:103` | 黏液和粘稠的液体 → 黏液和黏稠的液体；其余字节不变（最新新增键） |
| `mod-tome.lua:38517` | entrance to a slimy pit / `entity name` | `data/zones/grushnak-pride/grids.lua:29` | 粘液坑入口 → 黏液坑入口 |
| `tome-orcs.lua:7446` | oozing tentacle / `entity name` | `data/zones/slumbering-caves/npcs.lua:163` | 粘液触手 → 黏液触手 |
| `tome-orcs.lua:7447` | Ooze pours out of this disgusting tentacle. / `_t` | `data/zones/slumbering-caves/npcs.lua:165` | 粘液从这个恶心的触手中渗出。 → 黏液从这条恶心的触手中涌出。 |

本次补充实读 DLC 指纹：`orcs/tome-orcs/data/zones/slumbering-caves/npcs.lua` SHA-256 `8833be87b250426579319bb7177e0e33a6b5108f64db45103c5045562ad47556`；这不构成版本 pin。

### 最新合并裁决：本轮精确六键

冻结指令为 `.artifacts/i18n/proper-names-20261204/fix-round-two.txt` 的末尾补充；下表为本轮最终文本，未扩大到其它句子。

| 运行键定位 | 本轮定稿／核验依据 |
| --- | --- |
| `mod-tome.lua:11097` viscous slime | “黏稠的黏液”；固定核心 `data/general/objects/elixir-ingredients.lua:350`。 |
| `mod-tome.lua:12962` This massive stone pillar drips… | 仅“粘稠的黏液”→“黏稠的黏液”；固定核心 `data/general/objects/world-artifacts.lua:4642`。 |
| `mod-tome.lua:38317` Your wife has been turned… | 仅“黏液和粘稠的液体”→“黏液和黏稠的液体”；固定核心 `data/zones/dreams/npcs.lua:103`。 |
| `mod-tome.lua:25245` You temporarily merge with your mucus… | 三行依次为“你暂时与自己的黏液融为一体，清除身上 %d 个物理或魔法负面效果。”／“然后，你可以闪现到能看到、在射程内且被黏液覆盖的格子。”／“你必须站在自己的黏液上才能使用，行动耗时仅为通常的 %d%%。”；固定核心 `data/talents/gifts/mucus.lua:283–315`，核验负面效果过滤、起点／终点黏液条件及耗时参数，保留“黏液探戈”。 |
| `mod-tome.lua:26514` Throws a vial of sticky smoke… | 仅首行为“你向敌人投掷一小瓶黏性烟雾，烟雾在半径 %d 格内爆开，使敌人的视野范围减少 %d 格，效果持续 5 回合。”；第二、三行逐字保持。固定核心 `data/talents/misc/npcs.lua:2924–2935`，占位符仍依次传入半径、视野减少量。 |
| `tome-orcs.lua:7447` Ooze pours out of this disgusting tentacle. | “黏液从这条恶心的触手中涌出。”；实读 Orcs `data/zones/slumbering-caves/npcs.lua:162–165`，DLC 来源仍未 pin，文件指纹沿用上文。 |

B 路关于药弹速记句及职业解锁句的两点说明涉及原有动词／量词，属于基线意见，超出本轮直接黏液／烟雾六键范围，保留原句。其它普通黏／粘动词、物料描述、用户保护项均未顺改。

### 宿主函数读取探针（前轮记录）与本轮检查

宿主已生成的 `.artifacts/i18n/proper-names-20261204/precheck/publish-runtime-probe.lua` 在前轮已以固定 LuaJIT 复跑（退出 0）；本轮保留此既有记录，未重跑探针：

```bash
env LUA_PATH="$TOME_LUAROCKS_ROOT/share/lua/5.1/?.lua;$TOME_LUAROCKS_ROOT/share/lua/5.1/?/init.lua;;" \
  LUA_CPATH="$TOME_LUAROCKS_ROOT/lib/lua/5.1/?.so;;" \
  "$TOME_LUAJIT" .artifacts/i18n/proper-names-20261204/precheck/publish-runtime-probe.lua
```

实际输出：`Vault depth 1: 时锁宝库`、`华丽的蒸汽手枪`、`厚重的珊瑚板`。脚本还断言第 2、3 层返回译后的 Pocket of Distorted Time，断言指定 Cults 层名可以读取；未鉴定名经 getUnidentifiedName 返回 unided_name。该探针执行了抽取的名称函数／翻译读取断言，证明有限输入下的函数结果；不是完整实机 UI、地图渲染或物品窗口验收。脚本包含其它旧 locale 对照，不能把其中旧文本当成本批实际规范 target。
探针脚本 SHA-256：`3cd8e00c80e2edf422bdcbba201aa9712e5daec04763cd6494b055849037340c`。

前轮 31 条名词字形更正已经过逐记录核验；本轮再用 manifest 对应 LuaJIT 加载修改前后四份 Lua，确认恰好六条 target 变化，其余记录字段（含 source／tag／section／参数／special）、占位符顺序、行号、缩进及换行不变；烟雾后两行保留。前轮其它 Lua／TSV 字节及 index 均未改。本轮四条既有键修订、两条新增键，最终全批为 63 条 target 变更。严格 lint 检查 30317 条，0 errors、0 warnings；`git diff --check` 及本文 no-index 空白检查通过。doctor 通过，仍提示三个 DLC 来源未固定。宿主继续负责最终严格 proposal、独立复审及完整门禁；本轮没有 stage／commit／STATE 写入。
