# ansies 包 API 接口说明

> 版本：1.2.0
>
> 本文档列出 `ansies` 包对外公开的全部 API，按包路径分类。

---

## 一、ansies.core — ECMA-48 核心

### 控制字符常量

```cangjie
// c0.cj — C0 控制字符（Rune 常量）
NUL, SOH, STX, ETX, EOT, ENQ, ACK, BEL, BS, HT, LF, VT, FF,
CR, SO, SI, DLE, DC1, DC2, DC3, DC4, NAK, SYN, ETB, CAN, EM,
SUB, ESC, IS4(FS), IS3(GS), IS2(RS), IS1(US), LS1, LS0

// c1.cj — C1 控制字符（String 常量）
APC, BPH, CCH, CMD, CSI, DCS, DMI, EMI, EPA, ESA, HTJ, HTS, INT,
IND, LS1R, LS2, LS2R, LS3, LS3R, NBH, NEL, OSC, PLD, PLU, PM,
PU1, PU2, RI, RIS, SCI, SOS, SPA, SSA, SS2, SS3, ST, STS
```

### CSI 控制函数（共 94 个）

> 函数签名：`(args: Array<String>)-> String`

按功能分类：

| 分类 | 函数名 | 最终字节 | 完整序列示例 |
|------|--------|---------|-------------|
| 光标上移 | `CUU` | A | `CUU(["5"])` → `\033[5A` |
| 光标下移 | `CUD` | B | `CUD(["3"])` → `\033[3B` |
| 光标前移 | `CUF` | C | `CUF(["10"])` → `\033[10C` |
| 光标后移 | `CUB` | D | `CUB(["4"])` → `\033[4D` |
| 光标下一行 | `CNL` | E | `CNL(["2"])` → `\033[2E` |
| 光标上一行 | `CPL` | F | `CPL(["3"])` → `\033[3F` |
| 光标绝对列 | `CHA` | G | `CHA(["20"])` → `\033[20G` |
| 光标定位 | `CUP` | H | `CUP(["10","5"])` → `\033[10;5H` |
| 光标前制表 | `CHT` | I | `CHT(["3"])` → `\033[3I` |
| 擦除页 | `ED` | J | `ED(["2"])` → `\033[2J` |
| 擦除行 | `EL` | K | `EL(["0"])` → `\033[0K` |
| 插入行 | `IL` | L | `IL(["3"])` → `\033[3L` |
| 删除行 | `DL` | M | `DL(["3"])` → `\033[3M` |
| 滚动上 | `SU` | S | `SU(["5"])` → `\033[5S` |
| 滚动下 | `SD` | T | `SD(["3"])` → `\033[3T` |
| 滚动左 | `SL` | @(0x20 0x40) | `SL(["10"])` → `\033[10 @` |
| 滚动右 | `SR` | A(0x20 0x41) | `SR(["10"])` → `\033[10 A` |
| 设置模式 | `SM` | h | `SM(["?25"])` → `\033[?25h` |
| 重置模式 | `RM` | l | `RM(["?25"])` → `\033[?25l` |
| 选择图形渲染 | `SGR` | m | `SGR(["31","44"])` → `\033[31;44m` |
| 设备属性 | `DA` | c | `DA(["0"])` → `\033[0c` |
| 设备状态 | `DSR` | n | `DSR(["5"])` → `\033[5n` |
| 光标位置报告 | `CPR` | R | `CPR` 由终端回复 |
| 设滚动区 | `DECSTBM` | r | `DECSTBM(["5","20"])` → `\033[5;20r` |
| 光标形状 | `DECSCUSR` | SP q | `DECSCUSR(["3"])` → `\033[3 q` |
| 窗口操作 | `XTWINOPTS` | t | `XTWINOPTS(["18"])` → `\033[18t` |
| 存光标 | `SAVCURS` | s | `SAVCURS([])` → `\033[s` |
| 取光标 | `RSTCURS` | u | `RSTCURS([])` → `\033[u` |

### OSC 控制函数

```cangjie
STITLE(args)     // 0: 窗口标题+图标
SICON(args)      // 1: 图标标签
SWINTITLE(args)  // 2: 窗口标题
SXPROP(args)     // 3: X Server 属性
SPALETTE(args)   // 4: 调色板
SHYPER(args)     // 8: 超链接
SFGCOLOR(args)   // 10: 默认前景色
SBGCOLOR(args)   // 11: 默认背景色
SCURCOL(args)    // 12: 光标颜色
SCLIPBRD(args)   // 52: 剪贴板
```

### AnsiColor

