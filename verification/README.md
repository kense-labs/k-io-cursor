# 有限域契约验证

- 实现提交 `0df6de371a81f10bc459b2562059cc80e362478c`，工具 `k v0.2.2-1-gad64ed9-dirty (runtime 2f7840622c2e)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为二进制游标按大端或小端读取 1 至 8 字节，越界不推进位置。
- [独立判据及枚举](model.k) 生成 90 个观察值，期望为真的有 36 个，为假的有 54 个。
- 输入边界为起点 0..8、宽度 0..9，在全 1 字节流上检查读取范围和位置。
- 契约文件 SHA-256 为 `06af9075614076ab53d6d65f089b5630abc91df13ce862f23c5d482d86d18983`。

## 结果

```text
states: 179 generated, 90 distinct, 0 left on queue, depth 2
actions (times enabled): Done=89 Evaluate=89
VERDICT: PASS
states: 181 generated, 91 distinct, 0 left on queue, depth 2
actions (times enabled): Done=90 Evaluate=90
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if n < 1 || n > 8 || c.pos < 0 || c.pos > s.len - n { return 0, false; }` 改为 `    if n < 1 || n >= 8 || c.pos < 0 || c.pos > s.len - n { return 0, false; }` 后，第 8 号观察值出现反例。预期 1，实际 0，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
