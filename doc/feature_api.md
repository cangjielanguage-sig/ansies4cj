[toc]

# ansies.csi
## 功能介绍
提供ANSI转义序列生成功能。
## 枚举
### enum TColor
```cangjie
public enum TColor <: ToString & Parsable<TColor> {
      BLACK						///< 黑色
    I RED						///< 红色
    | GREEN					    ///< 绿色
    | YELLOW					///< 黄色
    | BLUE						///< 蓝色
    | MAGENTA				    ///< 品红、桃红
    | CYAN						///< 青色
    | WHITE					    ///< 白色
    | BRIGHTBLACK				///< 亮黑色
    | BRIGHTRED					///< 亮红色
    | BRIGHTGREEN				///< 亮绿色
    | BRIGHTYELLOW			    ///< 亮黄色
    | BRIGHTBLUE			    ///< 亮蓝色
    | BRIGHTMAGENTA				///< 亮品红、桃红
    | BRIGHTCYAN				///< 亮青色
    | BRIGHTWHITE				///< 亮白色
}
```
__功能__：8/16色颜色的符号化表示。
#### 父类型
```ToString``` ```Parsable```

#### func toString
```cangjie
public func toString(): String
```

__功能__：8/16色颜色对应的符号名称字符串。

__返回值__：
- String - 8/16色颜色对应的符号名称字符串。

#### func parse
```cangjie
public static func parse(v: String): TColor
```

__功能__：从字符串中解析 TColor 类型。

__参数__：
- v: String - 待解析的字符串。

__返回值__：
- TColor - 转换后的 TColor 实例

__异常__：
- IllegalArgumentException - 当字符串包含无效字符等导致转换失败时，抛出异常。

#### func tryParse
```cangjie
public static func parse(v: String): Option<TColor>
```

__功能__：从字符串中解析 TColor 类型。

__参数__：
- v: String - 待解析的字符串。

__返回值__：
- Option<TColor> - 转换后的 Option<TColor> 值，转换失败返回 Option<TColor>.None。

#### func toForeground
```cangjie
public func toForeground(): String
```

__功能__：获取颜色对应的前景色编码。

__返回值__：
- String - 颜色对应的前景色编码。

#### func toBackground
```cangjie
public func toBackground(): String
```

__功能__：获取颜色对应的背景色编码。

__返回值__：
- String - 颜色对应的背景色编码。

### enum TStyle
```cangjie
public enum TStyle <: ToString & Parsable<TColor> {
      BOLD			 ///< 粗体
    | BLUR			 ///< 模糊
    | ITALIC		 ///< 斜体
    | UNDERLINE		 ///< 下划线
    | BLINK			 ///< 闪烁
    | INVERSE		 ///< 逆转
    | INVISIBLE		 ///< 隐显
    | DELETELINE 	 ///< 删除线
}
```
__功能__：输出文本样式的符号化表示。
#### 父类型
```ToString``` ```Parsable```

#### func toString
```cangjie
public func toString(): String
```

__功能__：样式对应的符号名称字符串。

__返回值__：
- String - 样式对应的符号名称字符串。

#### func parse
```cangjie
public static func parse(v: String): TStyle
```

__功能__：从字符串中解析 TStyle 类型。

__参数__：
- v: String - 待解析的字符串。

__返回值__：
- TStyle - 转换后的 TStyle 实例。

__异常__：
- IllegalArgumentException - 当字符串包含无效字符等导致转换失败时，抛出异常。

#### func tryParse
```cangjie
public static func tryParse(v: String): Option<TStyle>
```

__功能__：从字符串中解析 TStyle 类型。

__参数__：
- v: String - 待解析的字符串。

__返回值__：
- Option<TStyle> - 转换后的 Option<TStyle> 值，转换失败返回 Option<TStyle>.None。

#### func toSetCode
```cangjie
public func toSetCode(): String
```

__功能__：获取样式对应的设置码。

__返回值__：
- String - 样式对应的设置码。

#### func toUnsetCode
```cangjie
public func toUnsetCode(): String
```
  
__功能__：获取样式对应的重置码。

__返回值__：
- String - 样式对应的重置码。

### enum TCleanModel
```cangjie
public enum TCleanModel <: ToString & Parsable<CleanModel> & Equatable<TCleanModel> {
    TOEND   |   ///< 到尾部
    TOBEGIN |   ///< 到头部
    ENTIRE  |   ///< 完整
    ALL         ///< 所有
}
```
__功能__：定义擦除模式。
#### 父类型
```ToString``` ```Parsable``` ```Equatable```

