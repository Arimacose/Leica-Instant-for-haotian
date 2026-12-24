# Leica一瞬 for haotian

面向小米 15 Pro（haotian）的徕卡一瞬适配。当前正式版为 **R3.1.1**。

[下载 R3.1.1 APK](https://github.com/Arimacose/Leica-Instant-for-haotian/releases/download/R3.1.1/Leica-R3.1.1.apk) · [更新日志](docs/R3.1.1.md) · [GitHub Release](https://github.com/Arimacose/Leica-Instant-for-haotian/releases/tag/R3.1.1)

**R3.2 独立测试版** 新增机型能力探测，加快传奇一瞬和 35 mm 虚化 Pro 处理，继续修复水印与照片保存问题。可与正式版共存。

[下载 R3.2 测试版 APK](https://github.com/Arimacose/Leica-Instant-for-haotian/releases/download/R3.2-test/Leica-R3.2-test.apk) · [更新日志与实测数据](docs/R3.2-test.md) · [预发布页](https://github.com/Arimacose/Leica-Instant-for-haotian/releases/tag/R3.2-test)

**本仓库现公开 R1-d 的部分原创适配层源码，采用 MIT 许可。完整 APK 包含第三方相机代码和资源，不属于整体 MIT 开源；本仓库也不能单独从源码构建完整相机 APK。** 许可边界见 [LICENSING.md](LICENSING.md)。

Leica Instant for haotian is a community camera adaptation for Xiaomi 15 Pro.
This repository publishes the project's original adaptation helpers under MIT;
the complete camera APK depends on third-party components outside that grant.

## R3.1.1 更新

- 修复徕卡一瞬 M9、M10R 开启白框水印后回退到备用影调的问题。
- 修复虚化 Pro 把水印一起虚化、传奇一瞬重复添加水印的问题。
- 小米 15 Pro 默认使用多摄 SAT，改善 5× 拍照时从潜望长焦切回主摄裁切的问题。
- 优化拍摄后的处理和保存流程，退出后记住最近的拍摄设置。

徕卡一瞬与传奇一瞬可分别选择 M3、M9 和 M10R。虚化 Pro 独立开关，首次使用默认关闭。应用保留基础 AI 拍摄功能，支持实况照片和录像，并适配了 Dolby Vision。

**安装**　同签名的 R2.1、R3 用户可直接覆盖升级。正式版与独立测试版、系统相机可以共存，安装无需修改系统相机、system 或 vendor。
## 已公开的源码

2026-10-24 根据正式 R1-d APK 与保留的适配开发材料整理：

| 路径 | 内容 |
| --- | --- |
| [src/main/java/org/haotian/palette](src/main/java/org/haotian/palette) | 22 个 Java 文件：调色盘、专业模式桥接、配方管理、原生资源适配等 |
| [src/main/smali/org/haotian/leicaport](src/main/smali/org/haotian/leicaport) | 30 个 Smali 文件：相机路由、OEM 拍摄策略、夜景控制、录像停止生命周期等 |
| [tools](tools) | 编译、DEX 身份转换、汇编与已发布类比对工具 |
| [tests](tests) | 现有调色盘参数回归测试 |

源码核验结果：22 个 Java 文件重编译后生成的 **155 个类**，以及重新汇编的 **30 个适配类**，均与 R1-d 中对应类的标准化反汇编一致；现有调色盘回归测试通过。比较忽略调试信息和 `const-string/jumbo` 编码差异。

- [构建与验证方法](docs/BUILD.md)
- [源码来源、覆盖范围与验证记录](docs/SOURCE_PROVENANCE.md)
- [MIT License](LICENSE) 与 [许可范围](LICENSING.md)

构建输出是适配层 JAR/DEX，不是独立可安装的相机。上游相机实现、集成补丁、原生库、算法模型与素材等未包含在本次源码公开范围内。源码对应性检查不代表新增实机拍照或录像验收；完整 APK 的历史发布状态与各功能的实测范围仍应分开判断。

## 历史版本

- [R3.1.1](https://github.com/Arimacose/Leica-Instant-for-haotian/releases/tag/R3.1.1) · 当前正式版
- [R2.1](https://github.com/Arimacose/Leica-Instant-for-haotian/releases/tag/R2.1) · 新增传奇一瞬和虚化 Pro
- [R1-e](https://github.com/Arimacose/Leica-Instant-for-haotian/releases/tag/R1-e) · 新增实况照片，改善调色盘和处理速度

<details>
<summary>更早的版本与 R1-e 更新记录</summary>

**R1-e** 新增实况照片，修复调色盘遮挡取景画面的问题，优化成片速度并改进冷启动。

- R1-d
- R1-c
- R2-c，优先使用 OEM 能力，按环境和输出组合处理回退。当时只完成构建与静态检查，跨系统和录像效果未实测。
- R1 1006a、R2 1006a、R1 1004a、R2 1005a、R2 1005b

</details>
