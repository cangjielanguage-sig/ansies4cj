# ansies 包设计文档

> 版本：1.2.0
>
> 基于 ANSI 转义序列（ECMA-48 / ISO 6429）为仓颉语言控制台应用程序提供输出文本的色彩、样式、光标控制、屏幕擦除等功能。

---

## 1 设计目标

- **完备性**：覆盖 ANSI 转义序列的核心功能子集（SGR 颜色/样式、CSI 光标/擦除、字体选择、字符集选择）
- **多级易用性**：从底层序列生成到高层工具类，适配不同场景
- **扩展色支持**：3/4-bit（标准 16 色）、8-bit（256 色）、24-bit（真彩色）
- **Codable 接口**：全部核心类型支持与 `UInt64` 的互转
- **终端标准扩展**：DEC、xterm、kitty、Windows Terminal、iTerm2、foot 等终端专用功能

---

## 2 模块架构

```mermaid
graph TD
    subgraph core["core/ — ECMA-48 核心"]
        c0["c0.cj — C0 控制字符"]
        c1["c1.cj — C1 控制字符"]
        csi["csi.cj — CSI 94 函数"]
        osc["osc.cj — OSC 10 函数"]
        ansi_color["ansi_color.cj — AnsiColor"]
        ansi_style["ansi_style.cj — AnsiStyle"]
        ansi_font["ansi_font.cj — AnsiFont"]
        ansi_charset["ansi_charset_code.cj — AnsiCharsetCode"]
        ansi_clean["ansi_clean_mode.cj — AnsiCleanModel"]
        ansi_line["ansi_line_style.cj — AnsiLineStyle"]
        codable["codable.cj — Codable<T> 接口"]
    end

    subgraph helpers["helpers/ — 无状态薄封装"]
        cursor["cursor.cj — Cursor"]
        screen["screen.cj — Screen"]
    end

    subgraph utils["utils/ — 有状态工具类"]
        commands["commands.cj（已移除）"]
        text_style["text_style.cj — TextStyle"]
        styled_text["styled_text.cj — StyledText"]
    end

    subgraph standards["standards/ — 终端扩展"]
        dec["dec.cj — DEC VTxxx"]
        xterm["xterm.cj — xterm"]
        kitty["kitty.cj — KittySGR"]
        iterm2["iterm2.cj — iTerm2"]
        winterm["winterm.cj — WinTerm"]
        foot["foot.cj — Foot"]
        hyperlink["hyperlink.cj — decorateurHttpAddress"]
    end

    subgraph terminal["terminal/ — 响应解析"]
        response["response.cj — 基础解析"]
        ecma48["ecma48.cj — ECMA-48"]
        dec_resp["dec.cj — DEC"]
        xterm_resp["xterm.cj — xterm"]
        iterm2_resp["iterm2.cj — iTerm2"]
    end

    helpers --> core
    utils --> core
    utils --> helpers
    standards --> core
    terminal --> core
    styled_text --> text_style
```

### 层间依赖规则

```
core/        ← 零依赖，纯 ECMA-48 标准实现
helpers/     → 仅依赖 core/
utils/       → 依赖 core/ + helpers/ + bitarray（三方库）
standards/   → 仅依赖 core/
terminal/    → 仅依赖 core/
```

---

## 3 核心层（core/）

### 3.1 控制字符常量

| 文件 | 导出内容 | 说明 |
|------|---------|------|
| `c0.cj` | `NUL`, `BEL`, `ESC`, `LF`, `CR`, `DEL` 等 | C0 控制字符，Rune 常量 |
| `c1.cj` | `CSI`, `OSC`, `DCS`, `ST`, `IND`, `RIS` 等 | C1 控制字符，String 常量 |

### 3.2 CSI 控制函数（csi.cj）

94 个符合 ECMA-48 的 CSI lambda 函数，格式统一：

```cangjie
public let NAME: (args: Array<String>)-> String
```

常用子集：

| 分类 | 函数 | 最终字节 | 功能 |
|------|------|---------|------|
| 光标 | `CUU`, `CUD`, `CUF`, `CUB` | A/B/C/D | 上下左右移动 |
| 光标 | `CUP` | H | 光标绝对定位 |
| 光标 | `CHA` | G | 移到指定列 |
| 擦除 | `ED`, `EL` | J/K | 擦除屏幕/行 |
| 滚动 | `SU`, `SD`, `SL`, `SR` | S/T/@/A | 上下左右滚动 |
| 模式 | `SM`, `RM` | h/l | 设置/重置模式 |
| 渲染 | `SGR` | m | 选择图形渲染 |
| DEC | `DECSTBM` | r | 设置滚动区域 |
| DEC | `DECSCUSR` | SP q | 设置光标形状 |

