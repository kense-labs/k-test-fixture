# 有限域契约验证

- 实现提交 `d67c7dc658a575473e21d7b65c377da39922a0e7`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为测试资源夹具生命周期管理器，追踪栈式资源获取与 LIFO 销毁，拒绝重复激活、容量越界与无效资源 ID。
- [独立判据及枚举](model.k) 生成 32 个观察值，期望为真的有 14 个，为假的有 18 个。
- 输入边界为容量 1..3、已有资源数 0..3 与新资源 ID 共 36 组夹具生命周期校验。
- 契约文件 SHA-256 为 `3aa2c097a017fa2e8583e29f1d7fb19da9114340884a0cff0d9ba665862535db`。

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

在临时副本把 `    if test_fixture_core::has_id(fx.ids[..], fx.depth, res_id) {` 改为 `    if res_id == 9999 {` 后，第 16 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
