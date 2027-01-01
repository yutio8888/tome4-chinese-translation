# 区域 / NPC / 地形 / 陷阱与事件（`zones_non_obj` + 通用世界信号项）质量审核与修订记录（2027-01-01）

以 `master @ b5fbc03c5` 为基线，对全库区域 / NPC / 地形 / 陷阱与事件（`zones_non_obj` 861 条 + 通用世界信号项 `general_world_signal` 7 条）共 **868** 条条目执行 4 路并行只读审校（`ZN1`–`ZN4`）。

4 路审核产出 **31** 条 `POLISH`（`accuracy` 3 条、`fluency` 0 条、`formatting` 28 条），其余 **837** 条 `KEEP` 保持原样；结合全库 11 个正式组件跨组件运行键核查，另同步 **1** 条必选跨组件共享键联动修订（`engine.lua:144` 与 `ZN4-070` `tome-cults.lua:4174` 成对同步），合计精准落地 **32** 条译文修订（`mod-tome.lua` 28 条、`engine.lua` 1 条、`tome-cults.lua` 2 条、`tome-orcs.lua` 1 条）。全部现译与修订文本均通过 S2.4 `reject` 红线（0 命中）及全库 11 组件共享运行键核查（0 冲突）。

- **基线提交**：`master @ b5fbc03c5`
- **源码核验锚点**：
  - 核心与引擎组件（`mod-tome.lua` 28 处；`engine.lua` 2 条参审 + 1 处跨组件同步联动）：固定提交 **`t-engine4 @ 624a67329`**（`624a67329fe2ad440c5b344785a9c73fcf22ae63`）
  - 三大官方 DLC（`tome-ashes-urhrok.lua` 16 条参审、0 处改动；`tome-cults.lua` 107 条参审、2 处改动；`tome-orcs.lua` 120 条参审、1 处改动）：核验 `/workspace/tome4-dlcs` 中的 GPL v3 公开源码（**注：DLC 源码提交未固定**）

## 四路与联动统计

| 分路 | 范围 | 候选 | 机制准确 | 流畅度 | 排版格式 | 落地 | KEEP | S2.4 命中 | 键冲突 |
| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| ZN1 | 核心区域前段（`mod-tome.lua`，`abashed-expanse`–`keepsake-meadow` 47 段落） | 205 | 3 | 0 | 3 | 6 | 199 | 0 | 0 |
| ZN2 | 核心区域中段（`mod-tome.lua`，53 个区域 `grids.lua`/`npcs.lua`/`zone.lua`） | 205 | 0 | 0 | 7 | 7 | 198 | 0 | 0 |
| ZN3 | 核心区域后段 + 通用世界信号项（`mod-tome.lua` 213 条、`engine.lua` 2 条） | 215 | 0 | 0 | 15 | 15 | 200 | 0 | 0 |
| ZN4 | 三大官方 DLC 区域（`tome-ashes-urhrok` 16、`tome-cults` 107、`tome-orcs` 120） | 243 | 0 | 0 | 3 | 3 | 240 | 0 | 0 |
| 联动补充 | `engine.lua:144`（与 `ZN4-070` `tome-cults.lua:4174` 跨组件共享键同步） | — | 0 | 0 | 1 | 1 | — | 0 | 0 |
| **合计** | **全量 868 条审校 + 1 条跨组件联动（4 文件落地）** | **868** | **3** | **0** | **29** | **32** | **837** | **0** | **0** |

> 按文件分布：`mod-tome.lua` **28** 条（`ZN1` 6 + `ZN2` 7 + `ZN3` 15，其中 `ZN3-105` `:40632` 与 `ZN3-139` `:40717` 同组件成对同步）、`engine.lua` **1** 条（`:144`，与 `ZN4-070` 成对同步）、`tome-cults.lua` **2** 条（`ZN4-070` `:4174`、`ZN4-087` `:4296`）、`tome-orcs.lua` **1** 条（`ZN4-162` `:7097`）。

## 跨分路统筹与共享运行键同步

