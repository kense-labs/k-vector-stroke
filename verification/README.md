# 有限域契约验证

- 实现提交 `14bf58028132932b1db157e8632f02e03e93214f`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为纯 K 矢量描边轮廓扩展器，按线宽、端点帽(Butt/Round/Square)与斜接上限计算外扩包围盒与轮廓顶点数。
- [独立判据及枚举](model.k) 生成 24 个观察值，期望为真的有 3 个，为假的有 21 个。
- 输入边界为线宽(0..10)、端点帽类型(0..3)与斜接上限共 24 组描边验证。
- 契约文件 SHA-256 为 `1388737394aba2d11c3b749f782450b723c38969c217766ddb124db6ad61ad1c`。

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

在临时副本把 `    if req.stroke_width <= 0 || req.stroke_width > 1000 {` 改为 `    if req.stroke_width < 0 || req.stroke_width > 1000 {` 后，第 9 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
