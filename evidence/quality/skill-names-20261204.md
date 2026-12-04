# 0582 技能、状态、伤害类型和实体子类型：EXECUTOR 证据

本记录对应 `.ai/task/skill-names-20261204/{SPEC,PLAN}.md`，基线为本次运行开始时的 HEAD `ad5b00d5a5741a85c85c55b4217478800369529c`。仅修改五份同源运行 Lua、两份既有术语 TSV 和本证据。没有修改第六批、规则、历史证据、任务记录或状态；没有暂存、提交、推送或派发 agent。

## 来源与判定边界

- 以下 `core:` 均指 manifest 固定核心提交 `624a67329fe2ad440c5b344785a9c73fcf22ae63` 下的 `game/modules/tome/`；引擎路径另完整列出。实际核心工作树 HEAD 为 `a8fcbf20bab14ed757b7c7da2ab3e32e12ccf67c`，本轮通过 Git 对象导出固定树读取，没有使用该工作树替代固定版本。
- `Orcs:`、`Cults:`、`Ashes:` 分别指 SPEC 指定的公开源码树中 `orcs/tome-orcs/`、`cults/tome-cults/`、`ashes-urhrok/tome-ashes-urhrok/`。三者源码版本、仓库和 commit **未固定**；manifest 的提取快照不是源码 pin。下文记录本轮实际读到的定义和消费者，末尾另保留文件哈希作为核验锚点。
- 名称选择是 EXECUTOR proposal；表中机制有定义及消费证据支持。宿主补充 Possessors 分发包后，A5 的“来源不足、保持原译”结论已撤回并由下文实证替换；该组件仍无 manifest 活动源码映射，不改变发布范围，仓库译文另由宿主双审。
- `Possessors 包:` 指 SPEC 补充的随游戏分发 `tome-possessors.teaa`（具体只读输入路径见 SPEC），SHA-256 为 `ba0ae8fad408424d43c14f38a36ee388af3331a92f89c039abe95287be39e935`。本轮重算匹配；`init.lua:1–32` 标明 GPL v3 or later、DarkGod、`version={1,7,4}`。包的实际内容可核验，但源码版本未由 manifest 固定；包内声明版本不等于固定源码 commit。全程只读读取 zip 成员，没有修改源包或 manifest。
- 源码核验是静态分析；I18N 探针只验证译文查询和格式拼接，没有运行完整游戏或声称实机验收。

## A 档逐组处理

