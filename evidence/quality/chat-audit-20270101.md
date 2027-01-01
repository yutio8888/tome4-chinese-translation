# 对话文本（`chats`）质量审核与修订记录（2027-01-01）

以 `master @ 93dbe7383` 为基线，对全库 11 组件共 1,470 条对话区条目（覆盖 120 个 `data/chats/` 段落）执行预扫描，从中抽提 318 条高价值候选进入 4 路并行只读审核。

审核共产出 45 条 `POLISH`、3 处必选共享运行键同步（含 `CH3-78` `mod-tome.lua:6734` 及 2 处批外共享键）与 1 处批外相邻选项联动，合计精准落地 **49** 处修订；其余 273 条原审 `KEEP` 中除 `CH3-78` 随 `CH4-70` 跨组件同步外均保持原样。全部现译与修订文本均通过 S2.4 `reject` 红线（0 命中）及跨组件/同组件共享运行键核查（0 冲突）。

- **基线提交**：`master @ 93dbe7383`
- **源码核验锚点**：
  - 核心组件（`mod-tome.lua` 32 处）及引擎对话宏/控制符渲染逻辑（`engine/Chat.lua`、`engine/dialogs/Chat.lua`、`engine/I18N.lua`、`class/Object.lua`、`class/EscortRewards.lua`）：固定提交 **`t-engine4 @ 624a67329`**（`624a67329fe2ad440c5b344785a9c73fcf22ae63`）
  - 三大官方 DLC（`tome-ashes-urhrok.lua` 2 处、`tome-cults.lua` 4 处、`tome-orcs.lua` 8 处）：核验 `/workspace/tome4-dlcs` 中的 GPL v3 公开源码（**DLC 源码提交未固定**）
  - 共享仓库组件（`tome-items-vault.lua` 3 处）：**无公开源码**，仅结合本组件全文上下文与全库术语/排版规范审校，不做无源码依据的机制臆测

## 四路统计

| 分路 | 范围 | 候选 | 机制准确 | 流畅度 | 排版格式 | 共享键/联动 | 落地 | KEEP | S2.4 命中 | 键冲突 |
| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| CH1 | 核心 `mod-tome.lua`（`alchemist-derth.lua` 至 `eidolon-plane.lua`，24 段） | 81 | 1 | 0 | 13 | 0 | 14 | 67 | 0 | 0 |
| CH2 | 核心 `mod-tome.lua`（`eidolon-plane.lua` 至 `paradoxology.lua`，25 段） | 81 | 1 | 1 | 6 | 0 | 8 | 73 | 0 | 0 |
| CH3 | 核心 `mod-tome.lua`（`point-zero-zemekkys.lua` 至 `zigur-trainer.lua`，31 段） | 81 | 3 | 0 | 4 | 1 | 8 | 74 | 0 | 0 |
| CH4 | 官方 DLC 与共享仓库（Ashes / Cults / Items Vault / Orcs，19 段） | 75 | 1 | 2 | 13 | 0 | 16 | 59 | 0 | 0 |
| 批外同步 | `mod-tome.lua:12420, 38758`（共享键）+ `tome-orcs.lua:299`（相邻选项） | — | 0 | 0 | 0 | 3 | 3 | — | 0 | 0 |
| **合计** | **核心 + 3 官方 DLC + Items Vault** | **318** | **6** | **3** | **36** | **4** | **49** | **273** | **0** | **0** |

> 口径说明：45 条 `POLISH` 由 6 条 `accuracy`、3 条 `fluency` 与 36 条 `formatting` 构成；另加 3 处必选共享键同步（批内原审 `KEEP` 的 `CH3-78` `mod-tome.lua:6734` 与批外 `mod-tome.lua:12420, 38758`）及 1 处批外相邻选项联动（`tome-orcs.lua:299`），共精准落地 49 处；`CH1-39` 附注提及的批外引言行 `mod-tome.lua:4206` 不在本次范围，保持原样。

## 49 处变更分类清单

核心源码路径相对于 `game/modules/tome/data/`（`engine/` 位于 `game/engines/default/engine/`，`Object.lua`、`EscortRewards.lua` 位于 `game/modules/tome/class/`）；DLC 源码路径相对于各组件目录（提交未固定）。

### 机制准确（6 条 `POLISH`）

