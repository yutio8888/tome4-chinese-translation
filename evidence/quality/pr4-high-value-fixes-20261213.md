# PR #4 Commit 2 高价值错漏独立筛选与维护记录（2026-12-13）

## 背景与范围

维护者决定不直接合入外部 PR #4（旧基线大面积冲突、含未批准术语批量变更及违背既定红线项），改为从 PR #4 Commit 2（`d005b7101b`）未与当前 `develop` 冲突的 **255 条**候选（`.artifacts/i18n/pr4-triage/commit2_clean_candidates.json`）中，按「宁缺毋滥、聚焦高价值错漏」原则逐条筛选并独立维护。

- **术语库**：`terminology/*.tsv`（931 行）与 `TERMINOLOGY.md` 均未修改。
- **源码依据**：
  - 核心 1.7.6（`engine` / `mod-tome`）：以版本清单 `i18n/versions/tome-1.7.6.json` 固定的 `t-engine4` commit `624a67329fe2ad440c5b344785a9c73fcf22ae63` 为准。
  - 三大官方 DLC（`ashes-urhrok` / `cults` / `orcs`）：公开 GPL v3 源码用于机制与语境核验，manifest 未固定 DLC 源码仓库与 commit（已按规则如实标注）。
  - `tome-possessors`：本地无独立展开源码目录，按仓库内既有译文上下文与语义对照核验（源码来源未固定）。

## 总体筛选统计

- **候选总数**：255 条
- **入选条目**：132 条（含 6 条初筛二次润色，及后续 B 路复审对其中 7 条的进一步修正）
- **同键同步**：5 处（均为 `mod-tome.lua` 内共享相同 `(source, tag)` 的多节副本；经全库扫描，含本批及 B 路新增条目在内均无跨文件同键遗漏）
- **B 路联动新增**：1 条（`tome-orcs.lua:1496`，与 L1495 同步消除火箭靴成功起跳分支拼接双逗号）
- **实际落地修改**：138 条译文条目（6 个 `.lua` 文件，`git diff --stat` 为 145 行增删）
- **排除条目**：123 条

| 文件 | 候选数 | 入选数 | 同键同步 | B 路新增 | 实际修改 | 排除数 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| `engine.lua` | 10 | 5 | 0 | 0 | 5 | 5 |
| `mod-tome.lua` | 165 | 79 | 5 | 0 | 84 | 86 |
| `tome-ashes-urhrok.lua` | 10 | 8 | 0 | 0 | 8 | 2 |
| `tome-cults.lua` | 22 | 11 | 0 | 0 | 11 | 11 |
| `tome-orcs.lua` | 38 | 21 | 0 | 1 | 22 | 17 |
| `tome-possessors.lua` | 10 | 8 | 0 | 0 | 8 | 2 |
| **合计** | **255** | **132** | **5** | **1** | **138** | **123** |

## 入选条目分类摘要（含代表项与源码依据）

### 1. 明确误译、机制漏译与语境错译

- **引擎与键位**：
  - `engine.lua:292`（#008）`Quick switch weapons set`：「快速切换武器」→「快速切换武器组」（准确反映武器组切换）。
  - `engine.lua:1106`（#002）补全漏译 `from your donations`（「捐赠所得的可用沃瑞钽硬币」）。
  - `engine.lua:1129`（#004）补全漏译 `or disabled`（「游戏内浏览器无法运行或已被禁用」）。
