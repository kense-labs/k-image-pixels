# k-image-pixels

K1401 · 像素缓冲 · **实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

紧密排列的 8 位灰度、灰度加透明度、RGB 和直通 RGBA，标记是否 sRGB，不做颜色转换。宽高各 1–65535，逻辑字节上限取调用方预算与 64 MiB 中较小者。分配前检查参数，不保证底层分配器预留或系统内存耗尽的恢复。

## 使用与验证

在消费项目运行 `k add kense-labs/k-image-pixels` 和 `k lock`，然后在源码中使用 `import image_pixels;`。

[实现](image_pixels.k) · [端到端示例](tests/e2e.k) · [验证记录与反例](verification/README.md)

~~~sh
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
~~~

宽、高各 -1–4，通道 0–5，预算相对所需字节数差 -1–1。逐格计数验证偏移与全零初始化，失败时旧字节和元数据保留。透明边缘、奇数尺寸与最大整数见端到端。

[设计](DESIGN.md)、[接口草案](API.md)和[验收规划](ACCEPTANCE.md)保留立项时的约定。已验证边界以当前证据为准。