| 组 | 改前 → 本轮结果 | 定义、消费与关联处理 |
| --- | --- | --- |
| A1 Indiscernible Anatomy / Anatomyblabla | 难以辨认的解剖结构 → **无定形躯体** | `core:data/talents/gifts/malleable-body.lua:84–103` 器官融合，每级增减 `ignore_direct_crits=15`；`data/talents/gifts/ooze.lua:250–275` 器官要害模糊，另有目盲、毒、病、流血免疫。消费 `data/damage_types.lua:130–155` 按比例扣减额外暴击倍率，不是降低暴击发生率。两个名称同译，blabla 的 source 原样保留。旧版描述首句改为“你体内的器官融合在一起，削弱了暴击对你的伤害”；已有数值句正确，保持。命中 `terminology/talents.tsv` 的 Anatomyblabla 既有行。 |
| A2 Highborn's Bloom | 高等人类之绽放 → **高裔绽放** | `core:data/talents/misc/races.lua:116–166` 属 higher 种族树，调用 `EFF_HIGHBORN_S_BLOOM`；`timed_effects/other.lua:1940–1954` 设置 `zero_resource_cost`；`class/Actor.lua:5836,6488` 仍检查启动资源，但跳过实际扣费。名称没有治疗含义，未采用易与治疗混淆的“生命绽放”。技能与状态两键同步；保留种族“高等人类”及其由孔克雷夫赋予内在魔法的说明。没有额外同源具名日志，通用技能日志读 `ab.name`（`class/Actor.lua:6030`）。 |
| A3 Mind Drones / Mind Drone / mind drone；drone 亚型 | 精神无人机械 → **精神无人机**；无人机械 → **机器人** | `Orcs:data/talents/steam/thoughts-of-iron.lua:53–109` 发射五架飞行装置，`DamageType.MIND_DRONE`；`data/damage_types.lua:201–210` 对敌人施加六回合 `EFF_MIND_DRONE`；`timed_effects/mental.lua:78–93` 设置技能失败率、恐惧和睡眠免疫减值。同步技能、状态、伤害类型、技能说明、钻入/摆脱日志。按全库实际键扫描，未找到第二组件的相同 Mind Drone 状态键。`general/npcs/steam-drone.lua:24–61` 是八腿双旋锯地面机械，故亚型用“机器人”，独立实体“蒸汽机器人”保留。既有 Mind Drones 术语先更新 target 和 notes，保留历次裁决来由。`tome-orcs.lua:4596–4597` 的飞爪无人机械是独立 Grappling Hook 装置，不按词形替换。 |
| A4 Psychic Lobotomy / Lobotomized (confused) | 心灵脑叶切除 → **心智切除**；脑叶切除（混乱） → **心智受损（混乱）** | `core:data/talents/psionic/psychic-assault.lua:61–105` 对高级心智功能施加伤害、灵巧惩罚和混乱；`timed_effects/mental.lua:2117–2140` 实际消费 `confused` 与 `inc_stats[CUN]`，状态激活时投射精神伤害。技能说明保留损害高级心智功能的机制，状态保留“混乱”标签。同步 lobotomy 抵抗日志、`+/-Lobotomized`、discharge 的射程技能列表（`psionic/discharge.lua:106`）和 Orcs Scattermind 随机调用列表（`Orcs:general/objects/world-artifacts.lua:634–637`）；gain/lost 现有“高级精神功能受到破坏／恢复神智”语义正确，保留。既有 Psychic Lobotomy 术语同步。 |
| A5 Writhing Psionic Mass | 扭动灵能团 → **灵能畸体**（技能与状态） | **confirmed**。`Possessors 包:data/talents/psionic/deep-horror.lua:124–149` 的 action 对自身施加 `EFF_WRITHING_PSIONIC_MASS`，没有创建或召唤实体；英文及动作均指自身物质肉身受灵能扭曲。`data/timed_effects.lua:485–504` 写入 `resists.all` 与 `ignore_direct_crits`，gain/lost 也描述同一身体扭曲及恢复，现有这两条日志正确保留。先改 talents.tsv 既有行，再同步 talent name / _t 两键。`:140` 的解状态过滤是 `type="physical", status="detrimental"`，固定 `core:class/Actor.lua:7144–7182` 逐类型/正负状态匹配后 dispel，因此仅解物理负面状态；英文 tooltip `:146` 的 physical or mental 与可核代码不符，译文改为“最多可以移除 %d 个物理负面效果”。另外，`ignore_direct_crits` 的固定核心消费者 `core:data/damage_types.lua:130–155` 降低额外暴击伤害，不是降低暴击率；同时修正技能说明和状态长说明，不照抄包内 chance 文字。技能四个占位符 `%d / %d%% / %d%% / %d`、状态两个占位符及全部英文 source/tag/换行保留。 |
| A6 Unstoppable Nature | 势不可挡的自然 → **自然无阻** | `core:data/talents/gifts/oozing-blades.lua:126–183` 持续技能提供自然抗性穿透，freespit 让自身召唤的黏液软泥怪免费喷吐。实际消费者 `data/damage_types.lua:692–695` 对存活目标、自然之赐伤害、每回合未触发作判断后直接调用 freespit，**没有消费 getChance 或进行随机检定**。现有说明的“%d%% 概率”与该消费者不符，记为 pending 的既有说明问题；本批保留数值占位符和名称修订范围，没有自行删除概率参数。邻居 Oozebeam、Natural Acid、Mind Parasite 没有具名回指此技能。 |
| A7 Overpower | 强力压倒 → **强力压制** | `core:data/talents/misc/npcs.lua:2477–2530` 一次武器攻击加两次盾击，末击命中后按命中对物理豁免尝试击退四格。全库名称碰撞扫描发现 `Dominate` 已为“压制”（`mod-tome.lua:24557`），因此采用更明确的“强力压制”；Overwhelmed、Pinned Down 的既有状态名不扩改。`You cannot use Overpower without a shield!` 现译“必须装备一面盾牌施展该技能”没有旧名，保留；物品 keyword `overpower`“超载”是另一词缀，保留。 |
| A8 Twist the Knife | 伤口拧刀 → **绞刃** | `core:data/talents/cunning/dirty.lua:151–227` 普通近战命中后，延长有限个负面效果，并相应缩短有益效果；代码不要求匕首，也没有真把刀刃扭曲的机制。用简短动作名承接“加深痛苦”意象。三条效果延长/剥除/干扰日志均动态读取目标状态名，没有硬编码旧技能名，保留。全库未见另一个同源具名引用。 |
| A9 Startling Shot | 惊吓射击 → **惊魂射击** | `Orcs:data/talents/steam/gunslinging.lua:94–130` 故意射失，施加三回合 `EFF_STARTLING_SHOT`；精神豁免失败时后退两格，下一次命中射击伤害提升。不是直接命中伤害技，也不是新增 fear 状态。说明保留故意射失逻辑；状态 Startled 的“惊讶”及已有射失日志不含旧技能名，保留。 |
| A10 Voltaic Bolt | 伏特电箭 → **电弧箭** | `Orcs:data/talents/steam/other.lua:1209–1233` 使用闪电弹道和 LIGHTNING 投射，伤害随蒸汽强度变化；`:1290` 为 Voltaic Sentry 生成的炮台学习同一 `T_TINKER_VOLTAIC_BOLT`。调用时的通用技能名来自同一 talent；没有独立硬编码的“伏特电箭”日志。Voltaic Shell、Voltaic Sentry 是独立实体，不按 voltaic 词形扩改。 |
| A11 Toxic Shell | 毒性弹 → **剧毒炮弹** | `Orcs:data/talents/steam/other.lua:1817–1860` 使用蒸汽枪射击，100% 枯萎武器伤害，重金属中毒和减速，并非生成毒气云。同步技能、工匠配方显示名（`data/tinkers/explosive.lua:357`）、`%s toxic shell` 分级物品名（`general/objects/tinkers/explosive.lua:344–353`）；关联说明称“特殊剧毒弹药”。邻居 Flare Shell 为“闪光炮弹”，保留。Chemical Warfare 的 `Fire a toxic shell`（`:108`）是同词普通弹丸描述、实际为酸伤加瘴气云，保留“毒气弹”，不误套本技能机制。 |
| A12 Retch / Retched | 腐秽呕吐 → **腐秽喷吐** | `core:data/talents/undeads/ghoul.lua:93–141` 呕吐于周围地面形成区域；`data/damage_types.lua:2608–2678` 对不死族或 `retch_heal` 生物治疗，其他生物受枯萎伤害，并分别有概率移除负面/有益物理效果。`timed_effects/magical.lua:4585–4599` 的 Retched 只抵消食尸鬼站在自己呕吐区域内的速度惩罚，不是“被吐中”的通用减益。同步技能、状态、`+/-Retched`、两处种族说明和 Curse of Corpses 中技能引用。保留施放日志 VOMITS 的呕吐意象、站在/离开呕吐物日志、普通叙事 retch。既有 Retch 术语同步。 |
| A13 Harassed | 被骚扰 → **遭袭扰** | `core:data/talents/cursed/endless-hunt.lua:96–150` Harass Prey 对追踪目标施加 `EFF_HARASSED`；`timed_effects/mental.lua:682–699` 通过 `inc_damage.all` 降低造成的伤害。与既有“袭扰猎物”一致，同步状态名、长说明、gain/lost 及 `+/-` 六键；长说明明确是造成的伤害降低。其他普通骚扰及 Orcs 机械臂 harassed 语境不改。 |
| A14 Curse of Defenselessness | 无防备诅咒 → **失防诅咒** | `core:data/talents/corruptions/curses.lua:21–51` 不可豁免地降低闪避及所有豁免；`timed_effects/magical.lua:970–985` 写入 `combat_def` 和三类 `combat_*resist`。同步技能、状态、Blighted Summoning 的果冻怪能力列表（source 拼作 Defencelessness，原键保留）及 `Ashes:data/talents/corruptions/demon-seeds.lua:883–899` 的随机诅咒列表。两份既有 TSV 行同步。Breach“破防”、exposing“破势”各有独立机制与授权保护，不改。 |
| A15 Abyssal Shroud | 深渊裹幕 → **深渊帷幕** | `core:data/talents/misc/horrors.lua:182–221` 创建范围地面效果；`data/damage_types.lua:3386–3408` 清除光照、投射暗影伤害并施加状态；`timed_effects/magical.lua:2099–2117` 降低光照范围和暗影抗性。同步技能、状态及 `+/-` 四键；技能说明已用“暗影帷幕”，邻近 Curse of Shrouds/虚弱帷幕/消逝帷幕/死亡帷幕均保持一致。Elvala 的 Shroud 世界观屏障、装备 Frozen Shroud 不属于本技能。 |
| A16 Burning Phosphorous | 燃烧的磷 → **磷火灼烧** | `Orcs:data/damage_types.lua:381–399` 的 PHOSPHOROUS 根据 Incendiary Powder 分支施加 `EFF_BURNING_PHOSPHOROUS`；`timed_effects/physical.lua:1197–1245` 造成持续火伤、后续射击额外火伤、降护甲及低生命恐惧触发。装备/弹药驱动的状态名用“灼烧”；状态说明原有燃烧化学物、持续伤害和后续射击语义保留。上游 Phosphorous 拼写及 ID 原样保留，不改成另一英文键。 |
| A17 Piloted | 被驾驶中 → **有人驾驶** | `Orcs:data/timed_effects/other.lua:403–435` 状态作用于机械蜘蛛；激活时移除驾驶员实体、将玩家控制切至蜘蛛，解除/死亡时恢复驾驶员。采用从被驾驶对象观察的“有人驾驶”，长说明同步为“当前有驾驶员操控”。Direct Control buff 和日志机制保留。 |
| A18 special death fragment | 被涂抹到所有时空之中 → **被抹散至无尽时空之中** | `core:data/timed_effects/other.lua:600–622` 的 DAMAGE_SMEARING 超时伤害用该片段调用 `takeHit`；`class/interface/PartyDeath.lua:122–132` 将它放入死亡主语和地点间。只改该 `_t`，不扩改其他 smeared 普通文本。拼接实测见下文。 |
| A19 四种伤害类型 | 物品反魔清除 → **物品反魔涤荡**；静电网络 → **静电网**；物品光致盲 → **物品光系致盲**；阻碍性枯萎 → **阻滞枯萎** | `core:data/damage_types.lua:2327–2352` scouring 按概率施加三回合状态；`timed_effects/physical.lua:29–46` 写入 `scoured=1`。消费 `class/interface/Combat.lua:1387,1401,1410,1418,1426,1752,1807,2137` 将命中、物理/法术/精神强度的原始值除以 1.2，发生在相应重缩放之前。**20% 是定义及状态描述参数，不能据此断言最终攻强直接减 20%。** TSV 注记已按消费事实更正。手套/盾牌词缀 `egos/gloves.lua:448–465`、`egos/shield.lua:445–456` 实际用 MANABURN，保留“涤魔”及 keyword 和“洁净”。`STATIC_NET` 在 `damage_types.lua:3935–3948` 对敌人闪电伤害减速、对自身蓄能；`psionic/charged-mastery.lua:80–124` 消费它，同步技能 Static Net。未发现该 ID 的装备直接调用，不凭名称添加关联。`ITEM_LIGHT_BLIND`（`:2387–2416`）只按概率致盲，没有 LIGHT 伤害投射；“光系”标识光致盲语境，不在说明中新增光伤。实际装备消费者如 `general/objects/world-artifacts.lua:2274,4025` 保留。`BLOOD_BOIL`（`:2796–2807`）先枯萎伤害，再对非不死族、非构装体附加四回合 20% 减速。 |
| A20 slime / gross entity subtype | 烂泥 → **黏液**；四个同源地形名同步；恶心的 → **秽物** | `core:data/general/grids/slime.lua:23–127` 定义 floor/wall/门/楼梯的 slime 亚型，`class/Grid.lua:226` 用 entity subtype 查询。补齐同一文件 `:24–47,80–108` 的 SLIME_FLOOR/WALL/DOOR/DOOR_OPEN：slime floor 烂泥地 → **黏液地面**，slime wall 烂泥墙 → **黏液墙**，slime door 烂泥覆盖的门 → **黏液覆盖的门**，open slime door 敞开的烂泥覆盖的门 → **敞开的黏液覆盖的门**；开关门定义通过 door_opened/door_closed 互相引用，墙体 dig 指向 SLIME_FLOOR，变体继承同名。`class/Grid.lua:154–160` 以 entity name 查询名称、`:226` 以 entity subtype 查询亚型，故显示名必须一起改。技能树 slime“史莱姆”、Cults 效果亚型 slime“史莱姆”、mud、软泥怪及第六批 Infinite Dungeon 的 slimey 均保持。`Cults:data/general/objects/world-artifacts.lua:529–552` 的 Cut Drem Arm 为 `type=misc, subtype=gross` 的断臂工具，不是生物种族，故用“秽物”；其他 gross 普通形容词保留。 |