```cangjie
// 枚举值
| Black | Red | Green | Yellow | Blue | Magenta | Cyan | White
| BrightBlack | BrightRed | BrightGreen | BrightYellow
| BrightBlue | BrightMagenta | BrightCyan | BrightWhite
| Color8b(Byte) | Color24b(UInt32) | Default

// 静态方法
static reset(): String
static foreground(color: AnsiColor): String
static background(color: AnsiColor): String
static parse(value: String): AnsiColor
static tryParse(value: String): ?AnsiColor
static createFrom(name: String, palette): AnsiColor

// 实例方法
func toEscapedCode(background!: Bool): Array<Byte>
func toString(): String

// Codable 实现
func toInteger(): UInt64
static fromInteger(v: UInt64): AnsiColor
```

### AnsiStyle

```cangjie
| ITALIC | BOLD | DELETEDLINE | UNDERLINE | BLINK
| REVERSE | DIM | STRIKETHROUGH | CONCEAL
| DOUBLE_UNDERLINE | FRAMED | ENCIRCLED | OVERLINE
| SUPERSCRIPT | SUBSCRIPT

func toEscapedCode(isSet!: Bool): Byte
static set(style: AnsiStyle): String
static reset(style: AnsiStyle): String
static parse(value: String): AnsiStyle
static tryParse(value: String): ?AnsiStyle
func toString(): String
func toInteger(): UInt64
static fromInteger(v: UInt64): AnsiStyle
```

### AnsiCleanModel

```cangjie
| TOEND (0) | TOBEGIN (1) | ENTIRE (2) | ALL (3)

func toEscapedCode(): Byte
func toString(): String
static parse(v: String): AnsiCleanModel
static tryParse(v: String): ?AnsiCleanModel
func toInteger(): UInt64
static fromInteger(v: UInt64): AnsiCleanModel
```

### Codable 接口

```cangjie
public interface Codable<T> {
    func toInteger(): UInt64
    static func fromInteger(v: UInt64): T
}
```

---

## 二、ansies.helpers — 助手类

### Cursor

```cangjie
static reset(): String           // CUP("") → \033[H
static show(): String            // SM(["?25"])
static hide(): String            // RM(["?25"])
static up(offset: UInt16): String
static down(offset: UInt16): String
static forward(offset: UInt16): String
static back(offset: UInt16): String
static next(count: UInt16): String        // CNL / E
static previous(count: UInt16): String    // CPL / F
static nextLines(count: UInt16): String
static previousLines(count: UInt16): String
static toCol(col: UInt16): String         // CHA / G
static horizontalAbsolute(col: UInt16): String
static to(row: UInt16, col: UInt16): String     // CUP / H
static position(row: UInt16, col: UInt16): String
static goto(row: UInt16, col: UInt16): String   // HVP / f
static horizontalVerticalPosition(row, col): String
static toPrevTab(count: UInt16): String
static toNextTab(count: UInt16): String
```

### Screen

```cangjie
static clear(model: AnsiCleanModel): String
static clearLine(model: AnsiCleanModel): String
static scrollUp(count: UInt16): String
static scrollDown(count: UInt16): String
static scrollLeft(count: UInt16): String
static scrollRight(count: UInt16): String
static clear(): String           // ENTIRE 模式
static clearLine(): String       // ENTIRE 模式
```

---

## 三、ansies.utils — 工具类

### TextStyle

```cangjie
init(fg!: ?AnsiColor = None, bg!: ?AnsiColor = None,
     styles!: Array<AnsiStyle> = [])

// 15 对样式查询/设置方法
isItalic(): Bool         / setItalic(v: Bool)
isBold(): Bool           / setBold(v: Bool)
isDeletedLine(): Bool    / setDeletedLine(v: Bool)
isUnderline(): Bool      / setUnderline(v: Bool)
isBlink(): Bool          / setBlink(v: Bool)
isReverse(): Bool        / setReverse(v: Bool)
isDim(): Bool            / setDim(v: Bool)
isStrikethrough(): Bool  / setStrikethrough(v: Bool)
isConceal(): Bool        / setConceal(v: Bool)
isDoubleUnderline(): Bool/ setDoubleUnderline(v: Bool)
isFramed(): Bool         / setFramed(v: Bool)
isEncircled(): Bool      / setEncircled(v: Bool)
isOverline(): Bool       / setOverline(v: Bool)
isSuperscript(): Bool    / setSuperscript(v: Bool)
isSubscript(): Bool      / setSubscript(v: Bool)

// 颜色
foreground(): ?AnsiColor
setForeground(c: ?AnsiColor)
background(): ?AnsiColor
setBackground(c: ?AnsiColor)

// 批量操作
addStyle(styles: Array<AnsiStyle>)
removeStyle(styles: Array<AnsiStyle>)
getStyles(): Array<AnsiStyle>
clearStyles()
reset()

// 序列化
toInteger(): UInt64
static fromInteger(v: UInt64): TextStyle
toEscapedString(): String

// 查询
isNone(): Bool
```