| 统筹项 | 覆盖位置 | 最终决策与依据 |
| --- | --- | --- |
| 跨组件共享运行键同步（`[actual level %d, on branch %s]`） | `engine.lua:144`（联动同步）、`tome-cults.lua:4174`（`ZN4-070`） | 全库 11 个正式组件仅此 2 处共享 `("[actual level %d, on branch %s]", "tformat")`，双处同步修改为 `[实际楼层 %d，分支%s]`，确保跨组件 0 冲突。 |
| 同组件共享运行键同步（`It is a large wolf ...`） | `mod-tome.lua:40632`（`ZN3-105`）、`mod-tome.lua:40717`（`ZN3-139`） | 全库 11 个正式组件仅此 2 处共享 `("It is a large wolf with eyes full of cunning, only 3 times bigger than a normal wolf. It looks hungry. You look tasty!", "_t")`，同分路内双处同步补齐半角空格 `大 3 倍`，确保同组件 0 冲突。其余 28 条落地修订在全库 11 组件中均为唯一运行键。 |
| 跨组件共享键防误改保留（`ZN4-101`） | `tome-cults.lua:4418`（与 `mod-tome.lua:38087` 共享键） | 上游在 `necromancers-ruins/zone.lua` 复制了核心剧情 `turn_counter_desc`（`"The cultists are about to sacrifice the woman. Stop them!"`），因与主线救梅琳达共享同一运行时键，单改或双改均会引发冲突或反向污染，严格保留为 `KEEP`。 |

## 32 处变更分类清单

核心源码路径相对于 `game/modules/tome/`；DLC 源码路径相对于 `/workspace/tome4-dlcs` 下各组件目录（提交未固定）。

### 机制准确与称谓纠偏（3 条 `POLISH`）

| ID | `file:line` | 修订要点 | 源码锚点 |
| --- | --- | --- | --- |
| ZN1-037 | `mod-tome.lua:37824` | 竞技场冰龙战士（`ice wyrmic`）实装为女性（`female = true`），悬浮提示首行显示 `(女性)`，上游复制粘贴漏改代词 `He`，将正文中「他常与一位炎龙战士结伴出战。」纠偏为「她常与一位炎龙战士结伴出战。」。 | `data/zones/arena/npcs.lua:627–636`、`class/Actor.lua:2036` |
| ZN1-039 | `mod-tome.lua:37828` | 竞技场风龙战士（`storm wyrmic`）实装为女性（`female = true`），悬浮提示首行显示 `(女性)`，上游复制粘贴漏改代词 `He`，将正文中「他常与一位沙龙战士结伴出战。」纠偏为「她常与一位沙龙战士结伴出战。」。 | `data/zones/arena/npcs.lua:674–683`、`class/Actor.lua:2036` |
| ZN1-184 | `mod-tome.lua:38646` | 巅峰圣所传送门日志中最终双首领埃兰达与艾格尼尔（`the two wizards`）由易与安格利文阵营混淆的「那两名魔导师」修正为全库主线/对话通用称谓「那两名巫师」，保留 `#VIOLET#`。 | `data/zones/high-peak/grids.lua:161–181`（对照 `mod-tome.lua:6242, 6272, 37987, 38656`） |

### 排版格式与共享键同步（29 条：28 条 `POLISH` + 1 条跨组件联动）

