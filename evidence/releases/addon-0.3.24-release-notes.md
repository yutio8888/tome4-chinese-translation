适用于 ToME4 1.7.6。本次发布完成了全仓「同源译名不统一」双路专项审计与集中收口，统一了 25 项（含联动项共 31 条 Lua 译文与 4 条术语记录）因大小写、标签或掉落物与手札标题分离造成的译名分裂问题。插件共加载 **14,937** 条译文（较 0.3.23 净增 +16 条），包括核心 9,029 条、引擎 239 条、官方 DLC 5,669 条（Ashes of Urh’Rok 743 条、Cults of Entropy 1,569 条、Embers of Rage 3,149 条、Possessors 208 条），以及独立的 443 条 Nullpackreloaded 译文。

- **技能 / 状态 / 界面机制统一（5 项 + 飘字联动）**：
  - 盗贼诡计工具面板 `not prepared` 改为「未准备」，消除原先拼接出的「准备于：未装备」前后矛盾；
  - `flameshock` 伤害类型统一为「火焰冲击」，与核心法术、状态栏及术语表对齐；
  - `Spydric Poison` 状态栏与紧邻飘字统一为「蜘蛛毒素」（与武器附伤、毒云及全系毒素一致，保留神器专名「蜘蛛之毒杖」）；
  - Ashes DLC `fire haven` 地形名统一为「火焰庇护」，与踏上后触发的地面状态及飘字一致；
  - Embers DLC `temporal ripples` 伤害类型统一为「时空涟漪」，消除地面法阵悬停提示与技能/状态名割裂。
- **手札拾取物与手札标题统一（7 项）**：
  - 统一 `Rogues do it from behind` 掉落物与手札标题为「盗贼从背后来」；
  - 统一 `song of the sands` 为「流沙之歌」、`order for director Hompalan` 为「致红帕兰主管的命令」、`creased letter` 为「皱巴巴的信」、`draft letter` 主干为「信件草稿」、`a carefully preserved letter` 主干为「珍藏的信件」、`exploration log` 为「探索日志」。
- **手札分类 / 城镇商店 / NPC 与通用提示统一（13 项 + 联动）**：
  - 同步术语表与手札分类：`ancient elven ruins` →「远古精灵遗迹」、`ruined dungeon` 及同段括号后缀 →「废弃地城」、`internment camp` →「拘留营」、`kaltor's shop` →「卡托尔的商店」；
  - 统一城镇商店门牌与店铺实体名：`axe smith` →「制斧铁匠铺」、`mace smith` →「制锤铁匠铺」、`staff carver` →「法杖雕刻者」、`shady library` →「幽暗图书馆」、`gladiator's wares` →「角斗士商店」；
  - 统一 `elven corruptor` 实体名与描述为「精灵腐化者」、`Lost Merchant` 为「迷路的商人」、`training dummy` 为「训练假人」、Embers 神器动态冷却为「（冷却中：%d 回合）」，并同步新增 1 条随机 Boss 排除词条（`皱巴巴的信`）。

将 `tome-chn-mod.teaa` 放入游戏的 `game/addons/` 目录，无需解压。升级前移除旧的同名安装包或插件目录，在 addons 菜单启用 `chn-mod`，并将游戏语言设为简体中文。

## 发布后验收（请测试玩家帮忙）

发布包通过源仓库默认 15/15 完整 CI 门禁、19,144 个运行键与 DLC 覆盖层核对、`smoke_release.py` 16/16 校验与 Possessors 208 条独立校验；插件侧通过 Lua 5.1 与 LuaJIT 各 7/7 测试（含以 0.3.23 为基线的动态说明回归、23 项随机怪物命名且 R1–R3 碰撞为 0、21 例玩家视角渲染冒烟测试）及全部 44 个 Lua 文件的 `luajit -bl` 字节码检查。常规游玩中的显示与操作由测试玩家在发布后核对。

1. 检查盗贼诡计工具技能（未选入工具槽时）面板提示是否已显示为「准备于：未准备」。
2. 核对蜘蛛毒素状态与飘字、火焰冲击镶嵌附伤、Ashes 火焰庇护地面事件及 Embers 时空涟漪地面法阵悬停是否统一。
3. 检查城镇铁匠铺/法杖雕刻者/幽暗图书馆门牌与店内标题，以及拾取「盗贼从背后来」「流沙之歌」「皱巴巴的信」等手札前后标题是否一致。

请通过 [GitHub Issues](https://github.com/yutio8888/tome4-chn-mod/issues) 反馈，并附上以下信息。

```
版本：0.3.24（游戏版本：…，启用的 DLC：…）
场景：战役／区域／职业，或上面的检查点编号
复现步骤：1. … 2. …
看到的文字：（原样抄录）
期望／问题：…
截图或日志：截图，或 game.log 相关行
触发方式：正常游玩／调试菜单／控制台
```
