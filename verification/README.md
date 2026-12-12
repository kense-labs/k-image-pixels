# 有限域契约验证

- 实现提交 `d518a9e6cac1093c452cf836a0ec46b99ad2867e`，工具 `k v0.4.1-65-gaa152f5 (runtime ad0b647c1a57)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为紧密排列的 8 位灰度、灰度加透明度、RGB 和直通 RGBA，标记是否 sRGB，不做颜色转换。宽高各 1–65535，逻辑字节上限取调用方预算与 64 MiB 中较小者。分配前检查参数，不保证底层分配器预留或系统内存耗尽的恢复。
- [独立判据及枚举](model.k) 生成 648 个观察值，期望为真的有 128 个，为假的有 520 个。
- 输入边界为宽、高各 -1–4，通道 0–5，预算相对所需字节数差 -1–1。逐格计数验证偏移与全零初始化，失败时旧字节和元数据保留。透明边缘、奇数尺寸与最大整数见端到端。
- 契约文件 SHA-256 为 `bee6d668fabd6166491b7978941e7be9ae3c260f3d0e7fbcf4ebca61f0bfd030`。

## 结果

```text
states: 1295 generated, 648 distinct, 0 left on queue, depth 2
actions (times enabled): Done=647 Evaluate=647
VERDICT: PASS
states: 1297 generated, 649 distinct, 0 left on queue, depth 2
actions (times enabled): Done=648 Evaluate=648
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `n > budget` 改为 `n >= budget` 后，第 256 号观察值出现反例。预期 1，实际 0，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
