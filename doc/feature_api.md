# ansies 包 API 接口说明

> 版本：1.3.105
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

### CSI 控制函数（共 95 个，含 DECRQM）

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
| Default | IndexedColor(UInt8) | TrueColor(UInt8, UInt8, UInt8)

// 值类型方法
static parse(value: String): AnsiColor
static tryParse(value: String): ?AnsiColor
static fromName(name: String, palette: HashMap<String, (R:Byte, G:Byte, B:Byte)>): ?AnsiColor
static fromName(name: String, palette: HashMap<String, UInt32>): ?AnsiColor
func toString(): String
operator ==(ot: AnsiColor): Bool

// SGR 编码：经 AnsiColorSpec（实现 AnsiParameterProvider），配合 api/Color 使用
// 颜色升降级：经 AnsiColorConverter 实例方法
conv.toTrueColor(color: AnsiColor): AnsiColor    // 升级为 24 位真彩色
conv.toIndexedColor(color: AnsiColor): AnsiColor // 降级为 8 位索引色（W3C 亮度加权最近色）
conv.toBaseColor(color: AnsiColor): AnsiColor    // 降级为 16 基础色
```

> **fromName 调色板**：从自定义调色板（RGB 元组或 `0xRRGGBB`）查找颜色名生成 `TrueColor`；key 不存在返回 `None`。
> **升降级示例**：`AnsiColorConverter().toTrueColor(Red)` → `TrueColor(128,0,0)`；`AnsiColorConverter().toIndexedColor(TrueColor(255,0,0))` → `IndexedColor(9)`；`AnsiColorConverter().toBaseColor(TrueColor(255,0,0))` → `BrightRed`。

### AnsiStyle

```cangjie
| ITALIC | BOLD | DELETEDLINE(弃用) | UNDERLINE | BLINK
| REVERSE | DIM | STRIKETHROUGH | CONCEAL
| DOUBLEUNDERLINE | FRAMED | ENCIRCLED | OVERLINE
| SUPERSCRIPT | SUBSCRIPT

static parse(value: String): AnsiStyle
static tryParse(value: String): ?AnsiStyle
func toString(): String
operator ==(ot: AnsiStyle): Bool

// SGR 编码：经 AnsiStyleSpec（实现 AnsiParameterProvider）
// 设置/重置助手：api/Style 类，Style.set(s) / Style.reset(s)
```

### AnsiCleanModel

```cangjie
| TOEND (0) | TOBEGIN (1) | ENTIRE (2) | ALL (3)

static parse(v: String): AnsiCleanModel
static tryParse(v: String): ?AnsiCleanModel
func toString(): String

// 编码：经 AnsiParameterProvider.parameters()，配合 api/Screen 使用
```

---

## 二、ansies.api — 助手类

### Cursor

```cangjie
static reset(): String               // 光标归位 CUP("") → \033[H
static show(): String                // 显示光标 DECTCEM
static hide(): String                // 隐藏光标 DECTCEM
static up(offset: UInt16): String    // 上移光标 offset 行
static down(offset: UInt16): String  // 下移光标 offset 行
static forward(offset: UInt16): String // 右移光标 offset 列
static back(offset: UInt16): String  // 左移光标 offset 列
static next(count: UInt16): String        // 下移 count 行并到行首 CNL
static previous(count: UInt16): String    // 上移 count 行并到行首 CPL
static nextLines(count: UInt16): String   // 下移 count 行并到行首（别名）
static previousLines(count: UInt16): String // 上移 count 行并到行首（别名）
static toCol(col: UInt16): String         // 移到指定列 CHA
static horizontalAbsolute(col: UInt16): String // 移到指定列（别名）
static to(row: UInt16, col: UInt16): String     // 移到指定行、列 CUP
static position(row: UInt16, col: UInt16): String // 移到指定行、列（别名）
static goto(row: UInt16, col: UInt16): String   // 移到指定行、列 HVP
static horizontalVerticalPosition(row, col): String // 移到指定行、列（别名）
static toPrevTab(count: UInt16): String  // 前移 count 个制表位 CBT
static toNextTab(count: UInt16): String  // 后移 count 个制表位 CHT