- **核心技能、状态、物品与剧情（`mod-tome.lua`，核验于固定核心源码 `624a67329f`）**：
  - `mod-tome.lua:38444`（#120）`The socket seems broken.`：「插槽似乎已经损坏。」→「眼窝似乎已经损坏。」（紧邻上行 L38443 阿塔玛森空眼窝语境）。
  - `mod-tome.lua:31699`（#142）`none of your talents use any resources`：「能量」→「资源」（修正 ToME4 中 energy 与 resources 的机制术语混淆）。
  - `mod-tome.lua:29851`（#109，核验 `game/modules/tome/data/talents/techniques/2h-assault.lua:75-110`）`range = 1` 步进并攻击周围所有相邻生物：「向前跳一步……对周围的目标」→「朝敌人迈出一步，借助冲势劈砍所有与你相邻的生物」。
  - `mod-tome.lua:13015`（#086，核验 `world-artifacts.lua:5181,5213` 使用 `HEALING_NATURE`）补全 `living creatures` 与「生命」：「每回合为附近所有活着的生物恢复5点生命。」
  - `mod-tome.lua:13285`（#039，核验 `world-artifacts.lua:7592-7597` 减速半径 5 内含自身在内的所有生物）：「重新组合……放慢了速度」→「重新调整了%s%s的厚重甲片，周围的一切都慢了下来。」
  - `mod-tome.lua:24781`（#079）补全 `inside it` / `all` / `to you`（「将护盾内友方受到的所有伤害转移给你」）。
  - `mod-tome.lua:10935`（#025，同步 L9663）与 `mod-tome.lua:10919`（#080，同步 L9649、L10350）将不一致且易误读的「需/须通过混乱免疫」统一修正为「受混乱免疫影响」。
  - `mod-tome.lua:37612`（#076，核验 `timed_effects/physical.lua:4153` 元素伤害抗性增益）`Chromatic Resistance`：「多彩抵抗」→「多彩抗性」，与紧邻下行 L37613「%s抗性增加 %d%%。」对齐。
  - `mod-tome.lua:4065`（#105）修正聋哑炼金术士名句 `THE COMMON BLOWN-OFF ASS` 误译（「烂屁股」→「“屁股被炸飞症”」）并补全漏译细节。
  - `mod-tome.lua:30896`（#106，核验 `techniques.lua:75`）`Slings! Pow Pow!`：「投石索！投石！」→「投石索！砰砰！」。
  - `mod-tome.lua:38751`（#128）修正法语假友词 `ignore`（「忽视基础」→「未曾学过基础……领悟武斗之道」）。
  - `mod-tome.lua:38308`（#136）`What?!` 严肃梦境台词去网络梗（「纳尼？！」→「什么？！」）；`mod-tome.lua:6907`（#162）`mindraped` 去不雅自审符（「被精神强X」→「被精神蹂躏」）；`mod-tome.lua:494`（#171，核验 `Game.lua:1549`）`the great unknown`（「伟大未知」→「未知之地」）。
  - 另有 `faded` 误译「磨损」→「褪色」（#066 含 L38039 同步、#067）、`Dream of loss`「迷失之梦」→「失去之梦」（#081）、`badass tree`（#018）、`Something`「某个生物」→「某种存在」（#027）、`The Way sent you?`（#111）、`abomination`（#143）、`Feedback Loop` 补技能名（#144）、`Jumpgate` 维持语义与去空格（#145）、6 条果冻怪补漏译 `strange`（#060–#065）等。
