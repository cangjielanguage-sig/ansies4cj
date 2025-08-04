/* 
Copyright (c) 2024 vchuoshen6
ansies4cj is licensed under Mulan PSL v2.
You can use this software according to the terms and conditions of the Mulan PSL v2.
You may obtain a copy of Mulan PSL v2 at:
         http://license.coscl.org.cn/MulanPSL2
THIS SOFTWARE IS PROVIDED ON AN "AS IS" BASIS, WITHOUT WARRANTIES OF ANY KIND, EITHER EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO NON-INFRINGEMENT, MERCHANTABILITY OR FIT FOR A PARTICULAR PURPOSE.
See the Mulan PSL v2 for more details.
*/

/**@file commands.cj
 * @brief 控制序列命令集
 * @package ansies.csi
 * @details 
 * @author vchuoshen6(vchuoshen6@163.com)
 * @version 0.1.0
 * @date 2024.11.24
 * @copyright Copyright (C) 2024 by vchuoshen6.
 * @since 0.55.3
 */

package ansies.utils

import std.env
import std.collection.Set

import ansies.core.*
import ansies.csi.TColor
import ansies.csi.Color
import ansies.csi.TStyle
import ansies.csi.Style
import ansies.csi.Cursor
import ansies.csi.Screen
import ansies.csi.TCleanModel

///< 重置文本输出颜色控制命令
public func resetCorlor(): Unit {
    env.getStdOut().write(Color.reset())
}

///< 默认文本输出颜色控制命令
public func setDefaultColor(): Unit {
    env.getStdOut().write(Color.default())
}

///< 文本输出前景色和背景色控制命令（3/4-bit颜色）
public func setColor(f: TColor, b: TColor): Unit {
    env.getStdOut().write(Color.fbColor(f, b))
}
public func setColor(f: ColorName, b: ColorName): Unit {
    env.getStdOut().write(Color.fbColor(f, b))
}


///< 文本输出前景色和背景色控制命令（8-bit颜色）
public func setColor(f: Byte, b: Byte): Unit {
    env.getStdOut().write(Color.fbColor(f, b))
}

///< 文本输出前景色和背景色控制命令（24-bit颜色）
public func setColor(f: (Byte, Byte, Byte), b: (Byte, Byte, Byte)): Unit {
    env.getStdOut().write(Color.fbColor(f, b))
}

///< 文本输出前景色控制命令（3/4-bit颜色）
public func setForeground(c: TColor): Unit {
    env.getStdOut().write(Color.foreground(c))
}

///< 文本输出前景色控制命令（8-bit颜色）
public func setForeground(c: Byte): Unit {
    env.getStdOut().write(Color.foreground(c))
}

///< 文本输出前景色控制命令（24-bit颜色）
public func setForeground(R: Byte, G: Byte, B: Byte): Unit {
    env.getStdOut().write(Color.foreground(R, G, B))
}

///< 文本输出背景色控制命令（3/4-bit颜色）
public func setBackground(c: TColor): Unit {
    env.getStdOut().write(Color.background(c))
}
public func setBackground(c: ColorName): Unit {
    env.getStdOut().write(Color.background(c))
}

///< 文本输出背景色控制命令（8-bit颜色）
public func setBackground(c: Byte): Unit {
    env.getStdOut().write(Color.background(c))
}

///< 文本输出背景色控制命令（24-bit颜色）
public func setBackground(R: Byte, G: Byte, B: Byte): Unit {
    env.getStdOut().write(Color.background(R, G, B))
}

///< 文本输出样式控制命令
public func setStyles(ss: Array<TStyle>): Unit {
    env.getStdOut().write(Style.styles(ss))
}
public func setStyles(ss: Set<Modifier>): Unit {
    env.getStdOut().write(Style.set(ss))
}

///< 文本输出样式重置命令
public func unsetStyles(ss: Array<TStyle>): Unit {
    env.getStdOut().write(Style.unstyles(ss))
}
public func unsetStyles(ss: Set<Modifier>): Unit {
    env.getStdOut().write(Style.unset(ss))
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
        env.getStdOut().write(Screen.clear(CleanModel.ALL))
    } else {
        env.getStdOut().write(Screen.clear(CleanModel.ENTIRE))
    }
}

///< 光标后面文本擦除命令
public func clearAfter(): Unit {
    env.getStdOut().write(Screen.clear(CleanModel.TOEND))
}

///< 光标前面文本擦除命令
public func clearBefore(): Unit {
    env.getStdOut().write(Screen.clear(CleanModel.TOBEGIN))
}

///< 文本行擦除命令
public func clearLine(): Unit {
    env.getStdOut().write(Screen.clearLine(CleanModel.ENTIRE))
}

///< 光标左侧文本擦除命令
public func clearLeft(): Unit {
    env.getStdOut().write(Screen.clearLine(CleanModel.TOBEGIN))
}

///< 光标右侧文本擦除命令
public func clearRight(): Unit {
    env.getStdOut().write(Screen.clearLine(CleanModel.TOEND))
}