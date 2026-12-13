## 给启动器图标加自适应结构与 Monochrome 层

> ### ⚠️ 商标与许可声明（合并前请先阅读）
>
> - **商标归属**：「Leica」「徕卡」及红点手写体字标为 **Leica Camera AG** 的注册商标。本贡献属于**非官方、非商业**的社区外观定制，**不表示**与 Leica Camera AG 或小米存在任何隶属、赞助或背书关系。
> - **仅作指名性使用**：该标识只用于指代本仓库已经在适配的那个应用——其发布 APK 本就带有 Leica 名称、徕卡滤镜与小米 × 徕卡开机动画。本贡献不把它当作、也不宣称它是官方品牌资产。
> - **来源清白**：图标**并非**从任何 Leica / 小米 APK 或资源中提取。字标轮廓取自 Simple Icons 的 `leica` 图形（**CC0-1.0**，公共领域贡献），版式（满出血红底、字标位置、单色层）为本 PR 原创。
> - **新增文件的许可**：本目录的矢量 XML、PNG 与脚本按仓库既有的 **MIT** 条款提供，与 `LICENSING.md` 一致；MIT 只覆盖这些新增文件，不能也不构成任何商标授权。
> - **可以放心拒绝**：若维护者不希望引入第三方品牌标识，可直接关闭本 PR，仓库其他部分不受影响；改用中性方案（字母 `L` 单字标、相机镜头图形，或保留现有图标）也不需改动别处。
> - **若采纳**：请把本声明保留在合并提交信息或 `contrib/launcher-icon/README.md` 中。

### 现状

`R1-e` 的启动器图标是 `res/mipmap-{x,xx,xxx}hdpi-v4/fb6.webp` 三张旧式位图：

- 没有 `mipmap-anydpi-v26` 变体，不是 Adaptive Icon；
- 没有 `<monochrome>` 层，Android 13+ 桌面无法把它纳入「主题图标」，因此永远不跟随壁纸配色；
- 旧式图标在部分桌面上会被套一个白色底板，视觉上和系统图标不一致。

### 改动

新增（不改动任何既有资源）：

| 文件 | 内容 |
| --- | --- |
| `res/drawable/leica_bg.xml` | 满出血红底 `#E20612`，108×108dp |
| `res/drawable/leica_fg.xml` | 白色 Leica 手写字标，`evenOdd` 正形 |
| `res/drawable/leica_mono.xml` | 同一字标的单色层 |
| `res/mipmap-anydpi-v26/fb6.xml` | `background / foreground / monochrome` 三层自适应图标入口 |

名称沿用现有 mipmap 资源名 `fb6`（`0x7f110000`），所以 `AndroidManifest.xml` 不需要任何修改，API 26+ 会自动优先使用 `anydpi-v26` 变体。

### 设计说明

- 背景层整片铺满，圆形 / 方圆 / 圆角方形 / 方形遮罩都不会露底；
- 字标宽 56dp、高约 25dp，落在 66dp 安全区内，任何遮罩下都不会被裁；
- 单色层只保留字标，主题图标渲染时呈现「壁纸色调字标」，与官方应用的 Monet 表现一致。

预览见图：`contrib/launcher-icon/preview.png`。

### 验证

在本机 Xiaomi 15 Pro（Android 17 / PixelOS，Pixel Launcher）上用同样的资源打成独立空壳 APK 安装验证：图标显示为红底白字标，圆形遮罩下为完整 Leica 红点；开启「主题图标」后单色层按壁纸取色。

### 集成

见 `contrib/launcher-icon/README.md`，或：

```sh
apktool d Leica-R1-e.apk -o work
sh contrib/launcher-icon/apply.sh work fb6
apktool b work -o Leica-R1-e-icon.apk
```

### 许可（摘要）

详见开头的商标与许可声明。一句话：新增的矢量/PNG 与脚本可按仓库 MIT 条款提供；字标轮廓取自 Simple Icons（CC0）；Leica / 徕卡为 Leica Camera AG 商标，本改动仅作界面外观定制，不代表官方关联。