## B 档逐条修订或保留

| 组 | 改前 → 本轮结果 | 固定源码或实际公开 DLC 证据及理由 |
| --- | --- | --- |
| B1 Age Manipulation | 年龄操纵 → **岁月操纵** | `core:data/talents/chronomancy/chronomancer.lua:48` 为 `chronomancy/age-manipulation` 类别；`age-manipulation.lua:21,53,91,135` 的时钟回溯、旧时间赋格、尘归尘与身体复归围绕年龄、生命循环。“岁月”保留年龄维度，树名与现有 TSV 同步；说明“操纵你所遇生物的年龄”保留。 |
| B2 action at a distance | **保留超距作用** | `Orcs:data/talents/psionic/psionic.lua:22` 为灵能技能树；`action-at-a-distance.lua:23,69,152` 含凝结、固化空气、超导等隔空操控物质机制。保留物理学通行译法及现有用户裁决；完整 source/tag 只有该树名，不扩改普通动作描述。 |
| B3 Manifold | **保留多重效应**；修正既有术语类别 | `core:data/talents/chronomancy/chronomancer.lua:45` 明确是 `chronomancy/manifold` talent type；`temporal-combat.lua:42,90,136` 包含 Fold Fate/Gravity/Warp；`:249–285` 的独立技能叫 Weapon Manifold。故不是“Manifold 独立技能”，也不与“多态武器”混同。TSV `category` 从 T.GAME.TALENT 改为 T.GAME.TALENT_CATEGORY，source_tag 保持 talent type，target 保留。 |
| B4 thuggery | **保留暴徒手段** | `core:data/talents/techniques/techniques.lua:45` 为 generic 技能树，描述为不择手段地获胜；`techniques/thuggery.lua:21–165` 含头槌、抗性、恶毒打击和 Total Thuggery；`data/birth/classes/rogue.lua:185` 为 Marauder 背景。现名区分既有“暗杀”树，职业正文中的普通 thuggery 不强行塞入树名。 |
| B5 Dirge Intoner / Dirge Nihilist | **保留挽歌吟诵者／挽歌虚无者** | `core:data/talents/celestial/dirge.lua:270–317` 是被动技能，不是召唤单位；`:34–52` 由挽歌激活函数分别读取技能，提供反伤/震慑击退抗性和全伤平减。全固定树搜索未找到同名召唤物或状态显示名，角色称谓式命名与 Dirge Adept 的层级合理，不将之改为单位名。 |
| B6 Fire a blast of energy | 发射能量冲击 → **能量轰击**（宿主核定） | `core:data/talents/misc/misc.lua:420–448` 的 SHERTUL_FORTRESS_BEAM 是飞行堡垒主动技能，`fortress_energy=10`，对堡垒正下方目标调用 `takePowerHit`；说明已交代发射动作与消耗。`class/FortressPC.lua:61–63` 学习同一 ID，技能按钮和通用技能名消费者使用该 talent 名称，采用简短“能量轰击”。已查固定核心全英文名、ID、全库现译，仅有这一个名称运行键及 FortressPC 学习调用；不把其他 Energy Blast、物品能量攻击或普通“反魔能量轰击”视作本实体。 |
| B7 Trance of Well-Being | 康健入定 → **调息入定** | `core:data/talents/psionic/trance.lua:92–140` 激活治疗，维持增加 `healing_factor` 与 `life_regen`；同文件的净化入定、专注入定为相邻系列。同源没有独立 Well-Being 状态或具名日志；维持日志读技能名称。既有 TSV 同步。 |
| B8 Reclaim | 自然回收 → **归于自然** | `core:data/talents/gifts/eyals-fury.lua:21–52` 以自然与酸伤让目标重归生命循环，对不死族和构装体额外伤害；不是回收资源。相邻 Nature's Defiance、Acidfire 等树内招式保留，描述已写“重归生命轮回”，无需改动。 |
| B9 Acidic Crawl / Poisonous Crawl | **保留酸蚀攀附／剧毒攀附** | `core:data/talents/misc/npcs.lua:77–134` 是 range=1 的近战，分别以 POISON/ACID 调用 attackTarget；没有路径移动或位移函数，crawl onto 是贴近覆盖目标的形象描述。两条技能说明、包覆日志与既有术语一致，不写成爪击，也不凭 crawl 额外声称移动。 |
| B10 Decaying Guts | 腐烂内脏 → **腐朽脏腑** | `Cults:data/timed_effects.lua:208–220` 实际减全局速度，gain/lost 是覆盖/摆脱腐败脏腑；三键同步。`data/talents/demented/path-of-horror.lua:95–119` 虽 short_name=DECAYING_GUTS，当前显示名已为 Horrific Evolution，机制为提高命中及法强；该显示名和说明不改，也不拿 short_name 推断两者同名。公开树未找到 EFF_DECAYING_GUTS 的主动施加调用，故不宣称已证明残留状态能正常触发。 |
| B11 Pressure-enhanced Slashproof Combat Suit | 压力强化型防斩击作战服 → **增压防斩作战服** | `Orcs:data/zones/kaltor-shop/objects.lua:25–53`、`zones/shertul-cave/objects.lua:25–53` 均继承 BASE_LIGHT_ARMOR，是带微型蒸汽引擎的皮甲；受大伤时施加 PRESSURE_SUIT，`timed_effects/physical.lua:549–559` 的 phase_shift 让其闪开攻击。同步两处装备、状态、`lore/emporium.lua:52,109` 两条手札中的三处名称。全文搜索 quests/chats 未发现此名称或 PRESSURE_COMBAT_SUIT 的另一个标题消费者，已有物品说明、未鉴定名和提示不含旧名，保留。 |
| B12 Eerie silence | 诡异的寂静 → **诡异寂静** | `core:data/timed_effects/other.lua:2378–2398` 为 ZONE_AURA_MIND，增精神伤害、降精神抗性/法强/沉默免疫；`data/zones/high-peak/zone.lua:95` 和 `infinite-dungeon/zone.lua:354` 将它列入区域光环。不是沉默技能、天气或阻断声音的状态，保留区域效果长说明；无第二个同名消费者。 |
| B13 telekinetic shove | 念力推挤 → **念力推击** | `core:data/damage_types.lua:3827–3854` TK_PUSHPIN 先击退，撞墙则物伤并尝试定身；不可击退时直接物伤。共享日志 `%s resists the shove!` 也用于 `data/talents/misc/tutorial.lua:21–45` 的普通 Shove，保留通用“抵抗了推挤”，避免把教程误标成念力。Telekinetic Punt 等其他技能不改。 |