### 3.3 OSC 控制函数（osc.cj）

10 个常用 OSC 序列：

| 函数 | 命令 | 功能 |
|------|------|------|
| `STITLE` | 0 | 设置窗口标题+图标标签 |
| `SWINTITLE` | 2 | 设置窗口标题 |
| `SHYPER` | 8 | 超链接 |
| `SFGCOLOR` | 10 | 设置默认前景色 |
| `SBGCOLOR` | 11 | 设置默认背景色 |
| `SCLIPBRD` | 52 | 复制到剪贴板 |

### 3.4 枚举类型

#### AnsiColor — 颜色

```cangjie
public enum AnsiColor <: Equatable & Parsable & ToString & Codable<AnsiColor> {
    | Black | Red | Green | Yellow | Blue | Magenta | Cyan | White
    | BrightBlack | BrightRed | BrightGreen | BrightYellow
    | BrightBlue | BrightMagenta | BrightCyan | BrightWhite
    | Color8b(Byte)         // 256 色索引
    | Color24b(UInt32)      // 真彩色 RGB
    | Default               // 终端默认色
}
```

核心方法：

| 方法 | 说明 |
|------|------|
| `foreground(color): String` | 生成前景色 SGR 序列 |
| `background(color): String` | 生成背景色 SGR 序列 |
| `toEscapedCode(background!): Array<Byte>` | 返回 SGR 参数数组 |
| `parse(value): AnsiColor` | 字符串→颜色解析 |
| `createFrom(name, palette): AnsiColor` | 调色板查找 |
| `toInteger(): UInt64` | Codable 编码 |
| `fromInteger(v): AnsiColor` | Codable 解码 |

#### AnsiStyle — 文本样式

```cangjie
public enum AnsiStyle <: ToString & Equatable & Parsable & Codable<AnsiStyle> {
    | ITALIC | BOLD | DELETEDLINE | UNDERLINE | BLINK
    | REVERSE | DIM | STRIKETHROUGH | CONCEAL
    | DOUBLE_UNDERLINE | FRAMED | ENCIRCLED | OVERLINE
    | SUPERSCRIPT | SUBSCRIPT
}
```

SGR 编码表：

| 枚举值 | 设置码 | 重置码 |
|--------|-------|--------|
| BOLD | 1 | 21 |
| DIM | 2 | 22 |
| ITALIC | 3 | 23 |
| UNDERLINE | 4 | 24 |
| BLINK | 5 | 25 |
| REVERSE | 7 | 27 |
| CONCEAL | 8 | 28 |
| STRIKETHROUGH | 9 | 29 |
| DOUBLE_UNDERLINE | 21 | 24 |
| OVERLINE | 53 | 55 |
| SUPERSCRIPT | 73 | 75 |
| SUBSCRIPT | 74 | 75 |

#### AnsiCleanModel — 擦除模式

| 枚举值 | 码 | 含义 |
|--------|----|------|
| TOEND | 0 | 擦除光标到行/屏尾 |
| TOBEGIN | 1 | 擦除光标到行/屏首 |
| ENTIRE | 2 | 整行/整屏 |
| ALL | 3 | 整屏+清除回滚缓冲 |

### 3.5 Codable 接口

```cangjie
public interface Codable<T> {
    func toInteger(): UInt64
    static func fromInteger(v: UInt64): T
}
```

已实现类型：

| 类型 | 编码范围 |
|------|---------|
| `AnsiColor` | 0–16 命名色 / 0x100+ 8bit / 0x2000000+ 24bit |
| `AnsiStyle` | SGR 设置码 1–74 |
| `AnsiCleanModel` | 0–3 |
| `TextStyle` | 64 位复合（样式位 + 颜色分区） |
| `DECCursorStyle` | 0–6 |
| `UnderlineStyle` | 0–5 |
| `ProgressState` | 0–4 |

---

## 4 助手层（helpers/）

无状态的静态方法封装。所有方法仅生成转义序列字符串，不写入 stdout，不含内部状态。

### Cursor

```cangjie
public class Cursor {
    // 光标移动
    static up(offset: UInt16): String       // CUU
    static down(offset: UInt16): String     // CUD
    static forward(offset: UInt16): String  // CUF
    static back(offset: UInt16): String     // CUB
    static to(row: UInt16, col: UInt16): String  // CUP
    static goto(row: UInt16, col: UInt16): String // HVP
    static toCol(col: UInt16): String       // CHA

    // 行首移动
    static next(count: UInt16): String      // CNL
    static previous(count: UInt16): String  // CPL

    // 制表
    static toPrevTab(count: UInt16): String // CBT
    static toNextTab(count: UInt16): String // CHT

    // DEC 私有
    static show(): String  // SM("?25")
    static hide(): String  // RM("?25")
}
```

### Screen

