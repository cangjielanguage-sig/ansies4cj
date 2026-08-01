# ansies 测试报告

> 版本：1.3.105 | 日期：2026-08-01

## 1 测试文件清单

| 测试文件 | 覆盖模块 | 测试函数数 |
|---------|---------|-----------|
| `core_color_test.cj` | AnsiColor | 11 |
| `core_style_clean_test.cj` | AnsiStyle, AnsiCleanModel | 9 |
| `core_csi_test.cj` | CSI 函数常用子集 | 6 |
| `helpers_cursor_test.cj` | Cursor | 8 |
| `helpers_screen_test.cj` | Screen | 3 |
| `standards_dec_test.cj` | DEC（Cursor/Screen 助手 + DECRQSS） | 11 |
| `standards_xterm_test.cj` | XTerm | 5 |
| `standards_kitty_test.cj` | KittySGR, WinTerm, hyperlink | 8 |
| `utils_text_style_test.cj` | TextStyle | 12 |
| `utils_styled_text_test.cj` | StyledText | 13 |
| `terminal_parsers_test.cj` | 响应解析器 | 11 |
| **合计** | **11 文件** | **97** |

## 2 测试内容摘要

**AnsiColor**: 大小写名称解析、`IndexedColor`/`TrueColor` 十六进制解析、16色/256色/真彩色 SGR 序列、相等性、`getRGB`、颜色升降级（`toTrueColor`/`toIndexedColor`/`toBaseColor`）、调色板查找（`createFrom`）。

**AnsiStyle**: 15个样式的解析与编码、非标准重置码（如 DOUBLE_UNDERLINE→24）、DELETEDLINE 映射为 STRIKETHROUGH、`Style.set/reset` 助手。

**AnsiCleanModel**: 4种擦除模式的解析、编码。

**CSI 函数**: 光标(CUU/CUD/CUF/CUB/CNL/CPL/CHA/CUP/HVP/CBT/CHT)、擦除(ED/EL)、滚动(SU/SD/SL/SR)、SGR、模式(SM/RM)、DEC(DECSTBM/DECSCUSR)。

**Cursor**: 光标移动/定位/制表方法序列输出、DEC 光标显隐与应用键、DEC 光标形状（DECSCUSR）、`savePosition`/`restorePosition`、键盘模式（DECKPAM/DECKPNM）、别名方法一致性（position==to, nextLines==next等）。

**Screen**: clear/clearLine/scroll、DEC 屏幕模式（反转/原点/列数/备用屏）、滚动区域（DECSTBM）。

**DEC**: 光标显隐、应用键、备用屏、滚动区、6种光标形状、DECRQSS 请求与响应解析（有效/无效）。

**XTerm**: 括号粘贴、焦点事件、同步输出、鼠标追踪、窗口操作。

**KittySGR + WinTerm**: 5种下划线风格、上划线、颜色控制；任务栏进度条、通知；OSC8超链接。

**TextStyle**: 构造/颜色读写（mut prop）/样式属性/增删清除/重置/相等性/toEscapedString/64位编码往返（toInteger/fromInteger）。

**StyledText**: 单段/多段链式调用、颜色和样式所有重载、toString、clear。

**终端解析器**: CPR/DSR/DA/SecondaryDA/WindowSize/WindowPixels/WindowPosition/WindowState/CellSize/Color 共11个。

## 3 编译与运行

```shell
cjpm build     # 编译通过
cjpm test      # 97 通过 / 0 失败 / 0 错误
```

## 4 覆盖率（cjcov 实测）

> 测量方法：`cjpm test --coverage` 生成插桩数据，`cjcov` 汇总行覆盖率。
> 说明：行覆盖率 = 命中行数 / 总行数；`ansi_font.cj`/`ansi_line_style.cj` 为 ECMA-48 完整性保留但未被引用，故为 0%。

| 文件 | 总行数 | 命中行 | 行覆盖率 |
|------|-------|-------|---------|
| `core/ansi_clean_mode.cj` | 26 | 26 | 100.0% |
| `core/ansi_color.cj` | 213 | 103 | 48.4% |
| `core/ansi_style.cj` | 59 | 52 | 88.1% |
| `core/c1.cj` | 41 | 41 | 100.0% |
| `core/csi.cj` | 94 | 94 | 100.0% |
| `core/dcs.cj` | 3 | 3 | 100.0% |
| `core/osc.cj` | 10 | 10 | 100.0% |
| `core/ansi_charset_code.cj` | 12 | 0 | 0.0% |
| `core/ansi_font.cj` | 7 | 0 | 0.0% |
| `core/ansi_line_style.cj` | 18 | 0 | 0.0% |
| `dec/color.cj` | 13 | 10 | 76.9% |
| `dec/cursor.cj` | 55 | 42 | 76.4% |
| `dec/response.cj` | 44 | 28 | 63.6% |
| `dec/screen.cj` | 24 | 18 | 75.0% |
| `dec/style.cj` | 5 | 4 | 80.0% |
| `standards/hyperlink.cj` | 3 | 3 | 100.0% |
| `standards/kitty.cj` | 30 | 15 | 50.0% |
| `standards/winterm.cj` | 28 | 8 | 28.6% |
| `standards/xterm.cj` | 32 | 17 | 53.1% |
| `standards/foot.cj` | 9 | 0 | 0.0% |
| `standards/iterm2.cj` | 24 | 0 | 0.0% |
| `terminal/ecma48.cj` | 31 | 26 | 83.9% |
| `terminal/iterm2.cj` | 36 | 34 | 94.4% |
| `terminal/response.cj` | 30 | 26 | 86.7% |
| `terminal/xterm.cj` | 40 | 35 | 87.5% |
| `utils/styled_text.cj` | 93 | 61 | 65.6% |
| `utils/text_style.cj` | 129 | 126 | 97.7% |
| **合计（src/ 内，不含第三方 bitarray）** | **1488** | **782** | **52.6%** |

### 覆盖率低项说明

| 文件 | 覆盖率 | 原因 |
|------|--------|------|
| `core/ansi_color.cj` | 48.4% | `toIndexedColor`/`toBaseColor` 的 PALETTE 分支未全覆盖 |
| `standards/foot.cj`、`iterm2.cj` | 0% | 未编写对应测试用例 |
| `standards/winterm.cj` | 28.6% | 仅测了进度条/通知主路径 |
| `ansi_charset_code.cj`/`ansi_font.cj`/`ansi_line_style.cj` | 0% | ECMA-48 完整性保留，未被引用 |