## 查询、拼接与保护项

固定引擎 `game/engines/default/engine/I18N.lua:41–58` 的 set 同时写入 tagged 表和 `nil` fallback，get 优先匹配 tag；section 不参与运行时键。已对 11 份规范 Lua 加载后的所有同源条目检查。除明确分域的 slime，各个本轮改名的 exact source 在已定义 tag 及无 tag 查询下得到相同目标；同 source+tag 无跨组件多译。slime 保留 `entity subtype=黏液`、`talent type/effect subtype=史莱姆`，正反加载核心/Cults 均能按 tag 取到正确词。无 tag 查询依加载顺序回落；本次地形消费者明确传 entity subtype，不用该回落结果假装地形与技能同义。

固定核心 `class/interface/PartyDeath.lua:122–132` 使用两个死亡模板。本轮沿用既有 args_order，将 A18 片段作为谓语，不自带句号或颜色；用固定 I18N 代码、当前 Lua 和最小加载桩得到：

```text
玩家测试者等级42高等人类时空法师在高耸山峰第3层被抹散至无尽时空之中。
测试者(42 高等人类 时空法师)在高耸山峰第3层被抹散至无尽时空之中。
```

`%s toxic shell` 原格式无分隔空格，继续按已有模式得到“<等级材质前缀>剧毒炮弹”。状态的 `+/-` 原有 ASCII 符号保留，`#Target#`、颜色标记、全部格式参数和换行数保留。