| ID | `file:line` | 修订要点 | 源码锚点 |
| --- | --- | --- | --- |
| CH1-39 | `mod-tome.lua:4210` | `unlocks talent category` 实际调用 `learnTalentType("spell/staff-combat", true)`，由「解锁技能类别」纠偏并统一为「解锁技能树」，对齐同菜单上下选项与升级界面。 | `chats/angolwen-staves-store.lua:49–53` |
| CH2-18 | `mod-tome.lua:5067` | 纠偏世界观地理事实 `the Naloren lands`（「纳鲁精灵大陆」→「纳鲁精灵领地」），并补齐末句 `orc pride` / `for our survival`（「兽人部落」「为了生存」）。 | `chats/gates-of-morning-main.lua:43–46` |
| CH3-37 | `mod-tome.lua:6363` | 出口地形实体 `"RIFT"` 由「时空裂缝」统一为规范术语「时空裂隙」，与同区域地形/符文译名对齐并与 `crack in spacetime` 区分。 | `chats/temporal-rift-end.lua:24–46` |
| CH3-51 | `mod-tome.lua:6561` | 补全漏译的「原本和一队太阳骑士同行」剧情先行指代，消除第二句「我的伙伴们」指代悬空，并同步将单字符省略号 `…` 改为 `……`。 | `chats/unremarkable-cave-fillarel.lua:28–33` |
| CH3-69 | `mod-tome.lua:6626` | `confusion_immune` 旧译「混乱抵抗」统一为规范面板术语「混乱免疫」，补齐 `+15` 与 `+10%%` 后半角空格，严格保留 `logPlayer` 所需的双百分号 `%%`。 | `chats/yeek-wayist.lua:49–53` |
| CH4-51 | `tome-orcs.lua:470` | 还原 `whoever gets the killing blow`（「谁拿下致命一击」）冷幽默语义并消除凭空增译的阳性代词「他」，补回漏译 `stylish` / `Oh` 并规范「一万金币」。 | `orcs/data/chats/kaltor-shop.lua:53–61` |

### 流畅度与术语统一（3 条 `POLISH`）

| ID | `file:line` | 修订要点 | 源码锚点 |
| --- | --- | --- | --- |
| CH2-59 | `mod-tome.lua:5426` | `NICE %s` 由「大好%s」改为「好%s」，消除代入 `GIRL`（女孩）/ `GUY`（男人）时产生的「大好女孩」生硬搭配。 | `chats/last-hope-melinda-father.lua:139` |
| CH4-49 | `tome-orcs.lua:460` | 承前省略主语，删去泛指阳性代词「他」（「现在又回来买东西了！」），自然兼容女性玩家角色。 | `orcs/data/chats/kaltor-shop.lua:39–45, 65–69` |
| CH4-60 | `tome-orcs.lua:516` | `wand` 由「魔棒」对齐手札与全库物品术语「魔杖」，`corrupted magic` 对齐「腐化魔法」，理顺让步逻辑与重复翻译腔，并清理 `他……  他` 省略号后双空格。 | `orcs/data/chats/metash.lua:83–89`、`lore/palace-fumes.lua` |

### 共享运行键与相邻选项联动（4 处）

| 联动项 | 覆盖位置 | 统一落地译文 | 说明 |
| --- | --- | --- | --- |
| `CH1-17` 同组件共享键 | `mod-tome.lua:4038, 12420`（新增同步 1 处） | `#ROYAL_BLUE#傀儡决定将名字更改为#{bold}#%s#{normal}#。` | 两处 `%s` 均传入泰勒斯傀儡纯中文名，同步去除 `#{bold}#%s#{normal}#` 前多余空格，保持组件内零冲突。 |
| `CH4-70` 跨组件共享键 | `tome-orcs.lua:567`、`mod-tome.lua:6734, 38758`（新增同步 2 处） | `你不能再使用%s，它已被魔法所污染。` | 统一去除 `logPlayer` 中纯中文装备名 `%s` 左侧残留不对称空格，三处跨组件共享运行键零冲突。 |
| `CH4-30` 相邻选项联动 | `tome-orcs.lua:296, 299`（新增同步 1 处） | `[支付 500 金币和一点技能树解锁点]` | 随 `CH4-30` 正文补齐 `500 金币` 空格，同对话紧邻支付选项同步补空保持版式一致。 |

