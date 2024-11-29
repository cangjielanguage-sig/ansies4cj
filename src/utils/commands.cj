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

import ansies.csi.TColor
import ansies.csi.Color
import ansies.csi.TStyle
import ansies.csi.Style
import ansies.csi.Cursor
import ansies.csi.Screen
import ansies.csi.TCleanModel

///< 重置文本输出颜色控制命令
public func resetCorlor(): Unit {
    print(Color.reset())
}

///< 默认文本输出颜色控制命令
public func setDefaultColor(): Unit {
    print(Color.default())
}

///< 文本输出前景色和背景色控制命令（3/4-bit颜色）
public func setColor(f: TColor, b: TColor): Unit {
    print(Color.fbColor(f, b))
}

///< 文本输出前景色和背景色控制命令（8-bit颜色）
public func setColor(f: Byte, b: Byte): Unit {
    print(Color.foreground(f) + Color.background(b))
}

///< 文本输出前景色和背景色控制命令（24-bit颜色）
public func setColor(f: (Byte, Byte, Byte), b: (Byte, Byte, Byte)): Unit {
    print(Color.foreground(f[0], f[1], f[2]) + Color.background(b[0], b[1], b[2]))
}

///< 文本输出前景色控制命令（3/4-bit颜色）
public func setForeground(c: TColor): Unit {
    print(Color.foreground(c))
}

///< 文本输出前景色控制命令（8-bit颜色）
public func setForeground(c: Byte): Unit {
    print(Color.foreground(c))
}

///< 文本输出前景色控制命令（24-bit颜色）
public func setForeground(R: Byte, G: Byte, B: Byte): Unit {
    print(Color.foreground(R, G, B))
}

///< 文本输出背景色控制命令（3/4-bit颜色）
public func setBackground(c: TColor): Unit {
    print(Color.background(c))
}

///< 文本输出背景色控制命令（8-bit颜色）
public func setBackground(c: Byte): Unit {
    print(Color.background(c))
}

///< 文本输出背景色控制命令（24-bit颜色）
public func setBackground(R: Byte, G: Byte, B: Byte): Unit {
    print(Color.background(R, G, B))
}

///< 文本输出样式控制命令
public func setStyles(ss: Array<TStyle>): Unit {
    print(Style.styles(ss))
}

///< 文本输出样式重置命令
public func unsetStyles(ss: Array<TStyle>): Unit {
    print(Style.unstyles(ss))
}

///< 光标重置控制命令
public func resetCursor(): Unit {
    print(Cursor.reset())
}

///< 开启光标显示控制命令
public func showCursor(): Unit {
    print(Cursor.show())
}

///< 光标隐藏控制命令
public func hideCursor(): Unit {
    print(Cursor.hide())
}

///< 上移光标N行的控制命令
public func moveUp(lines: UInt16): Unit {
    print(Cursor.up(lines))
}

///< 下移光标N行的控制命令
public func moveDown(lines: UInt16): Unit {
    print(Cursor.up(lines))
}

///< 前移光标N位的控制命令
public func moveForward(count: UInt16): Unit {
    print(Cursor.up(count))
}

///< 后移光标N位的控制命令
public func moveBack(count: UInt16): Unit {
    print(Cursor.up(count))
}

///< 下移N行且到行首的控制命令
public func gotoNextLines(count: UInt16): Unit {
    print(Cursor.nextLines(count))
}

///< 上移N行且到行首的控制命令
public func gotoPrevLines(count: UInt16): Unit {
    print(Cursor.previousLines(count))
}

///< 移动光标到指定列的控制命令
public func gotoColumen(col: UInt16): Unit {
    print(Cursor.horizontalAbsolute(col))
}

///< 移动光标到指定行和列的控制命令
public func gotoXY(row: UInt16, col: UInt16): Unit {
    print(Cursor.position(row, col))
}

///< 移动光标到指定行和列的控制命令
public func gotoPosition(row: UInt16, col: UInt16): Unit {
    print(Cursor.horizontalVerticalPosition(row, col))
}

///< 清屏命令
public func clear(delSaved!: Bool = false): Unit {
    if (delSaved) {
        print(Screen.clear(TCleanModel.ALL))
    } else {
        print(Screen.clear(TCleanModel.ENTIRE))
    }
}

///< 光标后面文本擦除命令
public func clearAfter(): Unit {
    print(Screen.clear(TCleanModel.TOEND))
}

///< 光标前面文本擦除命令
public func clearBefore(): Unit {
    print(Screen.clear(TCleanModel.TOBEGIN))
}

///< 文本行擦除命令
public func clearLine(): Unit {
    print(Screen.clearLine(TCleanModel.ENTIRE))
}

///< 光标左侧文本擦除命令
public func clearLeft(): Unit {
    print(Screen.clearLine(TCleanModel.TOBEGIN))
}

///< 光标右侧文本擦除命令
public func clearRight(): Unit {
    print(Screen.clearLine(TCleanModel.TOEND))
}