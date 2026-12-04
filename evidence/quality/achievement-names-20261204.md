# 0579 成就名称逐条核验

译文基线为 `2c3dcd504a2af46d760882d339828250201a90f1`。下文依 SPEC 顺序核验前 9 项和后 8 项。表中的旧译取自游戏的 `data/locales/zh_hans.lua`，改前译名取自译文基线。

- 核心路径相对于 `game/modules/tome/`，源码和旧译均以 manifest 固定的 engine commit `624a67329fe2ad440c5b344785a9c73fcf22ae63` 实查。
- DLC 路径相对于公开组件 `tome-orcs/` 或 `tome-ashes-urhrok/`。核验使用本次可读取的公开副本。两者的 `init.lua` 自报 `{1,7,4}`，来源仓库、源码 commit 和版本均未由 manifest 固定。旧译文件 SHA-256 为 Embers `51003a67022fade62b0fa2744362b3023e5ceaf2649210a6bb1a16dd7aa2a0b9`，Ashes `dae5cb246eefd60031fd01ce4f5200dd1b28a290e78949c7e9e4629fafa260bd`。
- 已检索仓库跟踪的全部 Lua 和术语 TSV。除逐项注明的直接引用、异义键和术语外，每个英文标题及其完整成就说明各有一个规范 Lua 条目，标题标签为 `achievement name`，说明为 `_t`。另查不区分大小写的命中，按源码区段区分书写变体、叙事普通用词及相近成就。B 档未纳入。

## 前 9 项

| 项 | 英文 | 旧译（locale 行） | 改前 | 最终 |
| --- | --- | --- | --- | --- |
| 1 | A living one! | 一只活着的夏·图尔人！（核心 2603） | 一个活着的！ | 居然还有人活着！ |
| 2 | Now, this is impressive! | 令人惊讶！（核心 2711） | 这可真是令人印象深刻！ | 了不起！ |
| 3 | Overpowered! | 屠夫（核心 2673） | 过于强大！ | 强到离谱！ |
| 4 | Kickin' it old-school | 挥挥衣袖，挥死一片闪电（核心 2703） | 复古风格 | 老派打法 |
| 5 | Dreaming my dreams | 我的梦就是你的梦（核心 2875） | 做着我的梦 | 梦中寻梦 |
| 6 | Wibbly Wobbly Timey Wimey Stuff | 摇晃的不稳定法杖（核心 2865） | 摇摇晃晃、时时空空的玩意儿 | 歪歪扭扭的时空玩意儿 |
| 7 | The Good, The Bad, and The Yeti | 红与黑，与雪人（Embers 41） | 好人、坏人和雪人 | 好人、坏人，还有雪人 |
| 8 | This will make a big Omelette! | 搞个大家伙！（Embers 9） | 这能做个超大煎蛋卷！ | 超大煎蛋卷！ |
| 9 | Destroyer of the creation | 创造神终结者（核心 2821） | 造物的毁灭者 | 造物终结者 |

