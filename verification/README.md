# 有限域契约验证

- 实现提交 `33f2b6ec0e9704031b1ba6d47e61f79f616ccdc4`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为容器命令执行会话管理器，校验容器运行态、命令非空、TTY 与 detach 模式合法性以及并发 exec 会话上限。
- [独立判据及枚举](model.k) 生成 36 个观察值，期望为真的有 4 个，为假的有 32 个。
- 输入边界为容器状态（0..2）、活跃会话数、命令与 TTY/detach 组合共 48 组会话启动校验。
- 契约文件 SHA-256 为 `283c2866e7d0bf54fa5da55abfe6fca12836d7bf2c7558e43ee949fa47633529`。

## 结果

```text
states: 71 generated, 36 distinct, 0 left on queue, depth 2
actions (times enabled): Done=35 Evaluate=35
VERDICT: PASS
states: 73 generated, 37 distinct, 0 left on queue, depth 2
actions (times enabled): Done=36 Evaluate=36
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if c.active_execs >= c.max_execs {` 改为 `    if c.active_execs > c.max_execs {` 后，第 22 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