- **官方 DLC（源码 commit 未固定）**：
  - `tome-cults.lua:4285`（#198，核验 `cults/.../ft-illusory-castle/zone.lua:70` 科幻战舰彩蛋层名）`Sleeper Service`：「卧铺服务」→「沉睡者服务」。
  - `tome-cults.lua:187–189`（#202–#204，核验 `godfeaster-malyu-escaped.lua:51-54`）修正 `Offer` 误译「同意」及半角单引号，统一三项对话选项；`tome-cults.lua:176`（#205，核验 `fanged-collar.lua:33`）动作选项 `[die]`「[你死了]」→「[死去]」。
  - `tome-orcs.lua:5409`（#237，核验 `orcs/.../talents/steam/other.lua:169`）补全关键限制 `melee`：「单手武器」→「单手近战武器」。
  - `tome-orcs.lua:2706`（#240）`a fading poster`「一个发旧的海报」→「一张褪色的海报」；`tome-orcs.lua:2682`（#241）`a reminder`「一个公示」→「一则提醒」；`tome-orcs.lua:568,585`（#219–#220）反魔法永久禁用 `arcane powered items or talents` 精准修正；`tome-orcs.lua:3679–3685`（#211–#214）4 条部落解救任务补全 `all`（「全部兽人」）；`tome-orcs.lua:3730`（#238）补全 `Dominion's port` 对齐 L3727「帝国港口塔楼」。
  - `tome-ashes-urhrok.lua:97–98`（#176–#177）补全 `upon you`（「在你身上」）；`tome-ashes-urhrok.lua:509`（#180）修正 `To honor the Masters / A thrall` 误译；`tome-ashes-urhrok.lua:664`（#178）修正罗格洛斯语序与漏译 `made your escape possible`。
  - `tome-possessors.lua:103`（#248）`resists`「抵制」→「抵抗」；`tome-possessors.lua:381`（#250）重译严重机翻病句并修正指代错误（`they` 指尖叫而非「他们」）；`tome-possessors.lua:289`（#252）补全截断描述；`tome-possessors.lua:372`（#253）初筛删去原文无依据的「最近」，经 B 路复审进一步消除「被你击倒」对死亡条件的误导，改为「你正在使用一具从死者身上夺取的躯体。在此形态下你无法被治疗。」；`tome-possessors.lua:135–141`（#254）对齐「形态」并在 B 路复审中将括号内「生命%%」生硬写法改写为「你的剩余生命值百分比始终与目标相同」；`tome-possessors.lua:375`（#255）对齐 L383 状态名「支配余震」。

### 2. 中文标点、量词与格式缺陷

- 半角标点改全角：`engine.lua:1221`（#001 `!`→`！`）、`mod-tome.lua:41447`（#026 `:`→`：`）、`mod-tome.lua:28438–28439`（#043–#044 `, `→`，`）、`mod-tome.lua:35984–35999`（#046–#050、#052 护盾伤害类型列表 `, `→`、`）、`mod-tome.lua:42410,42477`（#045、#051 `, `→`，`）、`tome-ashes-urhrok.lua:969,786`（#181–#182 并列逗号→`、`，并经 B 路复审进一步修正术语与机制）、`tome-cults.lua:656`（#200 半角 `(...)`→全角 `（...）`）、`tome-cults.lua:3455`（#206 `\"...\"`→`“...。”`）、`tome-orcs.lua:440,7186`（#215、#225 `-`/`--`→`——`）、`tome-possessors.lua:157`（#251 ` :`→`：`）。
- 缺漏句末标点与问号：`engine.lua:1187`（#007 补 `……`）、`mod-tome.lua:20578`（#019 补 `。`）、`mod-tome.lua:1285`（#078 补 `！`）、`mod-tome.lua:5075`（#069 补 `？`）、`mod-tome.lua:42099`（#102 含 L2512 同步，补 `？`）、`tome-ashes-urhrok.lua:1430`（#179 补 `！`）、`tome-cults.lua:3293`（#196 补 `！`）、`tome-orcs.lua:3635`（#209 补 `！` 及书名号）、`tome-orcs.lua:3813`（#210 补 `。`）、`tome-orcs.lua:2193`（#233 改 `？`）、`tome-possessors.lua:306`（#249 补 `。`）。
- 量词与大小写规范：`mod-tome.lua:36712`（#034 `%d 飞刀`→`%d 把飞刀`）、`mod-tome.lua:5205`（#092 `哪个项链`→`哪条项链`）、`mod-tome.lua:2739`（#077 `Tome4`→`ToME4`）、`mod-tome.lua:30388`（#035 去多余空格并补 `！`，与 L30389–30390「拦截了」「未能拦截」拼接通顺）。

### 3. 二次定制润色项（初筛 6 条，其中 3 条经 B 路复审进一步修订）

