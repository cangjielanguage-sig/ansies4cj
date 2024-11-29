# ansies包

## 描述
以ANSI转义序列生成为基础，为仓颉语言控制台应用程序提供输出文本的色彩、样式、输出位置和屏幕擦除等功能。此外，提供多种使用方式来辅助编程过程中的需要。

## 架构
包的模块结构如图1所示，以底层的控制序列构造函数为基础，生成与颜色、样式、光标和屏幕控制等相关的控制序列生成类，继而构建命令、宏和着色文本等使用模式为代码编写提供支持。

<center>
<img alt="" src="./assets/design/design-architecture.svg" style="display: inline-block;" width=60%/>

<h3>图1 包架构图</h3>
</center>

## ANSI转义序列生成API

### 控制序列生成器(ansies.csi.builder)
将给定的控制功能和能数构造成ANSI转义序列。包内可见，不对外提供序列生成服务。
### 颜色符号枚举类型(ansies.csi.TColor)
定义8/16色颜色符号，扩展std.core.ToString和std.convert.Parsable接口

```cangjie
//enum API
public enum TColor <: ToString & Parsable<TColor> {
    BLACK         |   ///<黑色
    RED           |   ///<红色
    GREEN         |   ///<绿色
    YELLOW        |   ///<黄色
    BLUE          |   ///<蓝色
    MAGENTA       |   ///<品红、桃红
    CYAN          |   ///<青色
    WHITE         |   ///<白色
    BRIGHTBLACK   |   ///<亮黑色
    BRIGHTRED     |   ///<亮红色
    BRIGHTGREEN   |   ///<亮绿色
    BRIGHTYELLOW  |   ///<亮黄色
    BRIGHTBLUE    |   ///<亮蓝色
    BRIGHTMAGENTA |   ///<亮品红、桃红
    BRIGHTCYAN    |   ///<亮青色
    BRIGHTWHITE       ///<亮白色

    //functions
    //将符号转换为对应的字符串
    public func toString(): String
    //字符串解析为TColor类型
    public static func parse(v: String): TColor
    //字符串解析为TColor类型
    public static func tryParse(v: String): Option<TColor>
    //转换为前景色编码
    public func toForeground(): String
    //转换为背景色编码
    public func toBackground(): String
}
```
### 颜色控制序列生成类(ansies.csi.Color)
生成输出文本的前景色、背景色控制序列

```cangjie
public class Color {
    //默认颜色控制序列
    public static func default(): String
    //重置颜色控制序列
    public static func reset(): String
    //8/16色前景色控制序列
    public static func foreground(color: TColor): String
    //256色前景色控制序列
    public static func foreground(color: Byte): String
    //24位真彩前景色控制序列
    public static func foreground(R: Byte, G: Byte, B: Byte): String
    //8/16色背景色控制序列
    public static func background(color: TColor): String
    //256色背景色控制序列
    public static func background(color: Byte): String
    //24位真彩背景色控制序列
    public static func background(R: Byte, G: Byte, B: Byte): String
    //8/16色前、背景色控制序列
    public static func fbColor(f: TColor, B: TColor): String
}
```
### 样式符号枚举类型(ansies.csi.TStyle)
定义样式符号，扩展std.core.ToString和std.convert.Parsable接口

```cangjie
//enum API
public enum TStyle <: ToString & Parsable<TColor> {
    BOLD        |   ///< 粗体
    BLUR        |   ///< 模糊
    ITALIC      |   ///< 斜体
    UNDERLINE   |   ///< 下划线
    BLINK       |   ///< 闪烁
    INVERSE     |   ///< 逆转
    INVISIBLE   |   ///< 隐显
    DELETELINE      ///< 删除线

    //functions
    //将符号转换为对应的字符串
    public func toString(): String
    //字符串解析为TStyle类型
    public static func parse(v: String): TStyle
    //字符串解析为TStyle类型
    public static func tryParse(v: String): Option<TStyle>
    //转换为设置控制码
    public func toSetCode(): String
    //转换为重置控制码
    public func toUnsetCode(): String
}
```
### 样式控制序列生成类(ansies.csi.Color)
生成输出文本的前景色、背景色控制序列

