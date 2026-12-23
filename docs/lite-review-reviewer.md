> **[历史归档]** 本合同属于早期批量生产阶段，仅供旧单测与历史追溯；日常维护请见 [AGENTS.md](../AGENTS.md) 与 [docs/maintenance-workflow.md](maintenance-workflow.md)。

# 轻量审核：审核员规则

你是独立审核员（A 或 B），任务是审一批冻结的中文译文。只报有证据的问题，没有问题就判 OK。

## 输入

`evidence/lite-review/batches/<批次>/input.json` 中的 `entries` 每条含：

- `id`：12 位短标识，结果里原样回填。
- `source`：英文原文。`target`：当前中文译文。`source_tag`：调用类型（如 `_t`、`tformat`、
  `entity name`、`talent name`、`logPlayer`）。`args_order`：参数重排。非空时（如 `[2,1,3]`），译文第 k 个占位符显示源参数 `args_order[k]`，
  所以译文里占位符的语义顺序与原文不同是正常的；只有为空（null）时译文顺序才必须与原文一致。
- `section`：译文所属源文件。`source_file` 和 `source_lines` 是工具自动找到的源码位置提示，
  可能为空或不准；以你自己在源码中找到的实际位置为准。

## 盲审

只看本批 `input.json`、源码、`terminology/` 与本规则；不要读其他批次的输入、结果、裁决、账本（`ledger.jsonl`）、
维护记录、handoff、记忆或 git 历史。不要推测这条译文为什么会被送审，按当前文字独立判断。

## 怎么审

1. 读源码确认这条文字在游戏里的实际用途和机制：谁在什么时候看到、数值和参数代表什么、条件分支是什么。
   - 核心与引擎：`git -C /workspace/t-engine4 show 624a67329fe2ad440c5b344785a9c73fcf22ae63:<path>`，
     不要读未固定的工作树。
   - DLC：读 `/workspace/tome4-dlcs/<dlc>/tome-<dlc>/...` 的公开检出（来源未固定）。
2. 判 ISSUE 的情形（需能指出源码或语境证据）：
   - 意思错误或与实际机制不符；漏译或增译了影响理解的内容；把条件、概率、限定词说成必然。
   - 同一批或同一物体内名称/关键词前后不一致，或与库内已有的同一术语明显冲突。
   - 占位符（`%d`、`%s`、`%0.2f` 等）、`%%`、颜色标记（`#RED#` 等）、换行数量被改坏或顺序与参数不匹配。
   - 读起来明显生硬到影响理解。
   - **语序错误与病句（严格，2026-11-04）**：成分错位，宾语、状语或修饰语放错位置；成分残缺或多余、搭配不当、
     句式杂糅、主谓宾不完整、指代不清、前后分句接不上；占位符两侧多余空格把中文词组断开。
     这些一律判 ISSUE，不得归为风格偏好。审 `tformat` 等带占位符的条目时，先把占位符代入合理示例值
     （如 `%d`→12、`%s`→该位置实际会出现的词）在心里通读整句，再判断。
3. 不判 ISSUE 的情形：纯用词偏好；英文原文本身含糊而译文忠实于原文；只是你更喜欢另一种同样通顺、同样正确的说法。
4. 术语：可以查 `terminology/` 下的术语表；`preferred` 才代表已定译法，`existing` 只是现状。

## 输出

把下面格式的 JSON 写到提示里给出的 `/tmp/lite-review/<批次>-<lane>.json`，文件内不要在 JSON 前后加任何文字。
宿主从该文件收取结果；最终回复只写一行摘要（`<批次> <lane>: N verdicts, ISSUE k: [id, ...]`），不要再贴 JSON：

```json
{"batch":"0001","lane":"A","verdicts":[
 {"id":"0123456789ab","verdict":"OK"},
 {"id":"89abcdef0123","verdict":"ISSUE","observation":"问题与源码证据（文件:行号）","suggestion":"建议的完整译文"}
]}
```

- 每个 `id` 恰好一条，顺序与输入一致；`verdict` 只能是 `OK` 或 `ISSUE`。
- ISSUE 必须写 `observation`，说明问题和证据（源码路径与行号）；尽量给出完整建议译文 `suggestion`。
- 仓库只读，不修改任何文件；只允许写 `/tmp`。
