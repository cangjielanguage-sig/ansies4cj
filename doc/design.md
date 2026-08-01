# ansies 包设计文档

> 版本：1.3.105
>
> 基于 ANSI 转义序列（ECMA-48 / ISO 6429）为仓颉语言控制台应用程序提供输出文本的色彩、样式、光标控制、屏幕擦除等功能。

---

## 1 设计目标

- **完备性**：覆盖 ANSI 转义序列的核心功能子集（SGR 颜色/样式、CSI 光标/擦除、字体选择、字符集选择）
- **多级易用性**：从底层序列生成到高层工具类，适配不同场景
- **扩展色支持**：3/4-bit（标准 16 色）、8-bit（256 色）、24-bit（真彩色）
- **终端标准扩展**：DEC、xterm、kitty、Windows Terminal、iTerm2、foot 等终端专用功能

---

## 2 模块架构

```mermaid
graph TD
    subgraph core["core: ECMA-48 与 DEC 术语符号"]
        c0["c0.cj: C0 控制字符"]
        c1["c1.cj: C1 控制字符"]
        csi["csi.cj: CSI 94 函数"]
        osc["osc.cj: OSC 10 函数"]
        dcs["dcs.cj: DCS 通用函数"]
        ansi_color["ansi_color.cj: AnsiColor"]
        ansi_style["ansi_style.cj: AnsiStyle"]
        ansi_font["ansi_font.cj: AnsiFont"]
        ansi_charset["ansi_charset_code.cj: AnsiCharsetCode"]
        ansi_clean["ansi_clean_mode.cj: AnsiCleanModel"]
        ansi_line["ansi_line_style.cj: AnsiLineStyle"]
    end

    subgraph dec["dec: 易用性封装（含 DEC 功能）"]
        cursor["cursor.cj: Cursor（含 DEC 光标功能）"]
        screen["screen.cj: Screen（含 DEC 屏幕功能）"]
        color["color.cj: Color"]
        astyle["style.cj: Style"]
        dec_resp["response.cj: DEC 响应解析"]
    end

    subgraph utils["utils: 使用者工具"]
        text_style["text_style.cj: TextStyle"]
        styled_text["styled_text.cj: StyledText"]
    end

    subgraph standards["standards: 其他终端支持"]
        xterm["xterm.cj: xterm"]
        kitty["kitty.cj: KittySGR"]
        iterm2["iterm2.cj: iTerm2"]
        winterm["winterm.cj: WinTerm"]
        foot["foot.cj: Foot"]
        hyperlink["hyperlink.cj: decorateHttpAddress"]
    end

    subgraph terminal["terminal: 其他终端响应解析"]
        response["response.cj: 基础解析工具"]
        ecma48["ecma48.cj: ECMA-48"]
        xterm_resp["xterm.cj: xterm"]
        iterm2_resp["iterm2.cj: iTerm2"]
    end

    dec --> core
    utils --> core
    utils --> dec
    standards --> core
    terminal --> core
    dec --> terminal
    styled_text --> text_style
```

### 层间依赖规则