```cangjie
public class Style {
    //以给定的样式集生成样式设置控制序列
    public static func styles(ss: Array<TStyle>): String
    //以给定的样式集生成样式重置控制序列
    public static func unstyles(ss: Array<TStyle>): String
}
```

### 光标控制序列生成类(ansies.csi.Cursor)
生成输出文本的前景色、背景色控制序列

```cangjie
public class Cursor {
    //重置光标控制序列
    public static func reset(): String
    //光标显示控制序列
    public static func show(): String
    //光标隐藏控制序列
    public static func hide(): String
    //上移光标控制序列
    public static func up(offset: UInt16): String
    //下移光标控制序列
    public static func down(offset: UInt16): String
    //后/右移光标控制序列
    public static func forward(offset: UInt16): String
    //前/左移光标控制序列
    public static func back(offset: UInt16): String
    //下移光标N行且到行首的控制序列
    public static func nextLines(count: UInt16): String
    //上移光标N行且到行首的控制序列
    public static func previousLines(count: UInt16): String
    //移到光标到当前行指定列的控制序列
    public static func horizontalAbsolute(col: UInt16): String
    //移到光标到指定位置的控制序列
    public static func position(row: UInt16, col: UInt16): String
    //移到光标到指定位置的控制序列
    public static func horizontalVerticalPosition(row: UInt16, col: UInt16): String
}
```

### 屏幕控制序列生成类(ansies.csi.Screen)
生成输出文本的前景色、背景色控制序列

```cangjie
//enum API
public enum TCleanModel <: ToString & Parsable<TCleanModel> & Equatable<TCleanModel> {
    TOEND   |   ///< 到尾部
    TOBEGIN |   ///< 到头部
    ENTIRE  |   ///< 完整
    ALL         ///< 所有

    //functions
    //将符号转换为对应的编码字符串
    public func toString(): String
    //字符串解析为CleanModel类型
    public static func parse(v: String): TCleanModel
    //字符串解析为CleanModel类型
    public static func tryParse(v: String): Option<TCleanModel>
    //相等比较
    public operator func == (other: TCleanModel): Bool
}
public class Screen {
    //按指定模式擦除屏幕的控制序列
    public static func clear(model: TCleanModel): String
    //按指定模式擦除当前行的控制序列
    public static func clearLine(model: TCleanModel): String
    //上滚屏幕指定行数的控制序列的控制序列
    public static func scrollUp(count: UInt16)
    //下滚屏幕指定行数的控制序列
    public static func scrollDown(count: UInt16)
}
```