1. `mod-tome.lua:6672`（#024）：保留「小洞打开了」以与 L6670「小洞砰的一声关上了」一致，仅修复漏译 `used to travel here` 与反问语气。
2. `mod-tome.lua:13211`（#114，核验 `world-artifacts.lua:6942-6945`）：初筛仅补齐感叹号；经 B 路复审发现日志在免疫判定（`canBe("stun"/"stone"/"instakill")`）之前发出，直接写「将其石化了」会在目标免疫时误报，已修订为「眼睛盯住了%s，试图将其石化！」。
3. `tome-ashes-urhrok.lua:202`（#185，核验 `ashes-urhrok/.../world-artifacts.lua:492,522`）：初筛保留「解除装备」风格；经 B 路复审对照 `art.stored_level = self.stored_level + 3` 机制并消除「距离上次重置须再提升3级后」语病，最终改为「重新生成物品的随机属性。每次重置后，下次重置所需等级提高 3 级。除非可以重置或你已达到 50 级，否则不能解除装备。」。
4. `tome-cults.lua:656`（#200）：补齐 `%0.2f` 两侧空格为「奇怪的装置完全吸收了这次攻击（吸收了 %0.2f 点伤害）。」。
5. `tome-orcs.lua:1502`（#216，核验 `orcs/.../world-artifacts.lua:297`）：将 PR #4 的「毒矢」对齐同装备 L1500–1501 的「毒箭」，改为「#Source#用%s%s向#target#发射了一支#GREEN#毒箭#LAST#！」。
6. `tome-orcs.lua:1495–1496`（#243 及 B 路联动新增 L1496，核验 `orcs/.../world-artifacts.lua:226` 与 L1494）：L1494 末尾已有逗号「引发一场#LIGHT_RED#火焰爆炸#LAST#，%s！」，初筛去除 L1495 失败分支冗余前导逗号为「壮观地吞没了%s」，B 路复审同步去除 L1496 成功分支冗余前导逗号为「将%s送上天空」，彻底消除两分支双逗号缺陷。

## 边界条目特别裁决

1. **`mod-tome.lua:639`（#036）`"%s '%s'"` → 维持未译注释块（排除）**：
   - 经核验核心源码 `game/modules/tome/class/GameState.lua:511-525`，该键**并非 `logCombat` 日志**，而是随机神器命名方案 `namescheme == 1`（`name = ("%s '%s'"):tformat("%s", ngt:generate())`），其结果直接写入 `o.namescheme`、`o.unique` 与 `o.name`。
   - PR #4 提议的 `%s「%s」` 使用直角引号，不符合本仓库 `“...”` 规范（全库 `mod-tome.lua` 仅偶见 3 处 `「`）；且移出未译块会同时改变下游随机神器命名逻辑并触发下述 `CURRENT_VECTOR` 门禁漂移，故保持不动。
2. **`mod-tome.lua:547`（#093 `Imperium courrier`）与 `mod-tome.lua:41821`（#099 `Old RPG`）→ 维持未译注释块（排除）**：
   - 实测将此 2 条移出 `-- untranslated text --[==[ ... --]==]` 会使活跃译文数由 30,317 增至 30,319，触发门禁 `05-production-shadow-surface-ledger-tests`（`test_real_cli_vector_preflight_and_controlled_failure`）报 `formal current version vector drift: observed=(30319, 29839, 480) expected=(30317, 29837, 480)`。
   - 源码核验：`Imperium courrier` 位于 `Game.lua:2099` 不可达调试测试分支（`do return end` 之后），玩家不可见；`Old RPG` 为可选贴图集专名（同注释块内 `Altefcat/Gervais` 亦保留英文）。在不改动测试/目录不变量的前提下，保持二者在未译注释块中。
3. **2 条未冲突的 `args_order` 条目（#110、#121）→ 全部排除**：
   - `mod-tome.lua:37336`（#121，核验 `timed_effects/physical.lua:2530-2534`）：`%s` 来自紧邻上行 L37334「每回合」或 L37335「每回合失去一个物理增益效果或物理持续技能并」。现行 `{2,1}` 拼接为「目标被疯狂扭曲，每回合失去一个物理增益效果或物理持续技能并受到 12.00 物理伤害」，完全通顺；PR #4 强改 `{1,2}` 会导致句尾出现悬空「并」字，直接破坏语法。
   - `mod-tome.lua:37428`（#110，核验 `timed_effects/physical.lua:2996-2998`）：现行 `{2,1}`「目标单方向（%s）移动时获得 %d%% 额外速度。停止或者改变方向将取消此效果。」已准确自然，无需为消去 `{2,1}` 改写。
