# 任务文本（`quests`）质量审核与修订记录（2027-01-01）

以 `master @ 4491b436b` 为基线，对全库任务区全部 **712 / 712** 条译文（100% 全量覆盖 5 个组件、83 个任务段落：`engine.lua` 2 段、`mod-tome.lua` 57 段、`tome-ashes-urhrok.lua` 2 段、`tome-cults.lua` 4 段、`tome-orcs.lua` 18 段）执行 4 路并行只读全量审核。

审核共产出 **23** 条 `POLISH`（`accuracy` 9 条、`fluency` 1 条、`formatting` 13 条）与 **689** 条 `KEEP`，23 处修订在全库 11 组件中均为唯一运行键、无需额外批外同步行，合计精准落地 **23** 处修订（`mod-tome.lua` 16 处、`tome-cults.lua` 1 处、`tome-orcs.lua` 6 处；`engine.lua` 与 `tome-ashes-urhrok.lua` 全部 `KEEP`）。全部现译与修订文本均通过 S2.4 `reject` 红线（0 命中）及跨组件/同组件共享运行键核查（0 冲突）。

- **基线提交**：`master @ 4491b436b`
- **源码核验锚点**：
  - 核心与引擎组件（`engine.lua`、`mod-tome.lua` 16 处）及世界地图/引擎控制符渲染逻辑（`engine/utils.lua`、`data/maps/wilderness/eyal.lua`、`data/zones/wilderness/grids.lua`、`class/Game.lua`）：固定提交 **`t-engine4 @ 624a67329`**（`624a67329fe2ad440c5b344785a9c73fcf22ae63`）
  - 三大官方 DLC（`tome-ashes-urhrok.lua` 0 处、`tome-cults.lua` 1 处、`tome-orcs.lua` 6 处）：核验 `/workspace/tome4-dlcs` 中的 GPL v3 公开源码（**DLC 源码提交未固定**）

## 四路统计

| 分路 | 范围 | 候选 | 机制准确 | 流畅度 | 排版格式 | 落地 | KEEP | S2.4 命中 | 键冲突 |
| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| QT1 | 引擎 `engine.lua`（2 段 7 条）+ 核心 `mod-tome.lua`（16 段 189 条） | 196 | 4 | 0 | 2 | 6 | 190 | 0 | 0 |
| QT2 | 核心 `mod-tome.lua`（`kryl-feijan-escape.lua` 至 `staff-absorption.lua`，19 段） | 190 | 1 | 0 | 4 | 5 | 185 | 0 | 0 |
| QT3 | 核心 `mod-tome.lua`（`start-allied.lua` 至 `wild-wild-east.lua` 及教程/弹窗，22 段） | 147 | 3 | 1 | 1 | 5 | 142 | 0 | 0 |
| QT4 | 官方 DLC（Ashes 2 段 12 条 / Cults 4 段 20 条 / Orcs 18 段 147 条，24 段） | 179 | 1 | 0 | 6 | 7 | 172 | 0 | 0 |
| **合计** | **全量 5 组件 83 个任务段（100% 覆盖）** | **712** | **9** | **1** | **13** | **23** | **689** | **0** | **0** |

> 口径说明：23 条 `POLISH` 由 9 条 `accuracy`、1 条 `fluency` 与 13 条 `formatting` 构成，全部为全库唯一运行键（0 共享键冲突、0 批外同步行）；其余 689 条 `KEEP` 保持原样。

## 23 处变更分类清单

核心源码路径相对于 `game/modules/tome/`（`engine/` 位于 `game/engines/default/engine/`）；DLC 源码路径相对于 `/workspace/tome4-dlcs` 下各组件目录（提交未固定）。

### 机制准确与地理/界面纠偏（9 条 `POLISH`）

