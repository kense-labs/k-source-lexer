# k-source-lexer

K 语言的词法扫描器库。**实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

从指定字节偏移读取标识符、十进制整数、带转义的双引号串及单字节标点，跳过行注释。非 ASCII 有效码点按标识符处理，未实现完整 K 词法。

## 使用

```k
import source_lexer from "kense-labs/k-source-lexer@main";
```

[实际接口](source_lexer.k) · [端到端调用示例](tests/e2e.k) · [有限域验证与反例](verification/README.md)

```sh
k run tests/e2e.k
k run verification/model.k
```

验证域为单字节 0 到 255 的有效 token 与失败位置保留。 [原始设计](DESIGN.md)、[接口提案](API.md)与[验收规划](ACCEPTANCE.md)用于追踪后续工作，未覆盖的能力不计为已实现。