## 使用模式
### 函数式命令
基于控制序列生成器，使用print函数向屏幕输出控制序列，不包含输出的文本
```cangjie
///< 重置文本输出颜色控制命令
public func resetCorlor(): Unit
///< 默认文本输出颜色控制命令
public func setDefaultColor(): Unit
///< 文本输出前景色和背景色控制命令（3/4-bit颜色）
public func setColor(f: TColor, b: TColor): Unit
///< 文本输出前景色和背景色控制命令（8-bit颜色）
public func setColor(f: Byte, b: Byte): Unit 
///< 文本输出前景色和背景色控制命令（24-bit颜色）
public func setColor(f: (Byte, Byte, Byte), b: (Byte, Byte, Byte)): Unit
///< 文本输出前景色控制命令（3/4-bit颜色）
public func setForeground(c: TColor): Unit
///< 文本输出前景色控制命令（8-bit颜色）
public func setForeground(c: Byte): Unit
///< 文本输出前景色控制命令（24-bit颜色）
public func setForeground(R: Byte, G: Byte, B: Byte): Unit
///< 文本输出背景色控制命令（3/4-bit颜色）
public func setBackground(c: TColor): Unit
///< 文本输出背景色控制命令（8-bit颜色）
public func setBackground(c: Byte): Unit
///< 文本输出背景色控制命令（24-bit颜色）
public func setBackground(R: Byte, G: Byte, B: Byte): Unit
///< 文本输出样式控制命令
public func setStyles(ss: Array<TStyle>): Unit
///< 文本输出样式重置命令
public func unsetStyles(ss: Array<TStyle>): Unit
///< 光标重置控制命令
public func resetCursor(): Unit
///< 开启光标显示控制命令
public func showCursor(): Unit
///< 光标隐藏控制命令
public func hideCursor(): Unit
///< 上移光标N行的控制命令
public func moveUp(lines: UInt16): Unit
///< 下移光标N行的控制命令
public func moveDown(lines: UInt16): Unit
///< 前移光标N位的控制命令
public func moveForward(count: UInt16): Unit
///< 后移光标N位的控制命令
public func moveBack(count: UInt16): Unit
///< 下移N行且到行首的控制命令
public func gotoNextLines(count: UInt16): Unit
///< 上移N行且到行首的控制命令
public func gotoPrevLines(count: UInt16): Unit
///< 移动光标到指定列的控制命令
public func gotoColumen(col: UInt16): Unit
///< 移动光标到指定行和列的控制命令
public func gotoXY(row: UInt16, col: UInt16): Unit
///< 移动光标到指定行和列的控制命令
public func gotoPosition(row: UInt16, col: UInt16): Unit
///< 清屏命令
public func clear(delSaved!: Bool = false): Unit
///< 光标后面文本擦除命令
public func clearAfter(): Unit
///< 光标前面文本擦除命令
public func clearBefore(): Unit
///< 文本行擦除命令
public func clearLine(): Unit
///< 光标左侧文本擦除命令
public func clearLeft(): Unit
///< 光标右侧文本擦除命令
public func clearRight(): Unit
```

### 宏

### 着色文本类(ColorText)
基于ansi转义序列生成器的文本输出控制，控制序列字符串与输出文本分离。若只改变文本，可以不重复设置控制序列。支持链式调用。

```cangjie
public class ColorText {
    private var prefix: String = ""
    //待输出的文本
    public var text: String = ""
    //构造器
    public init(v: String)
    //前、背景色设置
    public func color(f: TColor, b: TColor): ColorText
    //前、背景色设置
    public func color(f: Byte, b: Byte): ColorText
    //前、背景色设置
    public func color(f: (Byte, Byte, Byte), b: (Byte, Byte, Byte)): ColorText
    //前景色设置
    public func foreground(c: TColor): ColorText
    //前景色设置
    public func foreground(c: Byte): ColorText
    //前景色设置
    public func foreground(r: Byte, g: Byte, b: Byte): ColorText
    //背景色设置
    public func background(c: TColor): ColorText
    //背景色设置
    public func background(c: Byte): ColorText
    //背景色设置
    public func background(r: Byte, g: Byte, b: Byte): ColorText
    //样式设置
    public func styles(styleList: Array<TStyle>): ColorText
    //在给定位置打印文本
    public func printAt(row: UInt16, col: UInt16): Unit
    //在给定位置打印文本（右对齐）
    public func printRightAt(row: UInt16, col: UInt16): Unit
}
```

## 展示示例
### 嵌入控制序列方式

在需要控制输出文本的颜色和样式等时，使用Color、Style、Cursor等的实例生成控制序列，并组合入要控制的输出文本即可。

需要注意的是控制序列应该加在待控制文本的前面。

```canjjie
var x: String = "this is a text"

x = Color.fbColor(TColor.RED, TColor.WHITE) + x

x = "this" + Style.styles() + Color.foreground() + " is " + Color.background() + "a test"
```

### 命令方式