LuaJIT 与基线逐记录比较：所有 `source`、`source_tag`、section、函数名、args_order、special 均未变化；82 条 target 改动的格式占位符序列、控制标记、`@...@` 模板、首尾空白和换行数均保持。核心 51 条、Ashes 1 条、Cults 4 条、Orcs 22 条、Possessors 4 条。两份 TSV 共改 11 行，没有新增、删除术语，没有扩大 scope 或更改 status；仅 Manifold 修正类别。

额外断言 439 条保护记录与基线完全相同，覆盖所有含“污印”的译文、taint/taints 三个 Taint 名称、gem.lua 整段（含所有颜色亚型）、scouring 名称和 keyword、cleansing、steam drone、Possessors 除本次四条同源修订以外的记录，以及 Infinite Dungeon 的 slimey。全库剩余“无人机械”仅为独立飞爪装置及其相关叙述；旧历史证据与历次裁决引用保留。第六批无改动。

## 旧 locale 对照

固定核心旧简中 locale 仅作译法对照，机制仍以上述代码为准。`data/locales/zh_hans.lua` 的旧译包括：Anatomyblabla“不可思议的骨骼”/Anatomy“奇异骨骼”（25068/25250），Highborn's Bloom“生命绽放”（26736/36548），Overpower“压制”（26425），Twist the Knife“扭曲刀刃”（23286），Retch/Retched“亡灵唾液”（31739/35625），Reclaim“沙化”（24816），Manifold“时空折叠”（21817），thuggery“暗杀”（30825），Crawl“毒爪／酸爪”（26166/26169），Eerie silence“恐惧噤声”（36587）。本轮没有照抄这些与实体类型或消费机制不合的译法。