### StyledText

```cangjie
init(v: String)              // 初始文本段
init()                       // 空构造
text(v: String): StyledText  // 追加文本
then(v: String): StyledText  // 新段落
clear(): StyledText          // 清空

// 颜色设置
color(f: A, b: A): StyledText (4 个重载: AnsiColor / String / Byte / tuple)
foreground(c: A): StyledText (4 个重载)
background(c: A): StyledText (4 个重载)

// 样式设置
styles(styleList: Array<AnsiStyle>): StyledText
resetStyles(styleList: Array<AnsiStyle>): StyledText

// 样式快捷方法
bold(): StyledText
italic(): StyledText
underline(): StyledText
dim(): StyledText
blink(): StyledText
reverse(): StyledText
strikethrough(): StyledText

// 输出
toString(): String
printAt(row: UInt16, col: UInt16)
```

---

## 四、ansies.standards — 终端扩展

### DEC（DEC VTxxx）

```cangjie
// 光标
static showCursor(): String          // DECTCEM
static hideCursor(): String
static appCursorKeys(): String       // DECCKM
static normalCursorKeys(): String

// 屏幕
static alternateScreen(): String     // 1049
static mainScreen(): String
static reverseScreen(): String       // DECSCNM
static setColumns132(): String
static setColumns80(): String

// 滚动区
static setScrollRegion(top, bottom): String  // DECSTBM
static resetScrollRegion(): String

// 光标形状
static setCursorStyle(style: DECCursorStyle): String
static resetCursorStyle(): String

// DECCursorStyle 枚举
| DefaultBlinkBlock(0) | BlinkBlock(1) | SteadyBlock(2)
| BlinkUnderline(3) | SteadyUnderline(4)
| BlinkBar(5) | SteadyBar(6)
```

### XTerm

```cangjie
// 括号粘贴
static enableBracketedPaste(): String
static disableBracketedPaste(): String

// 焦点事件
static enableFocusEvents(): String
static disableFocusEvents(): String

// 同步输出
static enableSyncOutput(): String
static disableSyncOutput(): String

// 鼠标追踪
static enableMouseNormal() / disableMouseNormal()  // 1000
static enableMouseHilite() / disableMouseHilite()  // 1002
static enableMouseSgr() / disableMouseSgr()        // 1006

// 窗口操作
static reportWindowSize(): String
static reportWindowPixels(): String
static reportWindowPosition(): String
static maximizeWindow() / minimizeWindow() / restoreWindow()
static raiseWindow() / lowerWindow() / refreshWindow()
static moveWindow(x, y): String
static resizeWindowChars(rows, cols): String
```

### KittySGR

```cangjie
static underlineStyle(style: UnderlineStyle): String
static underlineStyleWithColor(style, R, G, B): String
static resetUnderline(): String
static overline(): String
static resetOverline(): String
static underlineColor(R, G, B): String
static underlineColor256(idx): String
static resetUnderlineColor(): String

enum UnderlineStyle <: ToString & Codable {
    | None(0) | Straight(1) | Double(2) | Curly(3) | Dotted(4) | Dashed(5)
}
```

### WinTerm

```cangjie
static setProgress(state: ProgressState, percent: UInt8): String
static hideProgress(): String
static notify(message: String): String
static setCurrentDir(path: String): String
static enableWin32Input(): String
static disableWin32Input(): String

enum ProgressState <: ToString & Codable {
    | Hide(0) | Default(1) | Error(2) | Warning(3) | Paused(4)
}
```

### Iterm2

```cangjie
// Shell 集成
static markPromptStart(): String
static markPromptEnd(): String
static markOutputStart(): String
static markOutputEnd(): String

// 内联图片
static inlineImage(b64Data, width!, height!): String

// 剪贴板/徽章
static copyToClipboard(b64Text): String
static setBadge(b64Text): String
static setUnreadCount(count): String

// 查询
static reportCellSize(): String
static reportColor(index): String
```

### Foot

```cangjie
static pushCursor(): String
static popCursor(): String
static setWorkingDir(url: String): String
static notify(title: String, body: String): String
```

### Hyperlink

```cangjie
func decorateHttpAddress(addr: String, dispText!: String): String
```

---

## 五、ansies.terminal — 响应解析

### 基础工具（response.cj）

```cangjie
stripCSI(raw: String): ?String         // 剥离 \033[ 前缀
stripOSC(raw: String): ?String         // 剥离 \033] 前缀
parseCSIParams(raw, sep!, terms!): ?Array<String>
parseOSCParams(raw, sep!): ?Array<String>
```