### 排版格式（36 条 `POLISH`）

| 组件 | `formatting` 条数 | 修订要点与覆盖行号 |
| --- | ---: | --- |
| `mod-tome.lua` | 23 | 清理纯中文 `%s`、`@playerdescriptor.race@`、`@npcname@` 与格式标签外侧多余半角空格（`CH1-17` `4038`、`CH1-20` `4055` 严格保留 `\t\t`、`CH1-27` `4075`、`CH1-29` `4108`、`CH1-30` `4109`、`CH1-55` `4476`、`CH1-63` `4651`、`CH1-66` `4667`、`CH1-67` `4668`、`CH1-68` `4669`、`CH1-69` `4670`、`CH2-11` `5009`、`CH2-12` `5015`、`CH2-13` `5023`、`CH2-32` `5202` `%s%s戒指`、`CH3-20` `6168` 严格保留 `<<<...>>>`/`***...***#{italic}#` 及末尾 `\n`、`CH3-45` `6487`、`CH3-46` `6492`）；清理残留英文 ` -- ` 与双半角空格（`CH1-64` `4652`、`CH1-75` `4824` 严格保留末尾 `\n`）；补齐 `%d` / `%0.2f` 数值空格并统一全库模板 `（熟练度 %0.2f）`（`CH2-69` `5572`、`CH2-70` `5574`、`CH3-67` `6603`）。 |
| `tome-ashes-urhrok.lua` | 2 | 单字符省略号 `…` → `……`（`CH4-01` `1757`）；清理全角省略号后多余半角空格（`CH4-04` `1779`）。 |
| `tome-cults.lua` | 4 | 统一单字符省略号 `…` → `……`（`CH4-12` `194`、`CH4-15` `207`、`CH4-18` `224`、`CH4-24` `246`）。 |
| `tome-items-vault.lua` | 3 | 规范色标后半角冒号 `: ` → `：`，补齐 `3` 与英文专名 `Steam` 两侧半角空格，严格保留 `53` 行前导换行 `\n` 及 `#ANCIENT_WHITE#` 标记（`CH4-26` `17`、`CH4-28` `42`、`CH4-29` `53`）。 |
| `tome-orcs.lua` | 4 | 补齐 `500 金币` 半角空格（`CH4-30` `296`）；单字符省略号 `…` → `……`（`CH4-39` `394`）；规范呼语标点 `，@playername@！`、去除 `#{italic}#` 前不对称空格及冗余重复代词「你」（`CH4-40` `401`）；去除纯中文装备名 `%s` 左侧残留空格（`CH4-70` `567`）。 |
| **合计** | **36** | 全部保留英文 `source`、`source_tag`、`args_order`、全部对话宏/格式化占位符/颜色与舞台标记、选项方括号与原始换行/缩进结构。 |

## 门禁校验与核验结果

- **改动边界**：仅修改 5 个 locale 文件合计 49 处译文条目（`mod-tome.lua` 32 处、`tome-ashes-urhrok.lua` 2 处、`tome-cults.lua` 4 处、`tome-items-vault.lua` 3 处、`tome-orcs.lua` 8 处）及新增本证据报告；未触碰批外 `mod-tome.lua:4206`，未触碰 `terminology/*.tsv` 或工具脚本。
- **结构与标记**：通过 Lua 运行时解析前后比对确认，49 处修订的英文 `source`、第 3 参数 `source_tag`、第 4 参数 `args_order`、全部 `@playername@`/`@playerdescriptor.race@`/`@npcname@`、`%s`/`%d`/`%0.2f`/`%%`、`#COLOR#`/`#{bold}#`/`#{italic}#`/`<<<...>>>`/`***...***`、`[...]` 及特殊换行/缩进（`:4055` `\t\t`、`:4824` 尾换行、`:6168` 尾换行、`tome-items-vault.lua:53` 首换行）均原样保留。
- **全量门禁**：
  - `bash tools/quick-gate.sh`：全部 PASS（0 errors / 0 warnings，0 runtime-collision，0 S2.4 reject）。
  - `bash tools/ci-gates.sh`：全部 15 项本地 CI 门禁 PASS（0 errors / 0 warnings，0 runtime-collision）。
