# 有限域契约验证

- 实现提交 `6a33393d1fa171ec963f13fa840c111b2d9aaf0a`，工具 `k v0.2.2-1-gad64ed9-dirty (runtime 2f7840622c2e)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为128 个键的内存表，按版本比较后写入，支持双项原子批次、空值和删除。全局递增版本，不持久化。
- [独立判据及枚举](model.k) 生成 32 个观察值，期望为真的有 2 个，为假的有 30 个。
- 输入边界为同键更新、版本匹配与失败批次回滚。
- 契约文件 SHA-256 为 `d942f1eb5ab01aa00ca20350f116f46992ca2dd17580f84e0f25dee03f2339f3`。

## 结果

```text
states: 63 generated, 32 distinct, 0 left on queue, depth 2
actions (times enabled): Done=31 Evaluate=31
VERDICT: PASS
states: 65 generated, 33 distinct, 0 left on queue, depth 2
actions (times enabled): Done=32 Evaluate=32
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if expected != version { return false; }` 改为 `    if expected == version { return false; }` 后，第 1 号观察值出现反例。预期 1，实际 0，后置条件 1。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
