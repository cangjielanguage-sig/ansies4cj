# 变更历史

## 1.3.105 (2026-08-04)

- 目录重构：`dec/` → `api/`（语义化封装），`standards/` + `terminal/` → `extensions/`（按终端一文件归集）
- 响应解析重排：标准族（ECMA-48/DEC/OSC）解析归 `api/Response`，单一终端解析归 `extensions/`；结果类型移入 `core/`（每类型一文件）
- 新增 `api/Query`：与 `Response` 对偶的标准族查询请求（CPR/DA/DSR/SecondaryDA/DECRQSS/OSC 颜色）
- 新增 OSC 颜色查询/解析：`Query.paletteColor/foregroundColor/backgroundColor/cursorColor` ↔ `Response.parseOscColor/parsePaletteColor`，结果类型 `OscColor`/`PaletteColor`
- 新增 `core/csi.cj` 的 `DECRQM`（CSI ? Ps $ p 模式查询）
- 新增 `core/ansi_parameter_composer.cj`：`AnsiParameterComposer` 参数组合器（组合内容由调用方决定）
- TextStyle 颜色编码采用方案 A（高字节标签：0=None/1=索引色/2=基础色/3=Default，真彩色走 fgFlag），修复 TrueColor/Default 往返
- 废弃移除：`ansi_font.cj`（AnsiFont）、`ansi_charset.cj`（AnsiCharset）及对应参数提供者接线
- 修复：`AnsiColorConverter.getNearestColor` Int16 距离平方溢出（改 Int32）；`AnsiStyle.==` 补 `SUBSCRIPT` 分支；`AnsiCleanModel` 参数提供者 ENTIRE/ALL 编码修正
- 测试：97 → 116 用例，新增 `core_parameter_composer_test.cj`、`api_query_test.cj`
- 示例：`examples/demo` 按终端分组重写（标准/xterm/kitty/iTerm2/WinTerm/foot/超链接/查询对偶）
- 文档同步：README、设计文档、API 文档、测试报告更新至当前实现

### 语义归集（后续调整）

- OSC 终端窗口设置（标题/颜色/调色板/剪贴板）统一归 `Window` 类；`Color` 回归纯 SGR 文本颜色
- `decorateHttpAddress` 改为 `Hyperlink.decorate`：`Hyperlink` 类封装 OSC 8 超链接文本装饰
- `setCursorColor` 从 `Color`/`Cursor` 归入 `Window`（光标颜色属终端窗口配置）
- 删除 `DefaultColor`/`Palette`/`Clipboard` 独立类，功能合并至 `Window`/`Color`

## 1.3.105 (2026-08-01)

- 目录重构：`helpers/` 更名 `dec/`，包名 `ansies.dec`
- DEC 功能归位：`standards/dec.cj` 移除，功能并入 `dec/` 各助手类
- DEC 响应解析并入 `dec/response.cj`
- 新增 DECSC/DECRC/DECKPAM/DECKPNM 常量及语义封装
- 新增 `core/dcs.cj` 通用 DCS 构建器与 DECRQSS
- 枚举符号变更：AnsiColor `Color8b`→`IndexedColor`、`Color24b`→`TrueColor`、移除 `Default`
- Codable 接口废弃，文档同步清理
- AnsiStyle.DELETEDLINE 标记 `@Deprecated`
- 示例新增终端交互查询（关闭回显 + 按字节读取 + 响应解析）
- 修复交互读取：`readln()` 改为按字节读取，无需回车
- 交互查询前后通过 `stty` 关闭/恢复终端回显
- 文档同步：设计文档、API 文档、测试报告更新至当前实现
- 版本号更新至 1.3.105

## 1.2.0 (2026-07-30)

- 版本号更新至 1.2.0

## 1.1.0 (2026-07-30)

### 🚀 新特性

- **Codable 接口**：新增 `core/codable.cj`，定义 `Codable<T>` 接口，支持类型与 UInt64 互转
  - AnsiColor / AnsiStyle / AnsiCleanModel / TextStyle / DECCursorStyle / UnderlineStyle / ProgressState 均实现该接口

- **TextStyle 重构**：改用 `bitarray` 库的 `PartitionedBitArray` 实现 64 位位域存储
  - 15 个样式位 + 前景色/背景色编码
  - 每个样式对应 `isXxx()/setXxx()` 方法对
  - `toInteger()` / `fromInteger()` 编码往返

