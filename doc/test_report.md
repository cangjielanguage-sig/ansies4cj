# ansies 测试报告

> 版本：1.3.105 | 日期：2026-08-04

## 1 测试文件清单

| 测试文件 | 覆盖模块 | 测试函数数 |
|---------|---------|-----------|
| `api_query_test.cj` | Query（查询请求）、Response（响应解析）、Query↔Response 对偶 | 13 |
| `core_color_test.cj` | AnsiColor、AnsiColorConverter | 11 |
| `core_csi_test.cj` | CSI 函数常用子集 | 6 |
| `core_parameter_composer_test.cj` | AnsiParameterComposer | 6 |
| `core_style_clean_test.cj` | AnsiStyle、AnsiCleanModel、Style | 9 |
| `helpers_cursor_test.cj` | Cursor | 8 |
| `helpers_screen_test.cj` | Screen | 3 |
| `standards_dec_test.cj` | DEC（Cursor/Screen 助手 + DECRQSS） | 11 |
| `standards_xterm_test.cj` | XTerm | 5 |
| `standards_kitty_test.cj` | Hyperlink, Kitty, WinTerm | 8 |
| `terminal_parsers_test.cj` | 响应解析器（Response + extensions） | 11 |
| `utils_styled_text_test.cj` | StyledText | 13 |
| `utils_text_style_test.cj` | TextStyle | 12 |
| **合计** | **13 文件** | **116** |

## 2 测试内容摘要

**Query**: 光标位置/设备属性/设备状态/次生设备属性/DEC 模式/DECRQSS 请求序列生成；OSC 颜色查询（调色板/前景/背景/光标色）；Query↔Response 对偶（请求→模拟回复→解析闭环）。

**Response**: CPR/DA/DSR/SecondaryDA/DECRQSS 解析（有效/无效）；OSC 颜色解析（`rgb:` 16 位标准格式）；终端特有变体（短格式、`#rrggbb`）返回 None（由 extensions 处理）。

**AnsiColor**: 大小写名称解析、`IndexedColor`/`TrueColor` 十六进制解析、16色/256色/真彩色 SGR 序列、相等性、`getRGB` 等价（match 提取）、颜色升降级（经 `AnsiColorConverter` 的 `toTrueColor`/`toIndexedColor`/`toBaseColor`）、调色板查找（`fromName`）。

**AnsiParameterComposer**: 参数合并（add/parameters）、语义便捷方法、样式重置、空/清空、嵌套组合。

**AnsiStyle**: 15个样式的解析与编码（经 `AnsiStyleSpec.parameters()`）、非标准重置码（如 DOUBLEUNDERLINE→24）、DELETEDLINE 映射为 STRIKETHROUGH、`Style.set/reset` 助手、相等性（DELETEDLINE ≠ STRIKETHROUGH）。

**AnsiCleanModel**: 4种擦除模式的解析、编码（`parameters()`）。

**CSI 函数**: 光标(CUU/CUD/CUF/CUB/CNL/CPL/CHA/CUP/HVP/CBT/CHT)、擦除(ED/EL)、滚动(SU/SD/SL/SR)、SGR、模式(SM/RM)、DEC(DECSTBM/DECSCUSR)。

**Cursor**: 光标移动/定位/制表方法序列输出、DEC 光标显隐与应用键、DEC 光标形状（DECSCUSR）、`savePosition`/`restorePosition`、键盘模式（DECKPAM/DECKPNM）、别名方法一致性（position==to, nextLines==next等）。

**Screen**: clear/clearLine/scroll、DEC 屏幕模式（反转/原点/列数/备用屏）、滚动区域（DECSTBM）。

**DEC**: 光标显隐、应用键、备用屏、滚动区、6种光标形状、DECRQSS 请求与响应解析（有效/无效）。

**XTerm**: 括号粘贴、焦点事件、同步输出、鼠标追踪、窗口操作。

**Kitty + WinTerm**: 5种下划线风格、上划线、颜色控制；任务栏进度条、通知；OSC8超链接。

**TextStyle**: 构造/颜色读写（mut prop）/样式属性/增删清除/重置/相等性/toEscapedString/64位编码往返（toInteger/fromInteger）。

**StyledText**: 单段/多段链式调用、颜色和样式所有重载、toString、clear。

**终端解析器**: CPR/DSR/DA/SecondaryDA/WindowSize/WindowPixels/WindowPosition/WindowState/CellSize/Color 共11个。

## 3 编译与运行

```shell
cjpm build     # 编译通过
cjpm test      # 116 通过 / 0 失败 / 0 错误
```

## 4 覆盖率（cjcov 实测）

> 测量方法：`cjpm test --coverage` 生成插桩数据，`cjcov` 汇总行覆盖率。
> 详细逐文件覆盖率见 `doc/cjcov/`（HTML 报告）。

| 包 | 文件数 | 说明 |
|----|-------|------|
| core | 24 | 含枚举/规范/转换器/组合器/结果类型/响应基础工具 |
| api | 9 | 语义化封装（Cursor/Screen/Color/Style/TextStyle/Query/Response/Hyperlink/Window） |
| utils | 1 | StyledText |
| extensions | 5 | XTerm/Kitty/Iterm2/WinTerm/Foot + 单一终端解析 |
| **合计（src/ 内）** | **38** | 行覆盖率详见 `doc/cjcov/` 逐文件 HTML |

### 覆盖率低项说明

| 类别 | 覆盖率 | 原因 |
|------|--------|------|
| `extensions/foot.cj`、`extensions/iterm2.cj` 的序列生成 | 低 | 未编写对应测试用例（foot 需 Wayland 终端、iTerm2 图片/剪贴板需真实环境） |
| `core/ansi_color_converter.cj` 部分分支 | 低 | `toIndexedColor`/`toBaseColor` 的 PALETTE 全量扫描分支未全覆盖 |
| `AnsiLineStyle` | 0% | ECMA-48 完整性保留，未被引用 |
