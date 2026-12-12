# k-kv-memory

K 语言的有界内存键值库库。**实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

128 个键的内存表，按版本比较后写入，支持双项原子批次、空值和删除。全局递增版本，不持久化。

## 使用

```k
import kv_memory from "kense-labs/k-kv-memory@main";
```

[实际接口](kv_memory.k) · [端到端调用示例](tests/e2e.k) · [有限域验证与反例](verification/README.md)

```sh
k run tests/e2e.k
k run verification/model.k
```

验证域为同键更新、版本匹配与失败批次回滚。 [原始设计](DESIGN.md)、[接口提案](API.md)与[验收规划](ACCEPTANCE.md)用于追踪后续工作，未覆盖的能力不计为已实现。