// DEC 光标显隐 (DECTCEM)
static showCursor(): String            // 显示光标
static hideCursor(): String            // 隐藏光标

// DEC 光标键 (DECCKM)
static appCursorKeys(): String         // 启用应用键盘模式（方向键发送 OABCD）
static normalCursorKeys(): String      // 禁用应用键盘模式

// DEC 键盘模式
static keypadApplication(): String  // 启用小键盘应用模式 DECKPAM
static keypadNumeric(): String      // 启用小键盘数字模式 DECKPNM

// DEC 光标位置保存/恢复
static savePosition(): String    // 保存光标位置 DECSC
static restorePosition(): String // 恢复光标位置 DECRC

// DEC 光标形状 (DECSCUSR)
static setCursorStyle(style: AnsiCursorStyle): String // 设置光标形状
static resetCursorStyle(): String  // 重置光标形状为默认（块状闪烁）
```

### Screen

```cangjie
static clear(model: AnsiCleanModel): String   // 擦除屏幕区域 ED
static clearLine(model: AnsiCleanModel): String // 擦除光标所在行 EL
static scrollUp(count: UInt16): String    // 屏幕上滚 count 行 SU
static scrollDown(count: UInt16): String  // 屏幕下滚 count 行 SD
static scrollLeft(count: UInt16): String  // 屏幕左滚 count 列 SL
static scrollRight(count: UInt16): String // 屏幕右滚 count 列 SR
static clear(): String           // 擦除整屏（ENTIRE 模式）
static clearLine(): String       // 擦除整行（ENTIRE 模式）

// DEC 屏幕模式
static reverseScreen(): String  // 反转屏幕颜色 DECSCNM
static normalScreen(): String   // 恢复正常屏幕颜色 DECSCNM
static originMode(): String     // 设置原点模式（光标行列相对于滚动区域）DECOM
static resetOriginMode(): String  // 重置原点模式 DECOM
static setColumns132(): String  // 设置 132 列模式 DECCOLM
static setColumns80(): String   // 设置 80 列模式 DECCOLM
static alternateScreen(): String  // 切换到备用屏幕缓冲区 DEC 1049
static mainScreen(): String       // 切换回主屏幕缓冲区 DEC 1049

// DEC 滚动区域 (DECSTBM)
static setScrollRegion(top: UInt16, bottom: UInt16): String // 设置上/下滚动区域
static resetScrollRegion(): String  // 重置滚动区域为整个屏幕
```

### Color

```cangjie
static foreground(color: AnsiColor): String  // 设置前景色 SGR
static background(color: AnsiColor): String  // 设置背景色 SGR
static setColor(bg: AnsiColor, fg: AnsiColor): String  // 同时设置前景色与背景色
static setDefaultForeground(): String  // 恢复默认前景色（SGR 39）
static setDefaultBackground(): String  // 恢复默认背景色（SGR 49）
static setDefault(): String            // 恢复默认前景色与背景色（SGR 39;49）

// OSC 默认颜色设置（终端主题色）
static setDefaultForeground(r: UInt8, g: UInt8, b: UInt8): String  // 设置默认前景色（OSC 10 #rrggbb）
static setDefaultBackground(r: UInt8, g: UInt8, b: UInt8): String  // 设置默认背景色（OSC 11 #rrggbb）

