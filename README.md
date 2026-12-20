# k-business-subscriptions

K1889 · 订阅周期计划 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

订阅计费周期推进计划器，支持月/季/年周期步长推进与续订序号幂等校验，避免重放续订跳过多期。

## 架构与安装

根门面 [`business_subscriptions.k`](business_subscriptions.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import business_subscriptions;`：

```sh
k add kense-labs/k-business-subscriptions --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](business_subscriptions.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：订阅周期类型、取消态与续订序号重放共 16 组订阅周期验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