## 验证与交接

- `python3 -B tools/i18n doctor` 通过，LuaJIT 2.1.0-beta3 / Lua 5.1、LPeg 0.10.2-1、固定核心可读；三个官方 DLC 的 source-unpinned 警告符合 manifest。
- `python3 -B tools/i18n lint --strict` 最终通过：30,317 条，0 errors、0 warnings。中间曾尝试在共享 shove 日志中加入“念力”，lint 检出与教程同键多译；核对两处消费者后已撤回该日志修改，最终差异只保留伤害类型名。
- 首轮四组件的 73 条严格 proposal 已通过，宿主亦已校验。本次追加仅建立核心 5 条与 Possessors 4 条的补充维护 workset，经 `python3 -B tools/i18n proposal --workset … --proposal … --strict` 校验 9/9，0 errors、0 warnings；另外逐记录断言原 73 条最终 target 全部保持。维护清单来自 HEAD 与当前 LuaJIT 记录差异，不冒充重新提取源码快照。
- `python3 -B tools/scan_runtime_collisions.py`：0 冲突。`python3 -B tools/classify_runtime_keys.py`：1,711 组重复运行键，均属不同 section 的同值合法重复，桶 B/C 为 0。
- `python3 -B tools/audit_static.py`、`python3 -B tools/audit_dynamic.py`、`python3 -B tools/annotate_domains.py` 均完成；静态错字/标点为 0，字段异常为 0。静态剩余 High Sun Paladin Aeryn 的同源条目和 19 项类别提示、动态 Air“空气/空气量”偏差、7 项 domain advisory 均不属于本轮 11 条术语修改；未越界处理。
- LuaJIT 固定 I18N 探针验证 tagged/plain 查询、slime 正反加载、保护 scouring 及两个死亡模板。全部通过。没有修改扫描/解析循环，不触发终止探针要求。
- 工作树 `git diff --check` 和本新建证据的单文件空白检查通过。完整 17 项门禁、full/addon 构建、发布 dry-run、独立 A/B、冻结及状态闭合由宿主按 PLAN 完成，本 EXECUTOR 未执行这些宿主阶段，也未宣称批次 DONE。