// OSC 调色板设置
static setPaletteColor(idx: UInt8, r: UInt8, g: UInt8, b: UInt8): String  // 设置调色板索引颜色 #rrggbb
static resetPaletteColor(idx: UInt8): String  // 重置调色板索引颜色（OSC 4 ; idx ; ?）
```

### Style

```cangjie
static set(style: AnsiStyle): String    // 设置文本样式 SGR 设置码
static reset(style: AnsiStyle): String // 重置文本样式 SGR 重置码
```

### Hyperlink（OSC 8，跨终端标准协议）

```cangjie
static func decorate(addr: String, dispText!: String): String // 装饰文本为超链接
```

### Window（OSC 终端窗口配置）

```cangjie
// 窗口标题（OSC 0/1/2）
static setWindowTitle(title: String): String   // 设置窗口标题（OSC 2）
static setTitleAndIcon(title: String): String  // 设置窗口标题与图标标签（OSC 0）
static setIconLabel(label: String): String     // 设置图标标签（OSC 1）

// 默认颜色（OSC 10/11/12）
static setDefaultForeground(r: UInt8, g: UInt8, b: UInt8): String  // 设置默认前景色（OSC 10 #rrggbb）
static setDefaultBackground(r: UInt8, g: UInt8, b: UInt8): String  // 设置默认背景色（OSC 11 #rrggbb）
static setCursorColor(r: UInt8, g: UInt8, b: UInt8): String // 设置光标颜色（OSC 12 #rrggbb）

// 调色板（OSC 4）
static setPaletteColor(idx: UInt8, r: UInt8, g: UInt8, b: UInt8): String  // 设置调色板索引颜色 #rrggbb
static resetPaletteColor(idx: UInt8): String  // 重置调色板索引颜色

// 剪贴板（OSC 52）
static copyToClipboard(base64: String, clipboard!: String): String  // 复制 base64 编码文本到系统剪贴板
```

### TextStyle — 样式聚合（api/text_style.cj）

```cangjie
init(fg!: ?AnsiColor = None, bg!: ?AnsiColor = None,
     styles!: Array<AnsiStyle> = [])  // 构造：初始前景色、背景色、样式列表

// 15 个样式 mut prop（deletedline 复用 strikethrough 位）
mut prop italic: Bool          // 斜体
mut prop bold: Bool            // 粗体
mut prop deletedline: Bool     // 删除线（弃用，请使用 strikeThrough）
mut prop underLine: Bool       // 下划线
mut prop blink: Bool           // 闪烁
mut prop reverse: Bool         // 反转（前景/背景交换）
mut prop dim: Bool             // 弱化（降低强度）
mut prop strikeThrough: Bool   // 删除线
mut prop conceal: Bool         // 隐藏（不可见文本）
mut prop DoubleUnderLine: Bool // 双下划线
mut prop framed: Bool          // 边框
mut prop encircled: Bool       // 圈
mut prop overLine: Bool        // 上划线
mut prop superScript: Bool     // 上标
mut prop subScript: Bool       // 下标

// 颜色 mut prop
mut prop foreground: Option<AnsiColor>  // 前景色（方案 A 保类型编码）
mut prop background: Option<AnsiColor>  // 背景色（方案 A 保类型编码）

// 批量操作
addStyle(styles: Array<AnsiStyle>)     // 添加多个样式
removeStyle(styles: Array<AnsiStyle>)  // 移除多个样式
getStyles(): Array<AnsiStyle>          // 获取当前生效样式列表
clearStyles()                          // 清除所有样式
reset()                                // 重置所有颜色与样式

// 序列化
toInteger(): UInt64                    // 将颜色与样式编码为 64 位整数
static fromInteger(v: UInt64): TextStyle // 从 64 位整数还原颜色与样式
toEscapedString(): String              // 输出 ANSI 转义序列

