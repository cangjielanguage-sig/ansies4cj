/* 
Copyright (c) 2024 vchuoshen6
ansies4cj is licensed under Mulan PSL v2.
You can use this software according to the terms and conditions of the Mulan PSL v2.
THIS SOFTWARE IS PROVIDED ON AN "AS IS" BASIS, WITHOUT WARRANTIES OF ANY KIND, EITHER EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO NON-INFRINGEMENT, MERCHANTABILITY OR FIT FOR A PARTICULAR PURPOSE.
See the Mulan PSL v2 for more details.
*/

/**@file commands.cj
 * @brief 控制序列命令集
 * @package ansies.csi
 * @details 
 * @author vchuoshen6
 * @version 0.1.0
 * @date 2024.11.24
 * @copyright Copyright (C) 2024 by vchuoshen6.
 * @since 0.55.3
 */

package ansies.utils

import std.env
import std.collection.Set

import ansies.core.SGR
import ansies.core.AnsiColor
import ansies.core.AnsiStyle
import ansies.core.AnsiCleanModel
import ansies.helpers.Colorize
import ansies.helpers.Cursor
import ansies.helpers.Screen

///< 重置文本输出颜色和样式控制命令
public func reset(): Unit {
    env.getStdOut().write(Colorize.reset())
}

///< 默认文本输出颜色控制命令
public func setDefaultForeground(): Unit {
    env.getStdOut().write(Colorize.defaultForeground())
}

///< 文本输出前景色和背景色控制命令（3/4-bit颜色）
public func setAnsiColor(f: AnsiColor, b: AnsiColor): Unit {
    env.getStdOut().write(Colorize.fbColor(f, b))
}
public func setAnsiColor(f: String, b: String): Unit {
    env.getStdOut().write(Colorize.fbColor(f, b))
}


///< 文本输出前景色和背景色控制命令（8-bit颜色）
public func setAnsiColor(f: Byte, b: Byte): Unit {
    env.getStdOut().write(Colorize.fbColor(f, b))
}

///< 文本输出前景色和背景色控制命令（24-bit颜色）
public func setAnsiColor(f: (Byte, Byte, Byte), b: (Byte, Byte, Byte)): Unit {
    env.getStdOut().write(Colorize.fbColor(f, b))
}

///< 文本输出前景色控制命令（3/4-bit颜色）
public func setForeground(c: AnsiColor): Unit {
    env.getStdOut().write(Colorize.foreground(c))
}

///< 文本输出前景色控制命令（8-bit颜色）
public func setForeground(c: Byte): Unit {
    env.getStdOut().write(Colorize.foreground(c))
}

///< 文本输出前景色控制命令（24-bit颜色）
public func setForeground(R: Byte, G: Byte, B: Byte): Unit {
    env.getStdOut().write(Colorize.foreground(R, G, B))
}

///< 文本输出背景色控制命令（3/4-bit颜色）
public func setBackground(c: AnsiColor): Unit {
    env.getStdOut().write(Colorize.background(c))
}
public func setBackground(c: String): Unit {
    env.getStdOut().write(Colorize.background(c))
}

///< 文本输出背景色控制命令（8-bit颜色）
public func setBackground(c: Byte): Unit {
    env.getStdOut().write(Colorize.background(c))
}

///< 文本输出背景色控制命令（24-bit颜色）
public func setBackground(R: Byte, G: Byte, B: Byte): Unit {
    env.getStdOut().write(Colorize.background(R, G, B))
}

///< 文本输出样式控制命令
public func setStyles(ss: Array<AnsiStyle>): Unit {
    let x: Array<String> = ss.map({s => s.toEscapedCode(isSet: true).toString()})
    env.getStdOut().write(SGR(x))
}

///< 文本输出样式重置命令
public func unsetStyles(ss: Array<AnsiStyle>): Unit {
    let x: Array<String> = ss.map({s => s.toEscapedCode(isSet: false).toString()})
    env.getStdOut().write(SGR(x))
}

///< 光标重置控制命令
public func resetCursor(): Unit {
    env.getStdOut().write(Cursor.reset())
}

///< 开启光标显示控制命令
public func showCursor(): Unit {
    env.getStdOut().write(Cursor.show())
}

///< 光标隐藏控制命令
public func hideCursor(): Unit {
    env.getStdOut().write(Cursor.hide())
}

///< 上移光标N行的控制命令
public func moveUp(lines: UInt16): Unit {
    env.getStdOut().write(Cursor.up(Int64(lines)))
}

///< 下移光标N行的控制命令
public func moveDown(lines: UInt16): Unit {
    env.getStdOut().write(Cursor.down(Int64(lines)))
}

///< 前移光标N位的控制命令
public func moveForward(count: UInt16): Unit {
    env.getStdOut().write(Cursor.forward(Int64(count)))
}

///< 后移光标N位的控制命令
public func moveBack(count: UInt16): Unit {
    env.getStdOut().write(Cursor.back(Int64(count)))
}

///< 下移N行且到行首的控制命令
public func gotoNextLines(count: UInt16): Unit {
    env.getStdOut().write(Cursor.next(Int64(count)))
}

///< 上移N行且到行首的控制命令
public func gotoPrevLines(count: UInt16): Unit {
    env.getStdOut().write(Cursor.previous(Int64(count)))
}

///< 移动光标到指定列的控制命令
public func gotoColumen(col: UInt16): Unit {
    env.getStdOut().write(Cursor.toCol(Int64(col)))
}

///< 移动光标到指定行和列的控制命令
public func gotoXY(row: UInt16, col: UInt16): Unit {
    env.getStdOut().write(Cursor.to(Int64(row), Int64(col)))
}

///< 移动光标到指定行和列的控制命令
public func gotoPosition(row: UInt16, col: UInt16): Unit {
    env.getStdOut().write(Cursor.goto(Int64(row), Int64(col)))
}

///< 清屏命令
public func clear(delSaved!: Bool = false): Unit {
    if (delSaved) {
        env.getStdOut().write(Screen.clear(AnsiCleanModel.ALL))
    } else {
        env.getStdOut().write(Screen.clear(AnsiCleanModel.ENTIRE))
    }
}

///< 光标后面文本擦除命令
public func clearAfter(): Unit {
    env.getStdOut().write(Screen.clear(AnsiCleanModel.TOEND))
}

///< 光标前面文本擦除命令
public func clearBefore(): Unit {
    env.getStdOut().write(Screen.clear(AnsiCleanModel.TOBEGIN))
}

///< 文本行擦除命令
public func clearLine(): Unit {
    env.getStdOut().write(Screen.clearLine(AnsiCleanModel.ENTIRE))
}

///< 光标左侧文本擦除命令
public func clearLeft(): Unit {
    env.getStdOut().write(Screen.clearLine(AnsiCleanModel.TOBEGIN))
}

///< 光标右侧文本擦除命令
public func clearRight(): Unit {
    env.getStdOut().write(Screen.clearLine(AnsiCleanModel.TOEND))
}