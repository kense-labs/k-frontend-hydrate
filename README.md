# k-frontend-hydrate

K1350 · 预渲染页面接管 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

SSR 预渲染页面水合接管器，比对服务端与客户端 DOM 节点数与根标签签名并在失配时安全触发降级重绘。

## 架构与安装

根门面 [`frontend_hydrate.k`](frontend_hydrate.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import frontend_hydrate;`：

```sh
k add kense-labs/k-frontend-hydrate --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](frontend_hydrate.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：SSR 节点数、客户端节点数与根签名共 48 组水合验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