// 查询
isNone(): Bool                         // 是否无任何颜色与样式设置
```

---

## 三、ansies.utils — 工具类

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

## 四、ansies.extensions — 终端扩展

> DEC 功能不在此目录——其术语符号在 `core/`，语义封装与响应解析在 `api/`（见第二章）。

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
static enableMouseCell() / disableMouseCell()      // 1003
static enableMouseSgr() / disableMouseSgr()        // 1006
static enableMouseAltScroll() / disableMouseAltScroll()  // 10062

// 窗口操作
static reportWindowSize(): String
static reportWindowPixels(): String
static reportWindowPosition(): String
static reportWindowState(): String
static maximizeWindow() / minimizeWindow() / restoreWindow()
static raiseWindow() / lowerWindow() / refreshWindow()
static moveWindow(x, y): String
static resizeWindowPixels(w, h): String
static resizeWindowChars(rows, cols): String

// 应用键盘模式
static enableAppKeypad(): String  // DECCKM
static disableAppKeypad(): String // DECCKM
```

### Kitty

```cangjie
static underlineStyle(style: UnderlineStyle): String
static underlineStyleWithColor(style, R, G, B): String
static resetUnderline(): String
static overline(): String
static resetOverline(): String
static underlineColor(R, G, B): String
static underlineColor256(idx): String
static resetUnderlineColor(): String

enum UnderlineStyle <: ToString {
    | None(0) | Straight(1) | Double(2) | Curly(3) | Dotted(4) | Dashed(5)
}
```

### WinTerm

```cangjie
static setProgress(state: ProgressState, percent: UInt8): String
static hideProgress(): String
static indeterminateProgress(): String
static errorProgress(): String
static warningProgress(): String
static pausedProgress(): String
static notify(message: String): String
static setCurrentDir(path: String): String
static enableWin32Input(): String
static disableWin32Input(): String

enum ProgressState <: ToString {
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
static setMark(id: String): String

// 内联图片
static inlineImage(b64Data, width!, height!): String

// 剪贴板/徽章
static copyToClipboard(b64Text): String
static setJumpMark(): String
static setBadge(b64Text): String
static setUnreadCount(count): String
static setCurrentDir(path: String): String
static clearScrollback(): String
static stealFocus(): String

// 查询
static reportCellSize(): String
static reportColor(index): String
static setUserVar(name, b64Value): String
```

### Foot

```cangjie
static pushCursor(): String
static popCursor(): String
static setWorkingDir(url: String): String
static setWorkingDirPath(path: String): String
static notify(title: String, body: String): String
```

---

## 五、响应解析

### 基础工具（core/response.cj）

```cangjie
stripCSI(raw: String): ?String         // 剥离 \033[ 前缀
stripOSC(raw: String): ?String         // 剥离 \033] 前缀
parseCSIParams(raw, sep!, terms!): ?Array<String>
parseOSCParams(raw, sep!): ?Array<String>
```

### 标准族查询请求（api/query.cj: Query）

与 Response 对偶：Query 生成查询请求序列（发送由调用方完成），Response 解析对应回复。

```cangjie
Query.cursorPosition(): String              // \033[6n        ↔ Response.parseCpr
Query.deviceAttributes(): String            // \033[c         ↔ Response.parseDA
Query.deviceStatus(): String                // \033[5n        ↔ Response.parseDSR
Query.secondaryDeviceAttributes(): String   // \033[>0c       ↔ Response.parseSecondaryDA
Query.decMode(modes): String                // \033[?Ps;$p    ↔ Response.parseDECMode
Query.decRqss(command): String              // \033P$qcmd\033\ ↔ Response.parseDECRQSS
Query.paletteColor(idx): String             // \033]4;idx;?   ↔ Response.parsePaletteColor
Query.foregroundColor(): String             // \033]10;?      ↔ Response.parseOscColor
Query.backgroundColor(): String             // \033]11;?      ↔ Response.parseOscColor
Query.cursorColor(): String                 // \033]12;?      ↔ Response.parseOscColor
```

### 标准族响应解析（api/response.cj: Response）

