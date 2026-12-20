# k-test-fixture

K0846 · 测试资源管理 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

测试资源夹具生命周期管理器，追踪栈式资源获取与 LIFO 销毁，拒绝重复激活、容量越界与无效资源 ID。

## 架构与安装

根门面 [`test_fixture.k`](test_fixture.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import test_fixture;`：

```sh
k add kense-labs/k-test-fixture --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](test_fixture.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：容量 1..3、已有资源数 0..3 与新资源 ID 共 36 组夹具生命周期校验。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