#### func toString
```cangjie
public func toString(): String
```

__功能__：获取擦除模式名称字符串。

__返回值__：
- String - 擦除模式对应的名称字符串。

#### func parse
```cangjie
public static func parse(v: String): TCleanModel
```

__功能__：从字符串中解析 TCleanModel 类型。

__参数__：
- v: String - 待解析的字符串。

__返回值__：
- TStyle - 转换后的 TCleanModel 实例。

__异常__：
- IllegalArgumentException - 当字符串包含无效字符等导致转换失败时，抛出异常。

#### func tryParse
```cangjie
public static func tryParse(v: String): Option<TCleanModel>
```

__功能__：从字符串中解析 TCleanModel 类型。

__参数__：
- v: String - 待解析的字符串。

__返回值__：
- Option<TCleanModel> - 转换后的 Option<TCleanModel> 值，转换失败返回 Option<TCleanModel>.None。

#### func toSetCode
```cangjie
public func toSetCode(): String
```

__功能__：获取擦除模式对应的设置码。

__返回值__：
- String - 擦除模式对应的设置码。

#### func toUnsetCode
```cangjie
public func toUnsetCode(): String
```
  
__功能__：获取擦除模式对应的重置码。

__返回值__：
- String - 擦除模式对应的重置码。

## 类

### class Color
```cangjie
public class Color {
}
```
__功能__：
提供一系列静态方法用于颜色控制序列的生成功能。

#### static func default
```cangjie
public static func default(): String
```

__功能__：生成默认输出文本颜色设置控制序列。

__返回值__：
- String - 默认输出文本颜色设置控制序列。

#### static func reset
```cangjie
public static func reset(): String
```

__功能__：生成输出文本颜色重置控制序列。

__返回值__：
- String - 输出文本颜色重置控制序列。

#### static func foreground
```cangjie
public static func foreground(color: TColor): String
```

__功能__：生成8/16色前景色控制序列。

__参数__：
- color: TColor - 要设置的前景色。

__返回值__：
- String - 8/16色前景色设置控制序列。

#### static func foreground
```cangjie
public static func foreground(color: Byte): String
```

__功能__：生成256色前景色控制序列。

__参数__：
- color: Byte - 要设置的前景色。

__返回值__：
- String - 256色前景色设置控制序列。

#### static func foreground
```cangjie
public static func foreground(R: Byte, G: Byte, B: Byte): String
```

__功能__：生成24b真彩前景色控制序列。

__参数__：
- R: Byte - 要设置的前景色的红色分量。
- G: Byte - 要设置的前景色的绿色分量。
- B: Byte - 要设置的前景色的蓝色分量。

__返回值__：
- String - 24b真彩前景色控制序列。

#### static func background
```cangjie
public static func foreground(color: TColor): String
```

__功能__：生成8/16色背景色控制序列。

__参数__：
- color: TColor - 要设置的背景色。

__返回值__：
- String - 8/16色背景色设置控制序列。

#### static func background
```cangjjie
public static func foreground(color: Byte): String
```

__功能__：生成256色背景色控制序列。

__参数__：
- color: Byte - 要设置的背景色。

__返回值__：
- String - 256色背景色设置控制序列。

#### static func background
```cangjie
public static func foreground(R: Byte, G: Byte, B: Byte): String
```

__功能__：生成24b真彩背景色控制序列。

__参数__：
- R: Byte - 要设置的背景色的红色分量。
- G: Byte - 要设置的背景色的绿色分量。
- B: Byte - 要设置的背景色的蓝色分量。

__返回值__：
- String - 24b真彩背景色控制序列。

#### static func fbColor
```cangjie
public static func fbColor(f: TColor, b: TColor): String
```

__功能__：生成前、背景色设置控制序列。

__参数__：
- f: TColor - 要设置的前景色。
- b: TColor - 要设置的背景色。

__返回值__：
- String - 前、背景色设置控制序列。

### class Style
```cangjie
public class Style {
}
```
__功能__：提供一系列静态方法用于生成来控制终端文本控制的ANSI 转义序列。

#### static func styles
```cangjie
public static func styles(ss: Array<TStyle>): String
```
__功能__：生成样式设置控制序列。用于设定输出文本的样式，可以同时应用多个样式效果。

__参数__：
- ss: Array<TStyle> - 包含要应用的样式列表

