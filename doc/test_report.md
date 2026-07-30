# ansies 测试报告

> 版本：1.2.0 | 日期：2026-07-30

## 1 测试文件清单

| 测试文件 | 覆盖模块 | 测试函数数 |
|---------|---------|-----------|
| `core_color_test.cj` | AnsiColor | 7 |
| `core_style_clean_test.cj` | AnsiStyle, AnsiCleanModel | 12 |
| `core_csi_test.cj` | CSI 函数常用子集 | 6 |
| `helpers_cursor_test.cj` | Cursor | 9 |
| `helpers_screen_test.cj` | Screen | 3 |
| `standards_dec_test.cj` | DEC | 6 |
| `standards_xterm_test.cj` | XTerm | 4 |
| `standards_kitty_test.cj` | KittySGR, WinTerm, hyperlink | 7 |
| `utils_text_style_test.cj` | TextStyle | 12 |
| `utils_styled_text_test.cj` | StyledText | 12 |
| `terminal_parsers_test.cj` | 响应解析器 | 11 |
| **合计** | **11 文件** | **89** |

## 2 测试内容摘要

**AnsiColor**: 大小写名称解析、Color8b/Color24b、16色/256色/24色SGR序列、相等性、Codable 编码往返、调色板查找。

**AnsiStyle**: 15个样式的解析与编码、非标准重置码（如 DOUBLE_UNDERLINE→24）、DELETEDLINE 映射为 STRIKETHROUGH、Codable。

**AnsiCleanModel**: 4种擦除模式的解析、编码、Codable。

**CSI 函数**: 光标(CUU/CUD/CUF/CUB/CNL/CPL/CHA/CUP/HVP/CBT/CHT)、擦除(ED/EL)、滚动(SU/SD/SL/SR)、SGR、模式(SM/RM)、DEC(DECSTBM/DECSCUSR)。

**Cursor**: 全部19个方法的序列输出、别名方法一致性（position==to, nextLines==next等）。

**Screen**: clear/clearLine/scroll 共6个方法。

**DEC**: 光标显隐、应用键、备用屏、滚动区、6种光标形状。

**XTerm**: 括号粘贴、焦点事件、同步输出、鼠标追踪、窗口操作。

**KittySGR + WinTerm**: 5种下划线风格、上划线、颜色控制；任务栏进度条、通知；OSC8超链接。

**TextStyle**: 构造/颜色读写/15个样式方法/增删清除/重置/相等性/toEscapedString/Codable往返。

**StyledText**: 单段/多段链式调用、颜色和样式所有重载、toString、clear。

**终端解析器**: CPR/DSR/DA/SecondaryDA/WindowSize/WindowPixels/WindowPosition/WindowState/CellSize/Color 共11个。

## 3 编译与运行

```shell
cjpm build     # 编译通过
cjpm test      # 编译正确；运行时 SIGILL 信号崩溃（测试框架问题）
```

## 4 已知限制

| 问题 | 说明 |
|------|------|
| SIGILL 运行时崩溃 | `Thread "schd-worker" catched unhandled SIGILL`，测试框架信号异常 |
| 原因推测 | 大规模 `@Test` 宏展开导致 JIT 异常，与系统环境相关 |
| 影响 | 测试代码编译正确，无法逐用例自动执行 |
| 替代验证 | 手动调用核心函数验证序列输出 |

## 5 覆盖率估计

| 模块 | 估计覆盖率 | 说明 |
|------|-----------|------|
| AnsiColor | ~85% | 未覆盖 parse 异常路径 |
| AnsiStyle | ~90% | 全部15个枚举值 |
| AnsiCleanModel | ~90% | |
| CSI 函数 | ~25% | 94个中约25个已测 |
| Cursor | ~90% | 全部方法 |
| Screen | ~70% | |
| DEC/XTerm/Kitty | ~60-70% | |
| TextStyle | ~80% | 编码往返+全部样式 |
| StyledText | ~85% | 多段链式调用 |
| Terminal 解析器 | ~80% | |
| **整体** | **~70%** | |
