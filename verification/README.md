# 有限域契约验证

- 实现提交 `171a2a7f65ed0c5436a9c1ed94c834e983f0eaf9`，工具 `k v0.2.2-1-gad64ed9-dirty (runtime 2f7840622c2e)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为从指定字节偏移读取标识符、十进制整数、带转义的双引号串及单字节标点，跳过行注释。非 ASCII 有效码点按标识符处理，未实现完整 K 词法。
- [独立判据及枚举](model.k) 生成 256 个观察值，期望为真的有 93 个，为假的有 163 个。
- 输入边界为单字节 0 到 255 的有效 token 与失败位置保留。
- 契约文件 SHA-256 为 `ec6aa152f8cf396c4ebaed7f7cb346aa70843bd15fae872a5a735e18f23961cc`。

## 结果

```text
states: 511 generated, 256 distinct, 0 left on queue, depth 2
actions (times enabled): Done=255 Evaluate=255
VERDICT: PASS
states: 513 generated, 257 distinct, 0 left on queue, depth 2
actions (times enabled): Done=256 Evaluate=256
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    else if first < 32 || first == 127 { return false; }` 改为 `    else if first < 34 || first == 127 { return false; }` 后，第 33 号观察值出现反例。预期 1，实际 0，后置条件 1。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