```
core/        ← 零依赖，ECMA-48 + DEC 术语符号
dec/         → 仅依赖 core/（DEC 响应解析引用 terminal/ 基础工具）
utils/       → 依赖 core/ + dec/
standards/   → 仅依赖 core/
terminal/    → 仅依赖 core/（基础解析工具）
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
| `SICON` | 1 | 设置图标标签 |
| `SWINTITLE` | 2 | 设置窗口标题 |
| `SXPROP` | 3 | 设置 X Server 属性 |
| `SPALETTE` | 4 | 设置/重置调色板颜色 |
| `SHYPER` | 8 | 超链接 |
| `SFGCOLOR` | 10 | 设置默认前景色 |
| `SBGCOLOR` | 11 | 设置默认背景色 |
| `SCURCOL` | 12 | 设置光标颜色 |
| `SCLIPBRD` | 52 | 复制到剪贴板 |

### 3.4 DCS 控制函数（dcs.cj）

通用 DCS 序列构建：

| 函数 | 说明 |
|------|------|
| `DCS_SEQ(prefix, payload)` | 通用 DCS 构建器：`ESC P + 前缀 + 载荷 + ST` |
| `DCS_PREFIX(prefix)` | 无载荷版本：`ESC P + 前缀 + ST` |
| `DECRQSS(command)` | 请求终端当前设置：`DCS $ q + 功能 + ST` |

### 3.5 枚举类型

#### AnsiColor — 颜色

```cangjie
public enum AnsiColor <: Equatable & Parsable & ToString {
    | Black | Red | Green | Yellow | Blue | Magenta | Cyan | White
    | BrightBlack | BrightRed | BrightGreen | BrightYellow
    | BrightBlue | BrightMagenta | BrightCyan | BrightWhite
    | IndexedColor(UInt8)         // 8位索引色（256色）
    | TrueColor(UInt8, UInt8, UInt8)  // 24位真彩色 RGB
}
```

核心方法：

| 方法 | 说明 |
|------|------|
| `foreground(color): String` | 生成前景色 SGR 序列 |
| `background(color): String` | 生成背景色 SGR 序列 |
| `toEscapedCode(background!): Array<Byte>` | 返回 SGR 参数数组 |
| `parse(value): AnsiColor` | 字符串→颜色解析 |
| `getRGB(): (UInt8, UInt8, UInt8)` | 取 RGB 分量（命名色/索引色映射到调色板） |

**颜色升降级**（颜色模式之间的转换）：

| 方法 | 说明 | 示例 |
|------|------|------|
| `toTrueColor(): AnsiColor` | 升级为 24 位真彩色 | `Red.toTrueColor()` → `TrueColor(128,0,0)` |
| `toIndexedColor(): AnsiColor` | 降级为 8 位索引色（W3C 亮度加权最近色） | `TrueColor(255,0,0).toIndexedColor()` → `IndexedColor(9)` |
| `toBaseColor(): AnsiColor` | 降级为 16 基础色 | `TrueColor(255,0,0).toBaseColor()` → `BrightRed` |

**自定义调色板**（基于调色板生成真彩色）：

| 方法 | 说明 |
|------|------|
| `createFrom(name, palette: HashMap<String, (R:Byte,G:Byte,B:Byte)>)` | 从 RGB 元组调色板查找，生成 `TrueColor` |
| `createFrom(name, palette: HashMap<String, UInt32>)` | 从 `0xRRGGBB` 调色板查找，生成 `TrueColor`（key 不存在时抛 `IllegalArgumentException`） |

#### AnsiStyle — 文本样式

```cangjie
public enum AnsiStyle <: ToString & Equatable & Parsable {
    | ITALIC | BOLD | DELETEDLINE(弃用) | UNDERLINE | BLINK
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
| FRAMED | 51 | 54 |
| ENCIRCLED | 52 | 54 |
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

---

## 4 易用性封装层（dec/）

无状态的静态方法封装。所有方法仅生成转义序列字符串，不写入 stdout，不含内部状态。
DEC 的术语符号定义在 core/，语义化封装与光标/屏幕助手合并在本层。

### Cursor

```cangjie
public class Cursor {
    static reset(): String               // CUP("") → 归位

    // 光标移动
    static up(offset: UInt16): String       // CUU
    static down(offset: UInt16): String     // CUD
    static forward(offset: UInt16): String  // CUF
    static back(offset: UInt16): String     // CUB
    static to(row: UInt16, col: UInt16): String  // CUP
    static position(row: UInt16, col: UInt16): String  // CUP
    static goto(row: UInt16, col: UInt16): String // HVP
    static horizontalVerticalPosition(row: UInt16, col: UInt16): String // HVP
    static toCol(col: UInt16): String       // CHA
    static horizontalAbsolute(col: UInt16): String  // CHA

    // 行首移动
    static next(count: UInt16): String      // CNL
    static nextLines(count: UInt16): String // CNL
    static previous(count: UInt16): String  // CPL
    static previousLines(count: UInt16): String // CPL

    // 制表
    static toPrevTab(count: UInt16): String // CBT
    static toNextTab(count: UInt16): String // CHT

    // DEC 光标显隐 (DECTCEM)
    static show(): String  // SM("?25")
    static hide(): String  // RM("?25")
    static showCursor(): String  // DECTCEM
    static hideCursor(): String  // DECTCEM

    // DEC 光标键 (DECCKM)
    static appCursorKeys(): String  // DECCKM
    static normalCursorKeys(): String  // DECCKM

    // DEC 键盘模式
    static keypadApplication(): String  // DECKPAM
    static keypadNumeric(): String  // DECKPNM

    // DEC 光标位置保存/恢复
    static savePosition(): String  // DECSC
    static restorePosition(): String  // DECRC

    // DEC 光标形状 (DECSCUSR)
    static setCursorStyle(style: DECCursorStyle): String  // DECSCUSR
    static resetCursorStyle(): String  // DECSCUSR
}
```

### Screen

```cangjie
public class Screen {
    static clear(model: AnsiCleanModel): String  // ED
    static clear(): String                       // ED 整屏
    static clearLine(model: AnsiCleanModel): String  // EL（ALL 校验）
    static clearLine(): String                   // EL 整行

    // 滚动
    static scrollUp(count: UInt16): String   // SU
    static scrollDown(count: UInt16): String  // SD
    static scrollLeft(count: UInt16): String  // SL
    static scrollRight(count: UInt16): String // SR

    // DEC 屏幕模式
    static reverseScreen(): String  // DECSCNM 反转
    static normalScreen(): String   // DECSCNM 正常
    static originMode(): String     // DECOM 原点模式
    static resetOriginMode(): String  // DECOM 重置
    static setColumns132(): String  // DECCOLM 132 列
    static setColumns80(): String   // DECCOLM 80 列
    static alternateScreen(): String  // DEC 1049 备用屏
    static mainScreen(): String       // DEC 1049 主屏

    // DEC 滚动区域 (DECSTBM)
    static setScrollRegion(top: UInt16, bottom: UInt16): String
    static resetScrollRegion(): String
}
```

### Color

```cangjie
public class Color {
    static foreground(color: AnsiColor): String  // 前景色 SGR
    static background(color: AnsiColor): String  // 背景色 SGR
    static setColor(f: AnsiColor, b: AnsiColor): String  // 前背景同时设置
    static setDefaultForeground(): String  // 默认前景色 (SGR 39)
    static setDefaultBackground(): String  // 默认背景色 (SGR 49)
    static setDefault(): String            // 恢复默认颜色
}
```

### Style

```cangjie
public class Style {
    static set(style: AnsiStyle): String    // 设置样式 (SGR 设置码)
    static reset(style: AnsiStyle): String  // 重置样式 (SGR 重置码)
}
```

### DEC 响应解析（dec/response.cj）

```cangjie
// Secondary DA（次生设备属性）
parseSecondaryDA(raw): ?SecondaryDAInfo   // CSI > Pp ; Pv ; Pc c
// DEC 私用模式查询
parseDECMode(raw): ?Array<UInt16>         // CSI ? Ps ; ... $ y
// DECRQSS 设置查询
parseDECRQSS(raw): ?DECRQSSResult         // DCS 1 $ r 设置值 ST
```

---

## 5 工具层（utils/）

### TextStyle — 样式聚合

基于 `bitarray` 库的 `PartitionedBitArray` 实现，64 位分区编码布局：

```
位域              内容
[0–13]           14 个样式位
[14]             fgFlag（是否含前景色）
[15]             bgFlag（是否含背景色）
[16–39]          前景色值（24bit RGB）
[40–63]          背景色值（24bit RGB）
```

```cangjie
public class TextStyle <: Equatable {
    init(fg!, bg!, styles!)          // 构造

    // 14 个样式 mut prop
    mut prop italic: Bool
    mut prop bold: Bool
    mut prop underLine: Bool
    mut prop strikeThrough: Bool
    mut prop overLine: Bool
    mut prop superScript: Bool
    mut prop subScript: Bool
    // …（另有 deletedline(弃用)/blink/reverse/dim/conceal/DoubleUnderLine/framed/encircled）

    // 颜色 mut prop
    mut prop foreground: Option<AnsiColor>
    mut prop background: Option<AnsiColor>

    addStyle()/removeStyle()/getStyles()/clearStyles()/reset()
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
| `xterm.cj` | `XTerm` | 括号粘贴、焦点事件、同步输出、鼠标追踪、窗口操作 |
| `kitty.cj` | `KittySGR` | 下划线风格 `4:0–5`、上划线、下划线颜色 |
| `iterm2.cj` | `Iterm2` | Shell 集成 OSC 133、内联图片、剪贴板、徽章 |
| `winterm.cj` | `WinTerm` | 任务栏进度条 OSC 9;4、通知 OSC 9;9 |
| `foot.cj` | `Foot` | 光标推入/pop、OSC 7 工作目录、通知 |
| `hyperlink.cj` | `decorateHttpAddress()` | OSC 8 超链接 |

> DEC 功能不在此目录——其术语符号在 core/，语义封装与响应解析在 dec/。

---

## 7 终端响应解析层（terminal/）

纯函数解析器，不读写 stdin，不产生副作用。DEC 响应解析已移入 dec/response.cj。

```cangjie
// 基础工具（terminal/response.cj）
stripCSI(raw): ?String
stripOSC(raw): ?String
parseCSIParams(raw, sep, terms): ?Array<String>
parseOSCParams(raw, sep): ?Array<String>

// ECMA-48（terminal/ecma48.cj）
parseCpr(raw): ?CprResult
parseDA(raw): ?Array<UInt16>
parseDSR(raw): ?UInt8

// DEC（dec/response.cj）
parseSecondaryDA(raw): ?SecondaryDAInfo
parseDECMode(raw): ?Array<UInt16>

// xterm（terminal/xterm.cj）
parseWindowSize(raw): ?WindowSize
parseWindowPixels(raw): ?WindowPixels
parseWindowPosition(raw): ?WindowPosition
parseWindowState(raw): ?UInt8

// iTerm2（terminal/iterm2.cj）
parseCellSize(raw): ?CellSize
parseColor(raw): ?ColorReport
```

---

## 8 重要变更内容

| 版本 | 变更 | 说明 |
|------|------|------|
| 1.2.0 | 目录重构 | `helpers/` 更名 `dec/`，包名 `ansies.dec`，类名不变 |
| 1.2.0 | DEC 功能归位 | DEC 术语符号在 `core/`，语义封装与响应解析并入 `dec/` |
| 1.2.0 | 枚举符号变更 | AnsiColor：`Color8b(Byte)`→`IndexedColor(UInt8)`、`Color24b(UInt32)`→`TrueColor(UInt8,UInt8,UInt8)`、移除 `Default`；DECCursorStyle/UnderlineStyle/ProgressState 的 `toCode()`→`toEscapedCode()` |
| 1.2.0 | `standards/dec.cj` 移除 | 光标功能→`Cursor`，屏幕功能→`Screen`，响应解析→`dec/response.cj` |
| 1.2.0 | DCS 支持 | 新增 `core/dcs.cj` 通用 DCS 构建器与 DECRQSS |
| 1.2.0 | DEC 补齐 | 新增 DECSC/DECRC/DECKPAM/DECKPNM 常量及 `savePosition()`/`restorePosition()`/键盘模式封装 |
| 1.2.0 | Codable 接口废弃 | 移除 `core/codable.cj` 及全部类型实现，文档同步清理 |
| 1.2.0 | `Colorize` 移除 | 纯委托类，由 AnsiColor 直接替代 |
| 1.2.0 | `csi_builder.cj` 移除 | 与 csi.cj 中的 lambda 函数重复 |
| 1.2.0 | `commands.cj` 移除 | dec 层直接使用即可 |
| 1.2.0 | `ColorText` 更名 `StyledText` | 支持多段样式 |
| 1.2.0 | 宏文件移除 | `src/macros/` 目录为空 |
| 1.1.0 | 扩展色支持 | 3/4-bit、8-bit(256 色)、24-bit(真彩色) |
| 1.0.0 | 核心完善 | 完全定义 C0/C1/CSI 常量符号和序列生成函数 |

> 备注：`AnsiLineStyle` 当前未被任何模块引用，作为 ECMA-48 完整性保留；`compile-option = "-Woff unused"` 覆盖所有未使用警告。