__返回值__：
- String - 用于设置文本样式的ANSI 转义序列字符串

#### static func unstyles
```cangjie
public static func unstyles(ss: Array<TStyle>): String
```
__功能__：生成样式重置控制序列。用于重置之前设置的文本样式，将指定的样式效果恢复到默认状态。

__参数__：
- ss: Array<TStyle> - 包含要重置的样式列表

__返回值__：
- String - 用于重置文本样式的ANSI 转义序列字符串

### class Cursor
```cangjie
public class Cursor {
}
```
__功能__：提供一系列静态方法用于生成ANSI转义序列来控制终端中的文本光标位置和可见性。

#### static func reset
```cangjie
public static func reset()
```
__功能__：重置光标位置到初始位置（通常是屏幕左上角）。

__返回值__：
- String - 返回重置光标位置的ANSI转义序列。

#### static func show
```cangjie
public static func show()
```
__功能__：显示文本光标。

__返回值__：  
- String - 返回显示光标的ANSI转义序列。

#### static func hide
```cangjie
public static func hide()
```
__功能__：隐藏文本光标。

__返回值__：   
- String - 返回隐藏光标的ANSI转义序列。

#### static func up
```cangjie
public static func up(offset: UInt16)
```
__功能__：将光标向上移动指定的行数。

__参数__： 
- offset - UInt16 - 向上移动的行数。

__返回值__：  
- String - 返回向上移动光标的ANSI转义序列。

#### static func down
```cangjie
public static func down(offset: UInt16)
```
__功能__：将光标向下移动指定的行数。

__参数__：  
- offset - UInt16 - 向下移动的行数。

__返回值__：  
- String - 返回向下移动光标的ANSI转义序列。

#### static func forward
```cangjie
public static func forward(offset: UInt16)
```
__功能__：将光标向右（前）移动指定的列数。

__参数__：  
- offset: UInt16 - 向右移动的列数。

__返回值__：   
- String - 返回向右移动光标的ANSI转义序列。

#### static func back
```cangjie
public static func back(offset: UInt16)
```
__功能__：将光标向左（后）移动指定的列数。

__参数__：  
- offset: UInt16 - 向左移动的列数。

__返回值__：   
- String - 返回向左移动光标的ANSI转义序列。

#### static func nextLines
```cangjie
public static func nextLines(count: UInt16)
```
__功能__：将光标向下移动指定的行数，并将其置于行首。

__参数__： 
- count: UInt16 - 向下移动的行数。

__返回值__：   
- String - 返回向下移动并置于行首的ANSI转义序列。

#### static func previousLines
```cangjie
public static func previousLines(count: UInt16)
```
__功能__：将光标向上移动指定的行数，并将其置于行首。

__参数__：
- count: UInt16 - 向上移动的行数。

__返回值__： 
- String - 返回向上移动并置于行首的ANSI转义序列。

#### static func horizontalAbsolute
```cangjie
public static func horizontalAbsolute(col: UInt16)
```
__功能__：将光标移动到当前行的指定列位置。

__参数__：
- col: UInt16 - 目标列号（从1开始）。

__返回值__：   
- String - 返回移动到指定列的ANSI转义序列。

#### static func position
```cangjie
public static func position(row: UInt16, col: UInt16)
```
__功能__：将光标移动到指定的行列位置。

__参数__：
- row: UInt16 - 目标行号（从1开始）。
- col: UInt16 - 目标列号（从1开始）。

__返回值__：   
- String: 返回移动到指定位置的ANSI转义序列。

#### static func horizontalVerticalPosition
```cangjie
public static func horizontalVerticalPosition(row: UInt16, col: UInt16)
```
__功能__：功能与 `position` 函数相同，将光标移动到指定的行列位置。

__参数__：
- row: UInt16 - 目标行号（从1开始）。
- col: UInt16 - 目标列号（从1开始）。

__返回值__：   
- String - 返回移动到指定位置的ANSI转义序列。

### class Screen
```cangjie
public class Screen {
}
```
__功能__：提供一系列静态方法，用于生成制终端屏幕擦除操作的 ANSI 转义序列。

#### static func clear
```cangjie
public static func clear(model: CleanModel): String
```
__功能__：擦除屏幕区域。

__参数__：
- model: TCleanModel - 擦除模式
  - TOEND - 擦除光标到屏幕末端的所有文本
  - TOBEGIN - 擦除光标到屏幕始端的所有文本
  - ENTIRE - 擦除整个屏幕的所有文本
  - ALL - 擦除整个屏幕的所有文本，并清除回滚缓冲区中的所有内容

