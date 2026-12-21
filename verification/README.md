# 有限域契约验证

- 实现提交 `b73c23de3ed2074e283452937390ca9f997e37d0`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为字段线性映射转换器，对批量字段值执行 scale*x+offset 并校验结果位于 [min_out, max_out]，越界整批失败不改输出。
- [独立判据及枚举](model.k) 生成 24 个观察值，期望为真的有 20 个，为假的有 4 个。
- 输入边界为缩放因子 1..2、输出上限 5..12 与输入序列共 36 组字段转换。
- 契约文件 SHA-256 为 `86e9e67570d5bc9f01056438dee26308b26cc2858144a76caf7fd08c257f7169`。

## 结果

```text
states: 47 generated, 24 distinct, 0 left on queue, depth 2
actions (times enabled): Done=23 Evaluate=23
VERDICT: PASS
states: 49 generated, 25 distinct, 0 left on queue, depth 2
actions (times enabled): Done=24 Evaluate=24
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `        if y < min_out || y > max_out {` 改为 `        if y < min_out || y >= max_out {` 后，第 8 号观察值出现反例。预期 1，实际 0，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