```cangjie
Response.parseCpr(raw): ?CprResult               // \033[row;colR
Response.parseDA(raw): ?Array<UInt16>            // 设备属性
Response.parseDSR(raw): ?UInt8                   // 设备状态
Response.parseSecondaryDA(raw): ?SecondaryDAInfo // \033[>Pp;Pv;Pcc
Response.parseDECMode(raw): ?Array<UInt16>       // DEC 模式查询
Response.parseDECRQSS(raw): ?DECRQSSResult       // DCS 1 $ r 设置值 ST
Response.parseOscColor(raw): ?OscColor           // OSC Ps ; rgb:rrrr/gggg/bbbb
Response.parsePaletteColor(raw): ?PaletteColor   // OSC 4 ; idx ; rgb:...
```

> **标准 vs 终端变体**：api 层按 ANSI 标准处理——`parseOscColor` 仅接受标准 16 位 `rgb:RRRR/GGGG/BBBB`（每通道 4 位 hex）。短格式（8/12 位）、`#rrggbb` 等**终端特有变体不在 api 处理**（返回 None），由 extensions 各终端解析器负责（如 iTerm2 的 `OSC 1337 ; Color = idx r g b` 十进制格式见 `extensions/iterm2.cj`）。

### xterm（extensions/xterm.cj）

```cangjie
parseWindowSize(raw): ?WindowSize         // \033[8;rows;colst
parseWindowPixels(raw): ?WindowPixels     // \033[4;w;ht
parseWindowPosition(raw): ?WindowPosition // \033[3;x;yt
parseWindowState(raw): ?UInt8             // \033[1;statet
```

### iTerm2（extensions/iterm2.cj）

```cangjie
parseCellSize(raw): ?CellSize             // OSC 1337;CellSize=w h ST
parseColor(raw): ?ColorReport             // OSC 1337;Color=idx r g b ST
```

---

## 六、典型的完整使用示例

### 基本颜色输出

```cangjie
import ansies.core.{AnsiColor, SGR}
import ansies.api.Color
import std.env

env.getStdOut().write(Color.foreground(AnsiColor.Red) + "红色文本" + SGR("0"))
```

### 光标控制

```cangjie
import ansies.api.Cursor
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

### DEC 私用模式（api/ 助手）

```cangjie
import ansies.api.Screen
import std.env

env.getStdOut().write(Screen.alternateScreen())
// ... 在备用屏中输出内容
env.getStdOut().write(Screen.mainScreen())
```

### 终端交互查询（关闭回显 + 按字节读取）

```cangjie
import ansies.api.{Query, Response}
import std.env
import std.process.*
import std.io.StringBuilder

// 1. 关闭终端回显，避免查询序列与回复显示在屏幕上
execute("stty", ["-echo"])

// 2. 发送查询序列并刷新（Query 生成请求）
env.getStdOut().write(Query.cursorPosition())
env.getStdOut().flush()

// 3. 按字节读取终端回复，直到遇到最终字节 R 为止
let buf = StringBuilder()
while (true) {
    let r = env.getStdIn().read()          // read() 返回 ?Rune，无需回车
    if (let Some(ch) <- r) {
        buf.append(ch)
        if (ch == r'R') { break }          // CSI 回复以最终字节结尾
    } else { break }
}

// 4. 解析回复
if (let Some(pos) <- Response.parseCpr(buf.toString())) {
    println("光标位置: " + pos.row.toString() + "," + pos.col.toString())
}