### ECMA-48（ecma48.cj）

```cangjie
parseCpr(raw): ?CprResult                 // \033[row;colR
parseDA(raw): ?Array<UInt16>              // 设备属性
parseDSR(raw): ?UInt8                     // 设备状态
```

### DEC（dec.cj）

```cangjie
parseSecondaryDA(raw): ?SecondaryDAInfo   // \033[>Pp;Pv;Pcc
parseDECMode(raw): ?Array<UInt16>         // DEC 模式查询
```

### xterm（xterm.cj）

```cangjie
parseWindowSize(raw): ?WindowSize         // \033[8;rows;colst
parseWindowPixels(raw): ?WindowPixels     // \033[4;w;ht
parseWindowPosition(raw): ?WindowPosition // \033[3;x;yt
parseWindowState(raw): ?UInt8             // \033[1;statet
```

### iTerm2（iterm2.cj）

```cangjie
parseCellSize(raw): ?CellSize             // OSC 1337;CellSize=w h ST
parseColor(raw): ?ColorReport             // OSC 1337;Color=idx r g b ST
```

---

## 六、典型的完整使用示例

### 基本颜色输出

```cangjie
import ansies.core.AnsiColor
import ansies.helpers.Cursor
import std.env

env.getStdOut().write(AnsiColor.foreground(AnsiColor.Red) + "红色文本" + SGR("0"))
```

### 光标控制

```cangjie
import ansies.helpers.Cursor
import std.env

env.getStdOut().write(Cursor.to(10, 5) + "位置" + Cursor.up(2))
```

### 多段样式

```cangjie
import ansies.utils.StyledText

StyledText("标题")
    .bold().color("white", "blue")
    .then("加粗正文").bold()
    .then("普通正文")
    .printAt(1, 1)
```

### DEC 私用模式

```cangjie
import ansies.standards.DEC
import std.env

env.getStdOut().write(DEC.alternateScreen())
// ... 在备用屏中输出内容
env.getStdOut().write(DEC.mainScreen())
```

### 响应解析

```cangjie
import ansies.terminal.parseCpr

// 发送查询
env.getStdOut().write(DSR(["6"]))
// 读取终端回复（由应用层在合适时机执行）
let raw = env.getStdIn().readLine()
let pos = parseCpr(raw)
```

---

## 七、附录：文件清单

| 文件路径 | 包 | 内容 |
|---------|----|------|
| `core/c0.cj` | ansies.core | C0 控制字符常量 |
| `core/c1.cj` | ansies.core | C1 控制字符常量 |
| `core/csi.cj` | ansies.core | 94 个 CSI 函数 |
| `core/osc.cj` | ansies.core | 10 个 OSC 函数 |
| `core/ansi_color.cj` | ansies.core | AnsiColor 枚举 |
| `core/ansi_style.cj` | ansies.core | AnsiStyle 枚举 |
| `core/ansi_clean_mode.cj` | ansies.core | AnsiCleanModel 枚举 |
| `core/ansi_font.cj` | ansies.core | AnsiFont 类 |
| `core/ansi_charset_code.cj` | ansies.core | AnsiCharsetCode 枚举 |
| `core/ansi_line_style.cj` | ansies.core | AnsiLineStyle 枚举 |
| `core/codable.cj` | ansies.core | Codable 接口 |
| `helpers/cursor.cj` | ansies.helpers | Cursor 光标控制 |
| `helpers/screen.cj` | ansies.helpers | Screen 屏幕擦除 |
| `utils/text_style.cj` | ansies.utils | TextStyle 样式聚合 |
| `utils/styled_text.cj` | ansies.utils | StyledText 多段文本 |
| `standards/dec.cj` | ansies.standards | DEC 扩展 |
| `standards/xterm.cj` | ansies.standards | xterm 扩展 |
| `standards/kitty.cj` | ansies.standards | kitty 扩展 |
| `standards/iterm2.cj` | ansies.standards | iTerm2 扩展 |
| `standards/winterm.cj` | ansies.standards | Windows Terminal 扩展 |
| `standards/foot.cj` | ansies.standards | foot 扩展 |
| `standards/hyperlink.cj` | ansies.standards | 超链接 |
| `terminal/response.cj` | ansies.terminal | 响应基础解析 |
| `terminal/ecma48.cj` | ansies.terminal | ECMA-48 解析 |
| `terminal/dec.cj` | ansies.terminal | DEC 解析 |
| `terminal/xterm.cj` | ansies.terminal | xterm 解析 |
| `terminal/iterm2.cj` | ansies.terminal | iTerm2 解析 |
