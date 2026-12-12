# k-io-cursor

K 语言的二进制游标库。**实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

二进制游标按大端或小端读取 1 至 8 字节，越界不推进位置。

## 使用

```k
import io_cursor from "kense-labs/k-io-cursor@main";
```

[实际接口](io_cursor.k) · [端到端调用示例](tests/e2e.k) · [有限域验证与反例](verification/README.md)

```sh
k run tests/e2e.k
k run verification/model.k
```

验证域为起点 0..8、宽度 0..9，在全 1 字节流上检查读取范围和位置。 [原始设计](DESIGN.md)、[接口提案](API.md)与[验收规划](ACCEPTANCE.md)用于追踪后续工作，未覆盖的能力不计为已实现。