- **StyledText**：`ColorText` 重命名为 `StyledText`，支持多段链式调用
  - `then()` 开启新段落，每段独立设置颜色和样式
  - `.bold()/.italic()/.underline()` 等快捷方法

- **OSC 支持**：新增 `core/osc.cj`，10 个常用 OSC 序列生成函数（窗口标题、超链接、颜色、剪贴板等）

- **终端扩展**：新增 `standards/` 目录
  - DEC：光标显隐、应用键、备用屏、滚动区、光标形状
  - xterm：括号粘贴、焦点事件、同步输出、鼠标追踪、窗口操作
  - KittySGR：下划线风格 `4:0–5`、上划线、下划线颜色
  - iTerm2：Shell 集成 OSC 133、内联图片、剪贴板、徽章
  - Windows Terminal：任务栏进度条、系统通知
  - foot：光标推入/pop、OSC 7 工作目录
  - 超链接：OSC 8 超链接装饰器

- **响应解析**：新增 `terminal/` 目录
  - CPR / DSR / DA / Secondary DA 解析
  - xterm 窗口大小/像素/位置/状态解析
  - iTerm2 CellSize / Color 解析

- **AnsiStyle 扩展**：新增 7 个样式枚举
  - CONCEAL (8)、DOUBLE_UNDERLINE (21)、FRAMED (51)、ENCIRCLED (52)
  - OVERLINE (53)、SUPERSCRIPT (73)、SUBSCRIPT (74)

### 🐛 Bug 修复

- **CSI 编码冲突**：
  - `NP`(Next Page) 与 `MW`(Message Waiting) 同码 0x55 → 删除非标准的 NP
  - `SCO`(Select Character Orientation) 与 `TSS`(Thin Space Specification) 同码 → 删除 SCO
  - `VTS`(Line Tabulation Set) 误占 `ED`(Erase In Page) 的 0x4A → 删除 VTS

- **AnsiStyle.DELETEDLINE**：标记为废弃，`parse()` 映射为 `STRIKETHROUGH`

- **宏 `unstyles`**：`isSet: true` → `isSet: false`（此前实际执行的是设置而非重置）

- **decorateHttpAddress**：`{$BEL}` 字符串插值错误 → 改用 `\u{07}`

- **AnsiColor.createFrom**：缺少 key 缺失保护 → 添加 `palette.contains()` 检查

- **Screen.clearLine(ALL)**：静默返回空串 → 抛出 `IllegalArgumentException`

### 🔄 重构

- **Colorize 移除**：纯委托类，已无存在的必要
- **csi_builder.cj 移除**：与 core/csi.cj 的 94 个 CSI lambda 函数重复
- **commands.cj 移除**：helpers 层已提供足够语义命名
- **宏文件移除**：`src/macros/` 目录清空
- **helpers/decoraters.cj 迁移**：迁至 `standards/hyperlink.cj`
- **Cursor 参数统一**：所有方法参数从 `Int64` → `UInt16`
- **Screen 参数统一**：scroll 系列参数从 `Int64` → `UInt16`

### 📂 文件更名

- `ansicolor.cj` → `ansi_color.cj`
- `ansistyle.cj` → `ansi_style.cj`
- `ansifont.cj` → `ansi_font.cj`
- `ansicharsetcode.cj` → `ansi_charset_code.cj`
- `ansicleanmode.cj` → `ansi_clean_mode.cj`
- `ansilinestyle.cj` → `ansi_line_style.cj`
- `csi_marcos.cj` → `csi_macros.cj`（同时修正拼写）
- `colortext.cj` → `styled_text.cj`
- `textstyle.cj` → `text_style.cj`

### 📝 文档

- 重写 `doc/design.md`：mermaid 架构图 + 完整 API 说明
- 重写 `doc/feature_api.md`：全部公开 API 签名 + 示例
- 重写 `README.md`：特性概览 + 快速开始
- 新增 `doc/test_report.md`：89 个测试用例报告
- 为全部源文件添加 Doxygen 风格的 `@file` + `@brief` 注释

---

## 1.0.0 (2024-11-24)

- 完全定义 C0、C1、CSI 等常量符号和序列生成函数
- 引入助手类概念强化易用性

## 0.1.0 (2024-11-24)

- ANSI 转义序列生成
- 支持 8/16/256/24bit 颜色模式
- 支持粗体、斜体、模糊、隐藏、闪烁、下划线、删除线、反转等样式的设置和重置
- 支持光标移动
- 支持屏幕区域擦除
- ANSI 转义序列的函数式命令
- 支持宏
- 文本输出控制快捷工具类（ColorText）
