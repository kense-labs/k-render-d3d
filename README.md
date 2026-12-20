# k-render-d3d

K1466 · 微软图形后端 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

纯 K Direct3D 12 适配器与描述符堆预算规划器，校验特性级别(110/120/121/122)、描述符堆容量上限与设备丢失状态。

## 架构与安装

根门面 [`render_d3d.k`](render_d3d.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import render_d3d;`：

```sh
k add kense-labs/k-render-d3d --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](render_d3d.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：特性级别、描述符数量与设备丢失状态共 24 组 D3D 适配器验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
