# 启动器图标补丁 / Launcher icon patch

为 Leica一瞬 提供 **原生自适应图标（Adaptive Icon）+ Monochrome 层**，使桌面图标在 Android 13+ 能参与 Material You / Monet 主题取色。

> 现状：`R1-e` 的启动器图标是 `res/mipmap-{x,xx,xxx}hdpi-v4/fb6.webp` 三张旧式位图，没有 `mipmap-anydpi-v26`，也没有 `monochrome` 层。因此桌面只能按旧式图标处理，永远不跟随壁纸配色。

## 效果

![preview](preview.png)

- 背景层：`#E20612` 满出血红底（108×108dp），任何遮罩（圆形 / 方圆 / 圆角方 / 方）都不露底；
- 前景层：白色 Leica 手写字标（正形，`evenOdd`），宽 56dp、高约 25dp，位于 66dp 安全区内；
- Monochrome 层：同一字标，供 Android 13+ 桌面取壁纸色渲染。

## 文件

```
res/drawable/leica_bg.xml              背景层（满出血红底）
res/drawable/leica_fg.xml              前景层（白色字标）
res/drawable/leica_mono.xml            单色层
res/mipmap-anydpi-v26/fb6.xml          自适应图标入口（名字与现有 mipmap 资源同名）
png/leica-color-{48..512}.png          彩色导出（满出血）
png/leica-monochrome-{48..512}.png     单色导出（透明底）
```

## 集成（apktool 打包步骤）

```sh
apktool d Leica-R1-e.apk -o work

mkdir -p work/res/mipmap-anydpi-v26
cp res/drawable/leica_bg.xml res/drawable/leica_fg.xml res/drawable/leica_mono.xml work/res/drawable/
cp res/mipmap-anydpi-v26/fb6.xml work/res/mipmap-anydpi-v26/

apktool b work -o Leica-R1-e-icon.apk
# 按原有流程签名
```

或者直接跑：`sh apply.sh /path/to/apktool-project`

### 资源名

`mipmap-anydpi-v26/` 里的文件名**必须**等于现有启动器图标资源名。`R1-e` 中该资源是混淆后的 `fb6`（资源 ID `0x7f110000`，`AndroidManifest.xml` 里为 `android:icon="@7F110000"`），所以补丁按 `fb6.xml` 提供。

若你的基线 APK 用了别的名字（如 `ic_launcher`），把文件改成同名即可：

```sh
aapt2 dump resources base.apk | grep -A1 "type mipmap"
```

### 注意

- 无需改 `AndroidManifest.xml`：`android:icon` 已指向该 mipmap，v26+ 会自动选中 `anydpi-v26` 变体。
- 可以顺便删掉 `res/mipmap-*dpi*/fb6.webp`（`minSdk 29` ≥ 26，用不到），可省约 38 KB；不删也没有副作用。
- Monochrome 层只在 Android 13+ 且桌面开启「主题图标」时生效；Android 8–12 会忽略该层，回落到红底白字标。
- 如果希望连旧式桌面也统一，可用 `png/leica-color-<density>.png` 覆盖同名 `fb6.webp`（可选）。

## 许可与商标

- 本目录下的矢量 XML、PNG 与脚本为本贡献新增，可按仓库既有 MIT 条款一并提供。
- 字标轮廓取自 [Simple Icons](https://simpleicons.org/) 的 Leica 图形（CC0）。
- “Leica / 徕卡”为 Leica Camera AG 商标；本补丁仅作界面外观定制，不代表任何官方关联或背书。

> ### ⚠️ 商标与许可声明（合并前请先阅读）
>
> - **商标归属**：「Leica」「徕卡」及红点手写体字标为 **Leica Camera AG** 的注册商标。本贡献属于**非官方、非商业**的社区外观定制，**不表示**与 Leica Camera AG 或小米存在任何隶属、赞助或背书关系。
> - **仅作指名性使用**：该标识只用于指代本仓库已经在适配的那个应用——其发布 APK 本就带有 Leica 名称、徕卡滤镜与小米 × 徕卡开机动画。本贡献不把它当作、也不宣称它是官方品牌资产。
> - **来源清白**：图标**并非**从任何 Leica / 小米 APK 或资源中提取。字标轮廓取自 Simple Icons 的 `leica` 图形（**CC0-1.0**，公共领域贡献），版式（满出血红底、字标位置、单色层）为本 PR 原创。
> - **新增文件的许可**：本目录的矢量 XML、PNG 与脚本按仓库既有的 **MIT** 条款提供，与 `LICENSING.md` 一致；MIT 只覆盖这些新增文件，不能也不构成任何商标授权。
> - **可以放心拒绝**：若维护者不希望引入第三方品牌标识，可直接关闭本 PR，仓库其他部分不受影响；改用中性方案（字母 `L` 单字标、相机镜头图形，或保留现有图标）也不需改动别处。
> - **若采纳**：请把本声明保留在合并提交信息或 `contrib/launcher-icon/README.md` 中。

## English summary

Adds an Android Adaptive Icon (full-bleed `#E20612` background, white Leica script foreground) plus a `<monochrome>` layer so the launcher icon can follow Material You / Monet theming on Android 13+. The new `mipmap-anydpi-v26/fb6.xml` reuses the existing mipmap resource name, so `AndroidManifest.xml` is untouched and API 26+ picks it automatically. See `PR.en.md` for the pull-request description.