4. **跨文件/同文件同键同步（5 处）**：
   - 经 LuaJIT 加载全库 11 个规范 `.lua` 文件全部 30,317 条译文核查，入选 132 条中有 4 个键在 `mod-tome.lua` 内存在多节复用，已全部同步：#025（同步 L9663）、#066（同步 L38039）、#080（同步 L9649、L10350）、#102（同步 L2512）。无跨文件同键分叉。

## 已排除条目类别清单（共 123 条）

| 排除类别 | 数量 | 代表项与排除理由 |
| --- | ---: | --- |
| 维护者经典译名与明确红线 | 3 | #073 `Atamathon, the giant golem`（保「阿塔玛森·傀儡之王」）、#138 `You Shall Be My Weapon!`（保「化作星星吧！！」）、#083 `Fortress Gladium`（保「堡垒竞技场」） |
| 全角冒号后加半角空格红线 | 4 | #003 `Effects: `、#006 `Music: `、#009 `Say: `、#010 `Use Talents: `（严禁引入 `： `） |
| 装备词缀「的/之」互换与技能类型标签批量改名 | 11 | #013–#015 `of the titan/warrior/wizard`、#161 `manaburning `、#164 `noble's `；#149–#151、#153、#163、#242 技能类型标签 |
| 未译注释块条目（目录向量/命名约束） | 3 | #036 `%s '%s'`（随机神器命名方案 1，PR #4 直角引号违背规范）、#093 `Imperium courrier`（死代码调试项）、#099 `Old RPG`（贴图集专名）；移出未译块会改变活跃条目数并触发 `CURRENT_VECTOR` 门禁漂移 |
| 术语库冲突、共识回退与跨文件实体名不一致 | 8 | #207 `Shoes of Moving Quickly`（保「疾行之靴」）、#146 `recall portal`（`terminology/items.tsv` 明确规范「召回传送门」，禁用「回归传送门」）、#100 `Orc Breeding Pit`（全库 7 处统一「兽人育种棚」）、#132/#231 `Undead`（保种族名「不死族」）、#053/#148 状态抗性（不得退回「抵抗/抗性」）、#246 `channels pain!`（与技能名「痛苦连接」一致） |
| 拼接破坏、语义歧义或源码事实不符 | 12 | #121 `args_order` 破坏 L37335 悬空「并」字、#110 非必要 `args_order`、#172–#175 4 处夏·图尔壁画改「但你看不懂：」与前文「下方写着」拼接断句、#012 ` looking at you.` 引入多余前导空格、#017 `Damage penetration: all` 改写产生「敌人对你造成的任何伤害」歧义、#038 `magicMap` 改「幻象」偏离侦察语义、#040/#041 `FIREKNOCKBACK` 非拳击、#152 致残毒素机制原译准确 |
| 无实质错漏的个人风格重写与纯省略号变更 | 82 | 如 #005 `Lead Coder`、#011 `' and while'`、#016/#075/#089/#104/#117/#147/#199/#222 仅单双省略号或等价换词、#057/#188 幼龙、#140/#236 通用任务物品 `cannot bring yourself to drop`（10 处含炸弹/虫卵，原译「无法丢弃」更通用）、#155/#158/#160/#168/#170 趣味死亡文案等 |

## B 路独立盲审（`codex/gpt-6.2-sol`）与 8 项收口记录

在 137 条初筛修改落地后，对本批变更执行 B 路独立盲审（`codex/gpt-6.2-sol`），共核实 8 项实质问题并全部收口（其中 `tome-orcs.lua:1496` 为新增修复条目，实际修改总条数由 137 增至 **138**；全库扫描确认全部 8 个键均无跨文件同 `(source, tag)` 副本）：

