# Carbon 第 6 批分层随机盲审抽查记录（2027-01-01）

## 样本口径

- 4 路 `antigravity/gemini-4-carbon` 分层随机盲审（`seed=2027010106`），共 240 条不重叠样本。
- 基线为 `master @ b8621868a`，修复分支为 `i18n/carbon-b6-fixes-20270101`。
- [第 5 批](carbon-sample-b5-20270101.md)与本批连续两批共抽查 480 条，P1 为 0。

## 盲审统计

| 维度 | 数量 | 占比 / 备注 |
| --- | ---: | --- |
| OK | 214 | 89.17% |
| P1 | 0 | 0.00% |
| P2 | 8 | 3.33% |
| advisory | 18 | 7.50%（非阻断，本次未改） |
| 占位符 / 格式 / 术语红线 / 跨组件键冲突 | 各 0 | 240/240 通过 |

## 已应用的修改（8 条 P2）

核心按固定源码 `t-engine4 @ 624a67329` 核验，Orcs 与 Cults 按官方 DLC 的 GPL v3 公开源码核验（提交未固定）。Items Vault 按仓库译文的离线、在线对话 section 核对。全库 11 个组件共 30,317 条规范译文，本次涉及 10 个不同的 `(source, source_tag)` 键、15 条译文。联动修正未另计样本，保留原有占位符、标记、换行与 `source_tag`。

| 编号 | 级别 | 位置 | 摘要与源码依据 |
| --- | --- | --- | --- |
| B6L1-10 | P2 | `mod-tome.lua:6848` | 核心 `damage_types.lua:781–786` 中 `mana-torn` 是奥术伤害的死亡消息，译为「被法力撕裂」。 |
| B6L1-12 | P2 | `mod-tome.lua:30243` | 核心 `combat-training.lua:176–190` 的「武器掌握」说明改为「使用剑、斧或狼牙棒时，增加 %d%% 武器伤害和 30 物理强度。」明确百分比加成作用于武器伤害。 |
| B6L2-19 | P2 | `mod-tome.lua:13184、10815` | 核心 `world-artifacts.lua:6681` 和 `egos/totems-powers.lua:186` 在没有目标时用 `a spot nearby` 填入战斗日志的 `#target#`，全库两处统一为「附近某处」。 |
| B6L3-08 | P2 | `mod-tome.lua:2691` | 核心 `achievements/kills.lua:247–256` 的「恐四症」成就计数达到 4 时解锁，译为「杀死史莱姆通道的全部4个BOSS。」 |
| B6L3-49 | P2 | `mod-tome.lua:37853` | 核心 `zones/arena/objects.lua:111–124` 的长弓可施展 `T_PIERCING_ARROW`，沿用技能名「穿透箭」，改为「穿透箭之榆木长弓」。 |
| B6L3-51 | P2 | `mod-tome.lua:6029、6047、6079、6059`，`tome-items-vault.lua:35、66` | 核心 `shertul-fortress-command-orb.lua:33、42、51`、`shertul-fortress-gladium-orb.lua:24`、`shertul-fortress-training-orb.lua:89` 与共享仓库 `items-vault-command-orb-offline.lua`、`items-vault-command-orb.lua` 对话中，5 条水晶球译文统一为「[不去动水晶球]」。同堡垒 `shertul-fortress-shimmer.lua:87` 对应的唯一镜子选项同步为「[不去动镜子]」。 |
| B6L4-30 | P2 | `tome-orcs.lua:8338、3145`（第 4 段在 `8351、3158`） | Orcs `lore/primal-forest.lua:70–81` 的《有关容忍》将魔法本有的危险性与其过时程度作比，两处均改为「让本就危险的魔法变得同样过时」。第 3145 行源串与源码一致，第二段末比第 8338 行多两个空格，构成不同键。前者已有「缩短 40%」，仅后者补空格，两处保留段末换行。 |
| B6L4-35 | P2 | `tome-cults.lua:768` | Cults `general/objects/world-artifacts.lua:649–651` 的死亡后描述直接指向项环，改为「你已经死了，不过这个项环似乎一点也不在乎……」。 |
