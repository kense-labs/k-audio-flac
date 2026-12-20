# 有限域契约验证

- 实现提交 `35f8573514c53dd20a42eb7d30957f30d93782fc`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为纯 K FLAC 无损音频 STREAMINFO 块校验器，验证 fLaC 魔数、块大小区间(16..65535)、声道(1..8)与采样位深(4..32)。
- [独立判据及枚举](model.k) 生成 12 个观察值，期望为真的有 2 个，为假的有 10 个。
- 输入边界为魔数、块大小边界、声道与采样位深共 24 组 FLAC 验证。
- 契约文件 SHA-256 为 `86e28775a9fee034791479d61603c00b8c59bb98afe4807e533d46e24eeb2145`。

## 结果

```text
states: 23 generated, 12 distinct, 0 left on queue, depth 2
actions (times enabled): Done=11 Evaluate=11
VERDICT: PASS
states: 25 generated, 13 distinct, 0 left on queue, depth 2
actions (times enabled): Done=12 Evaluate=12
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if req.min_block < 16 || req.max_block < req.min_block || req.max_block > 65535 {` 改为 `    if req.min_block < 1 || req.max_block < req.min_block || req.max_block > 65535 {` 后，第 3 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
