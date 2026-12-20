# k-container-exec

K0976 · 容器命令会话 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

容器命令执行会话管理器，校验容器运行态、命令非空、TTY 与 detach 模式合法性以及并发 exec 会话上限。

## 架构与安装

根门面 [`container_exec.k`](container_exec.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import container_exec;`：

```sh
k add kense-labs/k-container-exec --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](container_exec.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：容器状态（0..2）、活跃会话数、命令与 TTY/detach 组合共 48 组会话启动校验。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