1. **`tome-orcs.lua:1495–1496`**（拼接双标点，新增 L1496）：核验公开 DLC 源码 `tome-orcs/data/general/objects/world-artifacts.lua:226`（来源 commit 未固定），删除 L1496 成功分支前导逗号，改为「将%s送上天空」，消除火箭靴成功起跳时的双逗号。
2. **`tome-ashes-urhrok.lua:202`**（机制偏差及语病）：核验公开 DLC 源码 `tome-ashes-urhrok/data/general/objects/world-artifacts.lua:492,522`（`art.stored_level = self.stored_level + 3`，来源 commit 未固定），修正病句并准确表述等级递增机制，改为「重新生成物品的随机属性。每次重置后，下次重置所需等级提高 3 级。除非可以重置或你已达到 50 级，否则不能解除装备。」。
3. **`tome-ashes-urhrok.lua:786`**（机制偏差）：核验公开 DLC 源码 `tome-ashes-urhrok/data/talents/corruptions/demon-seeds.lua:62,85–120`（来源 commit 未固定），`takeHit` 对自身造成相当于最大生命值 20% 伤害，先强制清除物理/精神/魔法类越层负面效果，再额外移除至多 `%d` 个其他负面效果；改为「对自己造成相当于最大生命值 20%% 的伤害，清除物理、精神或魔法类的越层负面效果，并额外移除至多 %d 个这三类的其他负面效果。」。
4. **`tome-ashes-urhrok.lua:969`**（术语错指）：核验公开 DLC 源码 `tome-ashes-urhrok/data/talents/corruptions/demonic-pact.lua:282–286,295`（来源 commit 未固定）与 `terminology/talents.tsv:34,35,40`，`Demon Seeds` 为技能树「恶魔之种」而非物品「恶魔种子」；改为「恶魔之种、魔法大爆炸和恶魔契约三系的所有技能等级 +2」。
5. **`mod-tome.lua:13211`**（战斗日志误报）：核验固定核心源码 `game/modules/tome/data/general/objects/world-artifacts.lua:6942–6945`（`624a67329f`），日志在免疫检查前输出；改为「眼睛盯住了%s，试图将其石化！」。
6. **`mod-tome.lua:6850`**（拼接语病）：核验 `mod-tome.lua:1413,1416` 死亡模板「在%s第%s层%s而死」，将 `imploded` 由「被内爆」改为「因内爆」，代入后通顺读作「因内爆而死」。
7. **`tome-possessors.lua:140`**（格式与语义）：保留 L139 回合数 `%d` 与多行缩进格式，消除两处生硬「生命%」，将括号内改为「（你的剩余生命值百分比始终与目标相同）」。
8. **`tome-possessors.lua:372`**（机制偏差）：消除「被你击倒」对死亡条件的误导，改为「你正在使用一具从死者身上夺取的躯体。在此形态下你无法被治疗。」。

## 实测验证结果

1. **完整 17 项门禁 `bash tools/ci-gates.sh`（B 路 8 项收口后全量重跑）**：**17 / 17 `ALL GATES PASSED`**，退出码 `0`：
   - `02-strict-lint`：检查 **30,317** 条译文，`0 errors, 0 warnings`。
   - `06-runtime-collision-scan`：`runtime collisions: 0`。
   - `07-runtime-key-classification`：`duplicate keys: 1711`（桶 A 1,711 / 桶 B 0 / 桶 C 0，全部语义一致）。
   - `08-terminology-static-audit`：931 行，`typos: 0`、`punctuation: 0`。
   - `09-terminology-dynamic-audit`：30,317 条，**S2.4 禁用译名红线 `rejected: 0`**。
   - `11-worktree-whitespace` / `11-staged-whitespace`：通过。
   - `12-core-addon-build`：`complete, 8917 runtime keys`（`override=8787, new=130`）。
2. **发布预演校验 `python3 -B tools/i18n publish --json`（dry-run）**：`ok: true`，退出码 `0`：
   - 预计插件条目数 `14,606`（原 `14,522`，净增 84 条核心/引擎差异覆盖：核心 `override=8,787 + new=130 = 8,917`、引擎 `228`、三大 DLC `5,461` = Ashes `743` / Cults `1,569` / Orcs `3,149`）。
   - 运行时键核对：`expected_runtime_keys: 19,144`，`missing: 0`、`mismatched: 0`、`redundant: 0`、`unexpected: 0`。