1. **A living one!** 核心 `data/achievements/events.lua:63` 定义 `CALDIZAR`。`data/zones/shertul-fortress/grids.lua:122` 将玩家传入凯尔帝勒的堡垒，`data/zones/shertul-fortress-caldizar/npcs.lua:23–40` 指明面前的是活着的夏·图尔人凯尔帝勒，`data/chats/shertul-fortress-caldizar.lua:34–45` 在玩家继续对话并被送回原堡垒时发放成就。这项成就与下文的 `Genocide` 均设有 `show = "name"`（`data/achievements/events.lua:63–65`、`data/achievements/quests.lua:262–264`）。固定核心 `dialogs/ShowAchievements.lua:48–55` 对未解锁成就显示 `a.name`，说明栏使用 `-- Unknown --`，解锁后才显示实际说明。玩家意外遇见了原以为已经消失的族群的一名成员。「活口」可指俘虏或能作证、陈述内情的生者，容易让这场偶遇带上抓俘虏或留证人的意味。定稿「居然还有人活着！」补足主语，保留发现仍有生者的惊叹，也让未解锁时可见的标题隐去夏·图尔人的身份。说明「传送进凯尔帝勒的堡垒，群星中的虚空地带。」准确介绍前置遭遇，保留。实体与对话中的相关措辞照现有专名核对。[教育部《重编国语辞典修订本》「活口」第 1、3 义](https://dict.revised.moe.edu.tw/dictView.jsp?ID=84107&la=0&powerMode=0)
2. **Now, this is impressive!** 核心 `data/achievements/kills.lua:240` 定义 `LINANIIL_DEAD`，`data/zones/town-angolwen/npcs.lua:117` 的死亡处理发放。说明明确是安格利文的超阶魔导师莱娜尼尔，保留；标题只留惊叹。
3. **Overpowered!** 核心 `data/achievements/kills.lua:46` 定义 `DAMAGE_6000`，`class/Actor.lua:2636–2642` 检查可计成就的受击及解析后的玩家伤害来源，发放阈值为单次 `value >= 6000`。标题表达伤害爆发。英文说明写成严格大于；中文说明由「在一次攻击中造成超过 6000 点伤害。」改为「单次伤害达到 6000 点。」，以匹配阈值和受击回调。旧 locale 说明为「在一次攻击中造成6000点伤害。」。
4. **Kickin' it old-school** 核心 `data/achievements/kills.lua:208` 定义 `FIRST_BOSS_URKIS`。`class/NPC.lua:361–380` 仅在符合等级、允许发放回归之杖、NPC 无禁止属性且杖成功生成时处理发放，随后由 `URKIS` 分支解锁。通常将杖放在厄奇斯死亡的地格，玩家无法到达该地格时才直接入包。标题取「老派打法」。按维护者裁决，说明保留基线「杀死暴风厄奇斯，使他掉落回归之杖。」，描述通常的掉落分支，玩家还需拾取。旧 locale 说明为「杀死厄奇斯，使他掉落回城之杖。」。
5. **Dreaming my dreams** 核心 `data/zones/dreams/zone.lua:300–314` 只在梦境成功退出时向 `ALL_DREAMS` 传入梦境种类；`data/achievements/quests.lua:338–354` 记录种类并要求 `mice`、`lost` 均完成。现有说明准确写出达格罗斯火山及全部梦境，保留。「梦中寻梦」保留标题的反复与梦境语感。
6. **Wibbly Wobbly Timey Wimey Stuff** 核心 `data/achievements/quests.lua:303` 定义 `UNHALLOWED_MORASS`。`data/zones/unhallowed-morass/npcs.lua:119` 定义织网蛛后；`data/zones/unhallowed-morass/grids.lua:47` 生成时空污秽魔，`data/zones/town-point-zero/npcs.lua:242–244` 在其死亡时设 `saved`，`data/quests/start-point-zero.lua:24–42` 记录蛛后进度并在 `saved` 时发成就。现有说明概括两个首领，保留。标题用一组叠词带出博士口吻，保留「时空」和口语的「玩意儿」。[BBC《Blink》剧本](https://downloads.bbc.co.uk/writersroom/scripts/doctor-who-s3-ep10-blink.pdf#page=47)
7. **The Good, The Bad, and The Yeti** Embers `data/quests/yeti-abduction.lua:63` 为受控雪人赋追踪天赋，`data/talents/misc/npcs.lua:518–525` 在雪人击杀时登记，`data/achievements/special.lua:157–165` 累计至少 30 次。说明正确体现由受控雪人击杀 30 名敌人，保留。标题以「还有」单独落下第三拍，对应西部片名的三段结构。近邻西部片风格成就各有独立键。[MGM 电影预告](https://www.youtube.com/watch?v=IFNUGzCOQoI)
8. **This will make a big Omelette!** Embers `data/zones/ritch-hive/objects.lua:25–43` 每拾取一堆里奇蛋便登记成就，另有 30 的任务计数。`data/achievements/special.lua:40–49` 用成就独立计数器，门槛为 40。保留写明「里奇虫巢」「40 枚里奇蛋」的说明，标题精简为「超大煎蛋卷！」。
9. **Destroyer of the creation** 核心 `data/zones/temple-of-creation/npcs.lua:26–33,101–103` 将 Slasul 定义为造物者神庙派系的娜迦，其死后设 `kill-slasul`；`data/quests/temple-of-creation.lua:41–48` 随之发放 `SLASUL_DEAD`。按维护者裁决，标题「造物终结者」保留终结者的含义。「造物」呼应交战地点造物者神庙，所终结的是该处的萨拉苏尔，说明点明击杀对象。实体条目与 `terminology/society.tsv` 均为「萨拉苏尔」，现有成就说明「杀死萨拉苏尔。」正确，保留。学习觉醒技后击杀的独立成就 `SLASUL_DEAD_PRODIGY_LEARNT` 保持原译。

## 后 8 项

| 项 | 英文 | 旧译（locale 行） | 改前 | 最终 |
| --- | --- | --- | --- | --- |
| 10 | Mad slime dash | 疯狂史莱姆（核心 2609） | 疯狂史莱姆冲刺 | 史莱姆狂奔 |
| 11 | Hell has no fury like a demon scorned! | 地狱逃脱（Ashes 13） | 地狱之怒，不及受辱恶魔！ | 魔受辱，怒胜地狱！ |
| 12 | Bringer of Doom | 厄运行者（核心 2601） | 末日招来者 | 厄运使者 |
| 13 | Genocide | 兽人末日（核心 2851） | 种族灭绝 | 灭族之举 |
| 14 | The Old Ones | 古老神话（Ashes 17） | 远古者 | 远古者 |
| 15 | Radiant Horrorc | 光明克星（Embers 31） | 光芒恐兽人 | 光芒恐兽人 |
| 16 | Back and there again | 穿越过去（核心 2841） | 归而复往 | 归而复往 |
| 17 | The High Lady's Destiny (Finale) | 艾琳的陨落（Embers 53） | 至高女士的命运（终章） | 至高女士的命运（终章） |

10. **Mad slime dash** 核心 `data/achievements/events.lua:81` 定义 `SLUDGENEST300`；`data/zones/sludgenest/zone.lua:98–145` 在第二层及以下的刷怪轮次选取玩家附近阻挡移动的墙格，成功时以黏液地板替换并在原格生成朝向玩家的敌人，随后递增危险度。危险度从 1 开始，在 `dl == 300` 的这次尝试发成就，发放检查位于实际生成成功检查前。说明继续写成设计目标「让淤泥巢穴中的 300 面墙变成敌对生物。」；它描述墙变敌人的挑战，源码的发放时序差异在此记录。标题保留史莱姆与奔跑的趣味；100、200、400、500 档各有独立键。
11. **Hell has no fury like a demon scorned!** Ashes `data/achievements/all.lua:71–75` 定义 `ASHES_ESCAPED`；`data/zones/searing-halls/zone.lua:115–118` 在离开灼热大厅且有新区域时发放。说明「逃离灼热大厅。」准确，保留。标题压缩为两拍，保留受辱的恶魔怒胜地狱这一戏仿。[康格里夫《The Mourning Bride》原文影印](https://upload.wikimedia.org/wikipedia/commons/d/d3/Dramatic_works_of_Wycherley%2C_Congreve%2C_Vanbrugh%2C_and_Farquhar._With_biographical_and_critical_notices_%28IA_cu31924013328889%29.pdf#page=341)
12. **Bringer of Doom** 核心 `data/achievements/events.lua:57–60` 定义 `EVENT_PEDESTALS`。`data/general/events/weird-pedestals.lua:88–128` 在同层累计三个基座事件后生成恶魔随机首领，死亡回调发成就。`class/GameState.lua:2378–2392` 将随机名直接替入 `#rng#`。三个语境同步使用「厄运使者」：
    - `Bringer of Doom` / `achievement name` 改为「厄运使者」。该译名是怪异基座事件的局部称号，由此处证据和三个 Lua 键共同记录。本批新增的术语行移除后，术语注记测试仍按 931 条数据验收。
    - `Killed a Bringer of Doom.` / `_t` 从「杀死一名末日招来者。」改为「杀死一名厄运使者。」。旧 locale 2602 写作「杀死一名厄运行者。」。
    - `#rng# the Bringer of Doom` / `_t` 从「末日招来者#rng#」改为「厄运使者·#rng#」，例如占位名为「阿兹」时组合成「厄运使者·阿兹」。旧 locale 7497 为「末日行者#rng#」。保留单个 `#rng#` 与两个 `_t` 键的区段。
    - 本传职业 `Doomed` 的现译「末日使者」保留，因此按维护者裁决将首领称号定为「厄运使者」。Ashes 职业 `Doombringer` 在 `terminology/classes.tsv` 中为 `birth descriptor name`「毁灭使者」。Ashes `superload/mod/dialogs/Birther.lua:39` 的小写短语用来介绍该职业，这些职业条目继续使用原译。
13. **Genocide** 核心 `data/achievements/quests.lua:262` 定义 `GREATMOTHER_DEAD`，`data/zones/orc-breeding-pit/npcs.lua:180–186` 在兽人母体死亡后降低远东巡逻、发放成就并完成任务。按维护者裁决采用「灭族之举」，以「灭族」保留原词指向族群毁灭的强度。未解锁时可见的标题隐去兽人及其母体，解锁后的说明仍交代对兽人一族造成的沉重打击。核心 `data/general/objects/world-artifacts-maj-eyal.lua:344–369` 的 `Genocide` 是另一把独特巨剑，背景讲述法里安屠杀兽人，武器也有对兽人伤害加成。巨剑 `entity name` 旧译及当前均为「兽人末日」，保留该武器的独立键与译名。原版任务内部小写 `genocide` 仍是状态标识。
14. **The Old Ones** Ashes `superload/mod/class/Actor.lua:23–32` 将玩家来源的恶魔击杀送入判定，`data/achievements/all.lua:85–106` 分别记录 Shasshhiy'Kaish、Kryl-Feijan、Walrog，三者齐全才解锁。保留「远古者」，能呼应克苏鲁作品中的古老存在，也适合埃亚尔自己的恶魔；现有说明列出三个恶魔和魔法大爆炸前的背景，三个姓名与进度显示配对保留。此处记录的是标题文字对应，游戏条件只涉及本作恶魔。[洛夫克拉夫特《The Call of Cthulhu》原文](https://www.hplovecraft.com/WRITINGS/texts/fiction/cc.aspx)
15. **Radiant Horrorc** Embers `data/achievements/special.lua:122–126` 定义 `ORCS_FIERY_MOCKERY`；`data/timed_effects/physical.lua:181–201` 在烈火药剂激活时授予火、光、闪电亲和，成就判定玩家在三个太阳堡垒区域之一且药剂本身 `eff.power >= 66`，无需处于战斗，其他来源亲和力也不参与门槛。核心 `data/general/npcs/horror.lua:444` 及 `terminology/creatures.tsv` 确认 `radiant horror` / `entity name` 为「光芒恐魔」。保留「光芒恐兽人」，沿用「光芒恐」并让「兽人」承担 `Horror` / `orc` 拼词。说明改为「在太阳堡垒的区域内使用烈火药剂，由药剂提供至少 66% 的火焰和光系伤害亲和。指指点点和嘲笑，随你便。」，移除改前的「战斗时」，将 66% 明确限定为药剂贡献。闪电随同药剂提供，原成就说明以光和火对应标题，继续采用这两系。
16. **Back and there again** 核心 `data/achievements/quests.lua:237` 定义 `EAST_PORTAL`，`data/quests/east-portal.lua:72–89` 创建通往远东的传送门并发成就。说明「从马基·埃亚尔打开去远东的传送门。」准确。保留「归而复往」，先归马基·埃亚尔、再往远东，和 `WEST_PORTAL` 的 `There and back again`「穿越回来」（`data/achievements/quests.lua:232`、`data/quests/west-portal.lua:116`）有方向上的区别。旧 locale 的下面六条 `_t` 区段键均为「穿越过去」（20145、38193、38206、39305、39902、39957）；改前与最终均为「归而复往」。两行术语分别保存 `achievement name` 和 `_t`，补记五处独立弹窗及任务的复用范围。
    - `data/quests/east-portal.lua:20` 任务名；同文件第 156 行塔中生成返程门的弹窗也共享该区段键。
    - `data/zones/demon-plane/grids.lua:34` 返回马基·埃亚尔的确认框。
    - `data/zones/demon-plane/npcs.lua:82` 德瑞宝倒地后出现传送门的提示。
    - `data/zones/reknor/npcs.lua:206` 搜查尸体发现仪式匕首和共鸣钻石的提示。
    - `data/zones/tannen-tower/grids.lua:37` 返回最后的希望的确认框。
    - `data/zones/telmur/npcs.lua:92` 未找到文本、应返回泰恩处的提示。
17. **The High Lady's Destiny (Finale)** Embers `data/achievements/story.lua:35–39` 定义 `ORCS_DONE_SUNWALL`，`data/zones/gates-of-morning/npcs.lua:30,109` 的高阶太阳骑士艾琳死亡后完成任务，`data/quests/destroy-sunwall.lua:20–36` 发成就。保留说明对艾琳和太阳堡垒要塞的描述。本传前篇 `The High Lady's destiny`（`data/achievements/quests.lua:95–98`）在 `data/chats/sorcerer-end.lua:201–220` 选择献祭艾琳且由 `data/quests/high-peak.lua:117–123` 通关时解锁。前篇固定旧译与现行皆为「至高女士的命运」（核心旧 locale 2785），DLC 保留前缀加「（终章）」。两条各自的说明描述不同剧情条件；本传对话称「艾琳女士」，DLC 的 NPC 职衔为「高阶太阳骑士艾琳」，均有各自语境。

## 本轮验证

- `python3 -B tools/i18n lint --strict` 加载检查 30,317 条译文，0 错误、0 警告。
- 定向对照通过。17 个标题及说明各自唯一命中，旧译、改前、最终三列均与对应 Lua 一致，17 处 Lua 修改只改变译文实参。
- LuaJIT 定向加载验证通过。首领名模板把 `#rng#` 恰好替换一次，示例结果为「厄运使者·阿兹」；`Genocide` 在成就与武器标签下分别加载为「灭族之举」与「兽人末日」，「归而复往」的六个区段键均匹配。
- 工作树、暂存区和新增证据文件的空白检查均无诊断。