最新逐条差异、追加 9 条清单、原 73 条保持断言、439 条保护项和补充 proposal 路径集中在 `.artifacts/i18n/skill-names-20261204/executor-supplement/invariants.json`；本次严格 lint 与追加两个 proposal 的实际命令、退出码和报告路径见同目录 `validation.json`。首轮记录保留在相邻 executor 目录。本文件保留机制判断与排除依据，不依赖忽略目录作为唯一人工裁定记录。

A5 已由分发包实证解决并更正原结论；未解决项：A6 既有概率说明与实际消费者不符，概率占位符不可在本次名称维护中直接删除，交宿主裁定。另一项源码差异是 A19 的显示 20% 与实际 `/1.2` 消费；本批已修正 TSV 注记，未改动数值显示模板或源码。

## 宿主冻结前补充取证

本次追加共 9 条 target：核心四个黏液地形名称、堡垒“能量轰击”，以及 Possessors 的两处“灵能畸体”和两条直接机制说明。术语只追加修改 Writhing Psionic Mass 既有行；保留 source_tag、category、status 和 scope，未增加行。

只读分发包加载 `deep-horror.lua` 的原始 action、`timed_effects.lua` 的原始 activate，并接入固定核心 `effectsFilter/removeEffectsFilter` 做有限输入探针：物理负面效果被移除，精神负面与物理有益效果保留；自身获得全抗及 ignore_direct_crits。固定核心伤害消费片段示例：基础 100、暴击后 200，ignore_direct_crits=30 时得到 170，说明减少的是额外暴击伤害。探针结果见追加目录 mechanism-probe.json；这不是游戏实机运行。包内旧简中 locale `data/locales/zh_hans.lua:125–132,415–418` 曾译“扭曲装甲”，也沿用解精神效果和免暴概率的旧说明；本轮按实际代码纠正，不沿用旧 locale 的机制断言。

原 A5 “未找到来源”的待确认诊断已撤回，来源现为上述可核分发包；manifest 无映射及发布层排除 Possessors 的事实保持。仓库译文由宿主安排发布范围外的双审，不为此增加 addon eligibility。按宿主分工，本次没有重跑原 73 条 proposal、发布 I18N、死亡拼接或完整门禁。