| 组件 | 落地条数 | 修订要点与覆盖行号 |
| --- | ---: | --- |
| `mod-tome.lua` | 25 | **单字符省略号 `…` → 双字符 `……`（13 条）**：<br>• `ZN1` 3 条：梦境事件多行文本 `ZN1-126`（`:38322`，8 处 `…` → `……`，严格保留 4 处内部 `\n` 且无尾随换行）、`ZN1-128`（`:38335`，7 处 `…` → `……`，严格保留 4 处内部 `\n` 且无尾随换行）、`ZN1-165`（`:38566` `你……救了我？`）。<br>• `ZN2` 7 条：`ZN2-039`（`:39120`）、`ZN2-084`（`:39381`）、`ZN2-112`（`:39482`）、`ZN2-117`（`:39514`）、`ZN2-126`（`:39583`）、`ZN2-140`（`:39623`，保留 `#VIOLET#`）、`ZN2-198`（`:39842`）。<br>• `ZN3` 3 条：`ZN3-099`（`:40597`）、`ZN3-210`（`:8326`，保留 `#AQUAMARINE#`）、`ZN3-211`（`:8936` `吱……吱……`）。<br>**中数/占位符半角空格与单位量词规范（12 条）**：<br>• `ZN3-105`（`:40632`）与 `ZN3-139`（`:40717`）同组件共享键成对同步：`大3倍` → `大 3 倍`。<br>• `ZN3-142`–`ZN3-146`（`:40773`–`:40777`）：教程陷阱子类型 `教程2`–`教程6` → `教程 2`–`教程 6`。<br>• `ZN3-209`（`:7398`）：`召唤 1-2 只亡灵鼠为你作战`。<br>• `ZN3-212`（`:13451`）：补齐 `%d`/`5`/`#LIGHT_GREEN#%d#LAST#` 空格并补伤害量词「点」。<br>• `ZN3-213`（`:13456`）：补齐 `%d`/`4`/`#LIGHT_RED#%d#LAST#` 空格并补距离单位「格」与伤害量词「点」，**原样保留第 4 参数 `{1,3,2}`**。<br>• `ZN3-214`（`:13503`）：补齐 3 处 `%d` 与数字 `3` 空格并补伤害量词「点」。<br>• `ZN3-215`（`:13514`）：`震慑 4 回合。`。 |
| `engine.lua` | 1 | `L144` 与 `ZN4-070` 跨组件同步：`[实际楼层%d，分支%s]` → `[实际楼层 %d，分支%s]`。 |
| `tome-cults.lua` | 2 | `ZN4-070`（`:4174`）补齐数字占位符空格 `[实际楼层 %d，分支%s]`（与 `engine.lua:144` 成对同步）；`ZN4-087`（`:4296`）将残余英文直引号与前导空格 `#%s#欢迎来到章节 "%s"！` 规范为中文双引号 `#%s#欢迎来到章节“%s”！`。 |
| `tome-orcs.lua` | 1 | `ZN4-162`（`:7097`）单字符省略号规范为双字符：`我想要更多大脑…` → `我想要更多大脑……`。 |
| **合计** | **29** | 全部 32 处修订均严格保留英文 `source`、`source_tag`、`args_order`（含 `ZN3-213` `{1,3,2}`）、全部 `#VIOLET#`/`#AQUAMARINE#`/`#LIGHT_GREEN#`/`#LIGHT_RED#`/`#LAST#`/`#%s#`/`%d`/`%s` 控制符与占位符及原始换行结构。 |

## 门禁校验与核验结果

- **改动边界**：仅修改 4 个 locale 文件合计 **32** 处译文条目（`mod-tome.lua` 28、`engine.lua` 1、`tome-cults.lua` 2、`tome-orcs.lua` 1）及新增本证据报告；未触碰 837 条 `KEEP` 或任何范围外条目，未触碰 `terminology/*.tsv` 或工具脚本。
- **结构与标记校验**：通过 `tools/i18nlib/locale_model.py`（`LocaleLoader`）比对 `HEAD` 与工作区全部变更文件，确认总记录数不变，恰好 **32** 条 `target` 发生预期变更，`source`、`source_tag`、`args_order`、`special`、`section`、`line` 改动数均为 **0**；`ZN3-213`（`mod-tome.lua:13456`）原样保留 `args_order = [1, 3, 2]`；`ZN1-126`（`:38322`）与 `ZN1-128`（`:38335`）严格保持 4 处内部 `\n` 且无尾随换行；`ZN3-105`/`ZN3-139` 及 `engine.lua:144`/`tome-cults.lua:4174` 译文字节级一致。
- **全量门禁**：
  - `bash tools/quick-gate.sh`：全部 PASS（0 errors / 0 warnings，0 runtime-collision，0 S2.4 reject）。
  - `bash tools/ci-gates.sh`：全部 15 项本地 CI 门禁 PASS（0 errors / 0 warnings，0 runtime-collision）。