// 5. 恢复终端回显（建议用 finally 保证）
execute("stty", ["echo"])
```

> **注意**：终端回复（如 `\033[12;24R`）不以换行结尾，必须按字节读取而非 `readln()`；交互前后应关闭/恢复终端回显，避免查询序列与回复显示在屏幕上。

---

## 七、附录：文件清单

| 文件路径 | 包 | 内容 |
|---------|----|------|
| `core/c0.cj` | ansies.core | C0 控制字符常量 |
| `core/c1.cj` | ansies.core | C1 控制字符常量 |
| `core/csi.cj` | ansies.core | CSI 函数（含 DECRQM） |
| `core/osc.cj` | ansies.core | OSC 函数（设置类） |
| `core/dcs.cj` | ansies.core | DCS 通用函数与 DECRQSS |
| `core/response.cj` | ansies.core | 响应基础工具（stripCSI/parseCSIParams/parseOSCParams） |
| `core/ansi_color.cj` | ansies.core | AnsiColor 枚举（值类型） |
| `core/ansi_color_spec.cj` | ansies.core | AnsiColorSpec（颜色→SGR 参数） |
| `core/ansi_color_converter.cj` | ansies.core | AnsiColorConverter（颜色升降级/调色板） |
| `core/ansi_style.cj` | ansies.core | AnsiStyle 枚举（值类型） |
| `core/ansi_style_spec.cj` | ansies.core | AnsiStyleSpec（样式→SGR 参数） |
| `core/ansi_clean_mode.cj` | ansies.core | AnsiCleanModel 枚举 |
| `core/ansi_line_style.cj` | ansies.core | AnsiLineStyle 枚举 |
| `core/ansi_cursor_direction.cj` | ansies.core | AnsiCursorDirection 枚举 |
| `core/ansi_cursor_style.cj` | ansies.core | AnsiCursorStyle 枚举 |
| `core/ansi_dec_private_mode.cj` | ansies.core | AnsiDecPrivateMode 枚举 |
| `core/ansi_device_status_request.cj` | ansies.core | AnsiDeviceStatusRequest 枚举 |
| `core/ansi_mode.cj` | ansies.core | AnsiMode 枚举 |
| `core/ansi_tab_clean_mode.cj` | ansies.core | AnsiTabClearMode 枚举 |
| `core/ansi_parameter_provider.cj` | ansies.core | AnsiParameterProvider 接口 + 各枚举实现 |
| `core/ansi_parameter_composer.cj` | ansies.core | AnsiParameterComposer（参数组合器） |
| `core/cpr_result.cj` | ansies.core | CprResult 结果类型（CPR 光标位置报告） |
| `core/secondary_da_info.cj` | ansies.core | SecondaryDAInfo 结果类型（次生设备属性） |
| `core/dec_rqss_result.cj` | ansies.core | DECRQSSResult 结果类型（DECRQSS 响应） |
| `core/osc_color.cj` | ansies.core | OscColor 结果类型（OSC 颜色查询响应） |
| `core/palette_color.cj` | ansies.core | PaletteColor 结果类型（OSC 调色板查询响应） |
| `api/cursor.cj` | ansies.api | Cursor 光标控制（含 DEC 光标功能） |
| `api/screen.cj` | ansies.api | Screen 屏幕控制（含 DEC 屏幕功能） |
| `api/color.cj` | ansies.api | Color 颜色助手 |
| `api/style.cj` | ansies.api | Style 样式助手 |
| `api/query.cj` | ansies.api | Query 标准族查询请求（ECMA-48/DEC/OSC） |
| `api/response.cj` | ansies.api | Response 标准族响应解析（ECMA-48/DEC/OSC） |
| `api/hyperlink.cj` | ansies.api | Hyperlink.decorate 超链接（OSC 8，跨终端） |
| `api/window.cj` | ansies.api | Window 终端窗口配置（标题/颜色/调色板/剪贴板） |
| `api/text_style.cj` | ansies.api | TextStyle 样式聚合 |
| `utils/styled_text.cj` | ansies.utils | StyledText 多段文本 |
| `extensions/xterm.cj` | ansies.extensions | XTerm 扩展 + xterm 解析 |
| `extensions/kitty.cj` | ansies.extensions | kitty 扩展 |
| `extensions/iterm2.cj` | ansies.extensions | Iterm2 扩展 + iTerm2 解析 |
| `extensions/winterm.cj` | ansies.extensions | Windows Terminal 扩展 |
| `extensions/foot.cj` | ansies.extensions | foot 扩展 |