状态说明 `All resists increased by %d%%, chance to be crit reduced by %d%%.` 术语对齐 `terminology/combat.tsv` 的 `All Resists → 全部抗性`，定稿为“全部抗性提高 %d%%。受到的直接暴击额外伤害降低 %d%%。”，保留两个占位符、source 和 tag，来源与机制结论不变。

## 公开 DLC 本轮实际输入哈希

路径相对 SPEC 指定的 DLC 输入根；这些哈希记录本次观察内容，不把未固定源码提升为 manifest 固定版本。

| 文件 | SHA-256 |
| --- | --- |
| `ashes-urhrok/tome-ashes-urhrok/data/talents/corruptions/demon-seeds.lua` | `555c11932fb3f3849788f8d0313ade0e6d50cb86a41bac23696993f448eb266a` |
| `orcs/tome-orcs/data/talents/steam/thoughts-of-iron.lua` | `84a1bba9651083af029928e78000a3d053ac5fa758824e6518b146897d899468` |
| `orcs/tome-orcs/data/damage_types.lua` | `19256d2673432e01a92db25a320a4a24c66f034dca35de82bcb8e42cdec91c45` |
| `orcs/tome-orcs/data/timed_effects/mental.lua` | `518309d26c58a23c42944841c340b96f4b5263f32a79fdddb52f2ac66d773b87` |
| `orcs/tome-orcs/data/general/npcs/steam-drone.lua` | `babb5e29618368207dced9fd2ddc3439708a593375a66f50e34292e7cabcaac3` |
| `orcs/tome-orcs/data/general/objects/world-artifacts.lua` | `4d1225a3e95750fde970a5c6610d5e8a24b690c329f86c866e8a2074de70248c` |
| `orcs/tome-orcs/data/talents/steam/gunslinging.lua` | `eaff2729974d971d8affd69162efcbbc1d93acfcc5175eb8ebc9cc5460ba2824` |
| `orcs/tome-orcs/data/talents/steam/other.lua` | `4a12c05410e5f47e466f2ba9f110c9346964a83a2812bad062dc4650c1992970` |
| `orcs/tome-orcs/data/tinkers/explosive.lua` | `93dec33cd5d2a953c450da9f4ef058f9453a2fbfe35a05705ca13652ac141f71` |
| `orcs/tome-orcs/data/general/objects/tinkers/explosive.lua` | `57f60e297aacc842d85c46efb405296c3de966cf30d8c429109653b75b46d596` |
| `orcs/tome-orcs/data/talents/steam/chemical-warfare.lua` | `f03404a27dfa0fd5e0f7a8cbf0d6ab93234f69d23e4d4a09abfec09c34c50af0` |
| `orcs/tome-orcs/data/timed_effects/physical.lua` | `d3332099148953cd03cb1d14c2bdd2390e091905144fd49311d9bd8c33b6e37e` |
| `orcs/tome-orcs/data/timed_effects/other.lua` | `78dd56833a21a4e633506394ce3042f794a6818244259066d192e5246ed33c8c` |
| `orcs/tome-orcs/data/talents/psionic/psionic.lua` | `c9005372048f4c70da18e96329c34b4b442aaa70904bdfeee95e4f3a5b84c29a` |
| `orcs/tome-orcs/data/talents/psionic/action-at-a-distance.lua` | `dd6a1ba6bfb4de89349a71150a80432f1ab5c8aa1ca102b071ee9c26be09f42f` |
| `orcs/tome-orcs/data/zones/kaltor-shop/objects.lua` | `2e912b688ab45b1e1aa694828276ba66d34b13ce5f821a1108e50e1e7cacf318` |
| `orcs/tome-orcs/data/zones/shertul-cave/objects.lua` | `5b56547208548b210e07217e6a05350d2d683c84962f41f4bad5f57ff913ccff` |
| `orcs/tome-orcs/data/lore/emporium.lua` | `0d5842ad1fcf42199dfcc2606f0dfb7036d8e8687698cb98abd145f73283344b` |
| `cults/tome-cults/data/general/objects/world-artifacts.lua` | `27af5b2ae30c5b2db7f1d585b8334bc28ee1284e771a8a9f5c198f892edbc92a` |
| `cults/tome-cults/data/timed_effects.lua` | `0d3139ebf8a4b1add13f340c166f42efbd90c26c901b7999eb0608f82d76ac9c` |
| `cults/tome-cults/data/talents/demented/path-of-horror.lua` | `e688d681d04434c01cf5246a35de54b0a91aa8e9df43243fded8732f5e72ad7f` |