| ID | `file:line` | 修订要点 | 源码锚点 |
| --- | --- | --- | --- |
| QT1-058 | `mod-tome.lua:20139` | Esc 主菜单项 `'Show ingredients'` 实装译名为「显示材料」（`mod-tome.lua:530`），由「查看材料」对齐为「显示材料」，消除界面指引偏差。 | `data/quests/brotherhood-of-alchemists.lua:69`、`class/Game.lua:2444` |
| QT1-094 | `mod-tome.lua:20196` | 同一主线核心 NPC `The Elder` 在城镇入口、主线任务与对话中均译为「长老」，由孤例「长者」统一为「最后的希望的长老」。 | `data/quests/east-portal.lua:26`、`data/zones/town-last-hope/traps.lua:93–97` |
| QT1-175 | `mod-tome.lua:20313` | 当前所在区域 `Tranquil Meadow` 实装地名为「宁静的草地」且同系列 5 篇手札均作「草地」，由「草原北部」纠偏为「草地北部」。 | `data/quests/keepsake.lua:48, 131–160`、`data/zones/keepsake-meadow/zone.lua:2` |
| QT1-186 | `mod-tome.lua:20324` | 玩家实际踩到洞口门前的警告石碑（`cave marker`），并非「获得」寻路道具；对上游漏词 `You have [found] a marker` 简洁纠偏为「你发现了凯勒斯洞穴入口处的标记！」。 | `data/quests/keepsake.lua:162–165`、`data/zones/keepsake-meadow/grids.lua:117–129` |
| QT2-099 | `mod-tome.lua:20485` | `to the north on the western side of the Iron Throne` 为并列方位状语；瑞库纳 `(69, 22)` 位于最后的希望 `(60, 39)` 北方、钢铁王座山脉西侧，由「钢铁王座西侧的北方」纠偏为「北方、钢铁王座的西侧」。 | `data/quests/orc-hunt.lua:33–41`、`data/maps/wilderness/eyal.lua` |
| QT3-002 | `mod-tome.lua:20641` | `caves below` 仅修饰 `ruins of Kor'Pul`，巨魔沼泽为地表森林沼泽并非地下城；改为「探索卡·普尔废墟下方的洞窟与巨魔沼泽……」，严格保留尾随 `\n`。 | `data/zones/ruins-kor-pul/zone.lua`、`data/zones/trollmire/zone.lua` |
| QT3-012 | `mod-tome.lua:20661` | 不稳定虫洞仅响应向该格投射伤害的法术（`damage_project`）；将 `by firing any spell at them` 由「对三个虫洞施法」还原为「向三个虫洞发射任意法术」，避免与下文相位之门歧义，严格保留尾随 `\n`。 | `data/zones/abashed-expanse/grids.lua:25–39`、`data/chats/tarelion-start-archmage.lua:41` |
| QT3-044 | `mod-tome.lua:20725` | 黑暗之心 `(44, 15)` 位于自然精灵森林东界（诺尔格斯巢穴 `(36, 13)` 以东），上游开场白已修正而本行残留 `western border`；仅做一字方位纠偏（「西部」→「东部」），严格保留尾随 `\n`。 | `data/quests/start-thaloren.lua:24`、`data/maps/wilderness/eyal.lua`、`data/texts/intro-thalore.lua:27–28` |
| QT4-023 | `tome-cults.lua:2573` | `sea of Sash` 在世界地图地形名、核心对话及本任务触发信件（`tome-cults.lua:4937`）中均译为「萨希之海」，将孤例「萨什海东岸」统一为「萨希之海东岸」。 | `cults/tome-cults/data/quests/krogs-rescue.lua:33–41`、`data/maps/wilderness/eyal.lua` |

### 流畅度与地名统一（1 条 `POLISH`）

| ID | `file:line` | 修订要点 | 源码锚点 |
| --- | --- | --- | --- |
| QT3-100 | `mod-tome.lua:20807` | 目标区域 `flooded-cave` 正式译名为「淹没的洞穴」（与紧邻上一条 `QT3-099` 一致），将「被淹没洞穴」统一为「淹没的洞穴」。 | `data/quests/temple-of-creation.lua:71–100`、`data/zones/flooded-cave/zone.lua:21` |

### 排版格式（13 条 `POLISH`）

| 组件 | `formatting` 条数 | 修订要点与覆盖行号 |
| --- | ---: | --- |
| `mod-tome.lua` | 7 | 去除纯中文 `%s` 两侧多余半角空格（`QT1-054` `20135`、`QT2-062` `20428`）；英文单引号改中文双引号并将 `一个%s` 改为兼容 36 种材料的 `%s（1 份）`，保留 `#SLATE#  * ` 与 `#WHITE#`（`QT1-055` `20136`）；补齐阿拉伯数字两侧半角空格（`QT2-043` `20401` `8 金币`、`QT2-162` `20595` `15 点能量`、`QT2-164` `20597` `25 点能量`）；修复 `ToME4中` 粘连为 `ToME 中` 并对齐界面名「任务日志」与顺修分句，严格保留空行、尾随 `\n` 与 `#GOLD#...#WHITE#`（`QT3-139` `32493`）。 |
| `tome-orcs.lua` | 6 | 去除 `..` 跨条拼接产生的前导双半角空格（`QT4-046` `3639`）；去除纯中文与零宽标记前不对称半角空格，严格保留 `#{halfling}#` 与 `#{bold}##GOLD#...#LAST##{normal}#`（`QT4-061` `3675`、`QT4-108` `3766`）；补齐阿拉伯数字两侧半角空格（`QT4-091` `3727` `100 回合`、`QT4-171` `3893` `20 级` 并补全句末全角句号 `。`）；单字符省略号 `…` → `……`（`QT4-165` `3878`）。 |
| **合计** | **13** | 全部保留英文 `source`、`source_tag`、`args_order`、全部格式化占位符/颜色与字体控制符、列表前缀缩进及原始换行结构。 |

## 门禁校验与核验结果

- **改动边界**：仅修改 3 个 locale 文件合计 23 处译文条目（`mod-tome.lua` 16 处、`tome-cults.lua` 1 处、`tome-orcs.lua` 6 处）及新增本证据报告；未触碰 689 条 `KEEP` 或任何范围外条目，未触碰 `terminology/*.tsv` 或工具脚本。
- **结构与标记**：逐条核对 diff 确认，23 处修订的英文 `source`、第 3 参数 `source_tag`、全部 `%s`/`%d`、`#SLATE#  * `、`#LIGHT_GREEN#* `、`#LIGHT_BLUE#`、`#VIOLET#`、`#GOLD#`、`#WHITE#`、`#{halfling}#`、`#{bold}##GOLD#...#LAST##{normal}#` 及多行字面量换行结构（含 `mod-tome.lua:20641, 20661, 20725, 32493` 尾随 `\n`）均原样保留。
- **全量门禁**：
  - `bash tools/quick-gate.sh`：全部 PASS（0 errors / 0 warnings，0 runtime-collision，0 S2.4 reject）。
  - `bash tools/ci-gates.sh`：全部 15 项本地 CI 门禁 PASS（0 errors / 0 warnings，0 runtime-collision）。