__返回值__：
- 屏幕擦除 ANSI 转义序列字符串

#### static func clearLine
```cangjie
public static func clearLine(model: CleanModel): String
```
__功能__：擦除光标所在行的区域。

__参数__：
- model: TCleanModel - 擦除模式
  - TOEND - 擦除光标到屏幕末端的所有文本
  - TOBEGIN - 擦除光标到屏幕始端的所有文本
  - ENTIRE - 擦除整个屏幕的所有文本
  - ALL - 擦除整个屏幕的所有文本，并清除回滚缓冲区中的所有内容

__返回值__：
- 文本行擦除 ANSI 转义序列字符串

#### static func scrollUp
```cangjie
public static func scrollUp(count: UInt16): String
```
__功能__：向上滚动屏幕。

__参数__：
- count - 上滚行数

__返回值__：
- 上滚屏幕的 ANSI 转义序列字符串

#### static func scrollDown(count: UInt16): String
```cangjie
public static func scrollDown(count: UInt16): String
```
__功能__：向下滚动屏幕。

__参数__：
- count - 下滚行数

__返回值__：
- 下滚屏幕的ANSI 转义序列字符串

# ansies.utils
## commands
__功能__：提供一系列用于控制终端文本输出的 ANSI 控制序列命令函数，包括颜色控制、样式设置、光标操作和屏幕清理等功能。

__注__：参数说明请参考序列生成部分

### 颜色控制命令

#### 颜色重置与默认值
- resetColor(): 重置文本输出颜色
- setDefaultColor(): 设置默认文本颜色

#### 前景色和背景色设置
1. setColor - 支持三种颜色模式：
   ```cangjie
   setColor(f: TColor, b: TColor)           // 3/4-bit 颜色
   setColor(f: Byte, b: Byte)               // 8-bit 颜色
   setColor(f: (Byte,Byte,Byte), b: (Byte,Byte,Byte)) // 24-bit RGB颜色
   ```

2. 前景色设置
   ```cangjie
   setForeground(c: TColor)                 // 3/4-bit 颜色
   setForeground(c: Byte)                   // 8-bit 颜色
   setForeground(R: Byte, G: Byte, B: Byte) // 24-bit RGB颜色
   ```

3. 背景色设置
   ```cangjie
   setBackground(c: TColor)                 // 3/4-bit 颜色
   setBackground(c: Byte)                   // 8-bit 颜色
   setBackground(R: Byte, G: Byte, B: Byte) // 24-bit RGB颜色
   ```

### 文本样式命令
- setStyles(ss: Array<TStyle>): 设置文本样式
- unsetStyles(ss: Array<TStyle>): 取消文本样式

### 光标控制命令

#### 基本光标操作
- resetCursor(): 重置光标位置
- showCursor(): 显示光标
- hideCursor(): 隐藏光标

#### 光标移动
- moveUp(lines: UInt16): 上移光标
- moveDown(lines: UInt16): 下移光标
- moveForward(count: UInt16): 向前移动光标
- moveBack(count: UInt16): 向后移动光标

#### 光标定位
- gotoNextLines(count: UInt16): 下移并回到行首
- gotoPrevLines(count: UInt16): 上移并回到行首
- gotoColumen(col: UInt16): 移动到指定列
- gotoXY(row: UInt16, col: UInt16): 移动到指定位置
- gotoPosition(row: UInt16, col: UInt16): 移动到指定位置（替代方法）

### 屏幕清理命令

#### 全屏操作
- clear(delSaved: Bool = false): 清屏
  - delSaved - 是否同时清除已保存的屏幕内容

#### 部分清理
- clearAfter(): 清除光标后内容
- clearBefore(): 清除光标前内容
- clearLine(): 清除整行
- clearLeft(): 清除光标左侧
- clearRight(): 清除光标右侧

## class ColorText
```cangjie
public class ColorText {
    private var prefix: String = ""
    public var text: String = ""
}
```
__功能__： 一个基于 ANSI 转义序列实现的用于控制终端文本输出的工具类，提供了颜色、样式设置以及在指定位置打印文本的功能和链式调用支持。

### text
待输出的文本。

### 构造函数
```cangjie
public init(text: String)
```
__功能__：创建一个 ColorText 实例。

__参数__：
- text: String - 待输出的文本。

