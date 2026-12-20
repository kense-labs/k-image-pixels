# k-image-pixels

K1401 · 像素缓冲 · **v0.2.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

紧密排列的 8 位灰度、灰度加透明度、RGB 和直通 RGBA，标记是否 sRGB，不做颜色转换。宽高各 1–65535，逻辑字节上限取调用方预算与 64 MiB 中较小者。分配前检查参数，不保证底层分配器预留或系统内存耗尽的恢复。

## 架构与安装

公开接口与实现位于 [`image_pixels.k`](image_pixels.k)。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import image_pixels;`：

```sh
k add kense-labs/k-image-pixels --version "^0.2.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](image_pixels.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：宽、高各 -1–4，通道 0–5，预算相对所需字节数差 -1–1。逐格计数验证偏移与全零初始化，失败时旧字节和元数据保留。透明边缘、奇数尺寸与最大整数见端到端。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
