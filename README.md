# k-audio-flac

K1543 · 无损音频 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

纯 K FLAC 无损音频 STREAMINFO 块校验器，验证 fLaC 魔数、块大小区间(16..65535)、声道(1..8)与采样位深(4..32)。

## 架构与安装

根门面 [`audio_flac.k`](audio_flac.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import audio_flac;`：

```sh
k add kense-labs/k-audio-flac --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](audio_flac.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：魔数、块大小边界、声道与采样位深共 24 组 FLAC 验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