```cangjie
public class Screen {
    static clear(model: AnsiCleanMode): String  // ED
    static clearLine(model: AnsiCleanMode): String  // EL（ALL 校验）
    static scrollUp(count: UInt16): String   // SU
    static scrollDown(count: UInt16): String  // SD
    static scrollLeft(count: UInt16): String  // SL
    static scrollRight(count: UInt16): String // SR
}
```

---

## 5 工具层（utils/）

### TextStyle — 样式聚合

基于 `bitarray` 库的 `PartitionedBitArray` 实现，64 位分区编码布局：

```
位域         内容
[0–14]      15 个样式位
[15–16]     前景色类型 (0=None 1=16色 2=8bit 3=24bit)
[17–40]     前景色值
[41–42]     背景色类型
[43–63]     背景色值
```

```cangjie
public class TextStyle <: Equatable & Codable<TextStyle> {
    init(fg!, bg!, styles!)          // 构造
    isBold()/setBold(v) …           // 15 对样式方法
    foreground()/setForeground(c)    // 颜色方法
    background()/setBackground(c)
    addStyle()/removeStyle()/getStyles()
    toInteger()/fromInteger(v)       // Codable
    toEscapedString(): String        // ANSI 序列输出
}
```

### StyledText — 多段样式化文本

```cangjie
public class StyledText <: ToString {
    init(v: String)           // 初始文本段
    init()                    // 空构造
    text(v: String)            // 追加文本
    then(v: String)           // 新段落
    color(f, b)               // 前景+背景色
    foreground(c)/background(c)
    bold()/italic()/underline()/…  // 样式快捷方法
    toString(): String         // ANSI 序列输出
    printAt(row, col)          // 写到 stdout
}
```

示例：

```cangjie
StyledText("红色粗体")
    .foreground("red").bold()
    .then("蓝色斜体")
    .foreground("blue").italic()
    .printAt(1, 1)
```

---

## 6 终端扩展层（standards/）

按终端来源分类的扩展功能。每个文件对应一个终端/标准族。

| 文件 | 类/入口 | 功能 |
|------|---------|------|
| `dec.cj` | `DEC` | 光标显隐、应用键、备用屏、滚动区、光标形状 |
| `xterm.cj` | `XTerm` | 括号粘贴、焦点事件、同步输出、鼠标追踪、窗口操作 |
| `kitty.cj` | `KittySGR` | 下划线风格 `4:0–5`、上划线、下划线颜色 |
| `iterm2.cj` | `Iterm2` | Shell 集成 OSC 133、内联图片、剪贴板、徽章 |
| `winterm.cj` | `WinTerm` | 任务栏进度条 OSC 9;4、通知 OSC 9;9 |
| `foot.cj` | `Foot` | 光标推入/pop、OSC 7 工作目录、通知 |
| `hyperlink.cj` | `decorateHttpAddress()` | OSC 8 超链接 |

---

## 7 终端响应解析层（terminal/）

纯函数解析器，不读写 stdin，不产生副作用。

```cangjie
// 基础工具（response.cj）
stripCSI(raw): ?String
stripOSC(raw): ?String
parseCSIParams(raw, sep, terms): ?Array<String>
parseOSCParams(raw, sep): ?Array<String>

// ECMA-48（ecma48.cj）
parseCpr(raw): ?CprResult
parseDA(raw): ?Array<UInt16>
parseDSR(raw): ?UInt8

// DEC（dec.cj）
parseSecondaryDA(raw): ?SecondaryDAInfo
parseDECMode(raw): ?Array<UInt16>

// xterm（xterm.cj）
parseWindowSize(raw): ?WindowSize
parseWindowPixels(raw): ?WindowPixels
parseWindowPosition(raw): ?WindowPosition
parseWindowState(raw): ?UInt8

// iTerm2（iterm2.cj）
parseCellSize(raw): ?CellSize
parseColor(raw): ?ColorReport
```

---

## 8 已知问题

| 问题 | 说明 | 状态 |
|------|------|------|
| `AnsiLineStyle` 未被任何模块引用 | 死代码，保留以保持 ECMA-48 完整性 |  |
| `compile-option = "-Woff unused"` 过于粗暴 | 覆盖所有未使用警告 |  |
| 宏文件已移除 | `src/macros/` 目录为空 | ✅ 已清理 |
| `Colorize` 已移除 | 纯委托类，已被 AnsiColor 直接替代 | ✅ 已清理 |
| `csi_builder.cj` 已移除 | 与 csi.cj 中的 lambda 函数重复 | ✅ 已清理 |
| `commands.cj` 已移除 | helpers 层直接使用即可 | ✅ 已清理 |
| `ColorText` 已更名为 `StyledText` | 支持多段样式 | ✅ 已重构 |