### func color
```cangjie
public func color(f: TColor, b: TColor): ColorText
```
__功能__：设置文本的前景色和背景色(使用 3/4-bit 颜色)。

__参数__：
- f:  TColor - 前景色
- b: TColor - 背景色

__返回值__：
-  ColorText - 调用方法的 ColorText 实例

### func color
```cangjie
public func color(f: Byte, b: Byte): ColorText
```
__功能__：设置文本的前景色和背景色(256色模式)。

__参数__：
- f:  Byte - 前景色
- b: Byte - 背景色

__返回值__：
-  ColorText - 调用方法的 ColorText 实例

### func color
```cangjie
public func color(f: (Byte, Byte, Byte), b: (Byte, Byte, Byte)): ColorText
```
__功能__：设置文本的前景色和背景色(24-bit RGB 真彩色模式)。

__参数__：
- f:  (Byte, Byte, Byte) - 前景色的RGB分量
- b: (Byte, Byte, Byte)  - 背景色的RGB分量

__返回值__：
-  ColorText - 调用方法的 ColorText 实例

### func foreground
```cangjie
public func foreground(c: TColor): ColorText
```

__功能__：设置文本前景色(3/4-bit 颜色)。

__参数__：
- c: TColor - 前景色

__返回值__：
-  ColorText - 调用方法的 ColorText 实例

### func foreground
```cangjie
public func foreground(c: Byte): ColorText
```

__功能__：设置文本前景色(256色模式)。

__参数__：
- c: Byte - 前景色

__返回值__：
-  ColorText - 调用方法的 ColorText 实例

### func foreground
```cangjie
public func foreground(r: Byte, g: Byte, b: Byte): ColorText
```
__功能__：设置文本前景色(24-bit RGB 真彩色)。

__参数__：
- r: Byte - 红色分量
- g: Byte - 绿色分量
- b: Byte - 蓝色分量

__返回值__：
-  ColorText - 调用方法的 ColorText 实例

### func background
```cangjie
public func background(c: TColor): ColorText
```

__功能__：设置文本背景色(3/4-bit 颜色)。

__参数__：
- c: TColor - 背景色

__返回值__：
-  ColorText - 调用方法的 ColorText 实例

### func background
```cangjie
public func background(c: Byte): ColorText
```

__功能__：设置文本背景色(256色模式)。

__参数__：
- c: Byte - 背景色

__返回值__：
-  ColorText - 调用方法的 ColorText 实例

### func background
```cangjie
public func background(r: Byte, g: Byte, b: Byte): ColorText
```
__功能__：设置文本背景色(24-bit RGB 真彩色)。

__参数__：
- r: Byte - 红色分量
- g: Byte - 绿色分量
- b: Byte - 蓝色分量

__返回值__：
-  ColorText - 调用方法的 ColorText 实例

### func styles
```cangjie
public func styles(styleList: Array<TStyle>): ColorText
```
__功能__：设置文本样式。

__参数__：
- styleList: Array<TStyle> 样式列表

__返回值__：
-  ColorText - 调用方法的 ColorText 实例

### func printAt
```cangjie
public func printAt(row: UInt16, col: UInt16): Unit
```
__功能__：在指定位置打印文本。

__参数__：
- row: UInt16 - 行号
- col: UInt16 - 列号

### printRightAt(row: UInt16, col: UInt16): Unit
```cangjie
public func printAt(row: UInt16, col: UInt16): Unit
```
__功能__：在指定位置右对齐打印文本。

__参数__：
- row: UInt16 - 行号
- col: UInt16 - 列号

## 宏
**注**：尚未完全测试

### @color
__功能__：前、背景颜色设置。

__参数__：
以逗号分隔的颜色对，第一个为前景色，第二个为背景色，支持8/16、256和24位真彩三种模式

### @foreground
__功能__：前颜色设置。

__参数__：
前景色，支持8/16、256和24位真彩三种模式

### @background
__功能__：背景颜色设置。

__参数__：
背景色，支持8/16、256和24位真彩三种模式

### @styles
__功能__：样式设置。

__参数__：
样式列表

### @unstyles
__功能__：样式重置。

__参数__：
样式列表。

### @gotoxy
__功能__：光标定位。

__参数__：
第一个为行号，第二个为列号。

### @scrollDown
__功能__：下滚屏幕。

__参数__：
滚动的行数。

### @scrollUp
__功能__：上滚屏幕。

__参数__：
滚动的行数。

### @resetAll
__功能__：重置所有设置。

### @clearScreen
__功能__：清屏。
