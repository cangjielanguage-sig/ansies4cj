/* 
Copyright (c) 2024 vchuoshen6
ansies4cj is licensed under Mulan PSL v2.
You can use this software according to the terms and conditions of the Mulan PSL v2.
You may obtain a copy of Mulan PSL v2 at:
        http://license.coscl.org.cn/MulanPSL2
THIS SOFTWARE IS PROVIDED ON AN "AS IS" BASIS, WITHOUT WARRANTIES OF ANY KIND, EITHER EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO NON-INFRINGEMENT, MERCHANTABILITY OR FIT FOR A PARTICULAR PURPOSE.
See the Mulan PSL v2 for more details.
*/
/**@file tstyle.cj
 * @package ansies.csi
 * @brief 颜色枚举类型定义
 * @details 
 * @author vchuoshen6(vchuoshen6@163.com)
 * @version 0.1.0
 * @date 2024.11.24
 * @copyright Copyright (C) 2024 by vchuoshen6.
 * @since 0.55.3
 */

macro package ansies.macros

import std.ast.Tokens
import std.ast.*
import std.convert.Parsable
import std.unicode.UnicodeStringExtension

import ansies.csi.Color
import ansies.csi.TColor
import ansies.csi.TStyle
import ansies.csi.Style
import ansies.csi.Cursor
import ansies.csi.Screen
import ansies.csi.TCleanModel

/**@fn tryParse
 * @brief 3Byte数据的元组类型解析
 *
 * @details 将字符串解析为由3个Byte数据构成的元组
 *
 * @param 字符串
 * @return 包含3个Byte数据的元组
 * @throws 参数类型或参数个数不匹配
 */
func tryParse(v: String): ?(Byte, Byte, Byte) {
    let v1 = v[1 .. (v.size - 1)].split(",")
    if (v1.size != 3) {
        throw IllegalArgumentException("参数个数不匹配！")
    }
    if (let Some(r) <- Byte.tryParse(v1[0].trim())) {
        if (let Some(g) <- Byte.tryParse(v1[1].trim())) {
            if (let Some(b) <- Byte.tryParse(v1[2].trim())) {
                return (r, g, b)
            }
        }
    }
    throw IllegalArgumentException("参数类型不匹配！")
}

/**@macro color
 * @brief 颜色设置宏
 *
 * @details 以给定颜色对设置输出文本的前景色和背景色
 *
 * @param 标识符序列
 * @return 输出文本颜色控制命令
 * @throws 参数个数或参数类型不匹配
 * @note 支持TColor表示的3/4-bit颜色、Byte表示的256色、元组表示的真彩颜色
 */
public macro color(input: Tokens): Tokens {
    let inputStr = input.toString().trim()
    var colors: Array<String>
    if (inputStr.startsWith("(")) {
        colors = Array<String>(2, repeat: "")
        var idx = 0
        while (idx < inputStr.size) {
            if (Rune(inputStr[idx]) == r')') {
                colors[0] = inputStr[0 .. (idx + 1)]
                break;
            }
            idx ++
        }
        while (idx < inputStr.size) {
            if (Rune(inputStr[idx]) == r'(') {
                colors[1] = inputStr[idx .. inputStr.size]
                break;
            }
            idx ++
        }
    } else {
        colors = inputStr.split(",", removeEmpty: true)
    }

    if (colors.size != 2) {
        throw IllegalArgumentException("需要两个参数！")
    }

    if (let Some(fg) <- TColor.tryParse(colors[0].trim())) {
        if (let Some(bg) <- TColor.tryParse(colors[1].trim())) {
            return quote(
                print( $(Color.fbColor(fg, bg)) )
            )
        }
    }

    if (let Some(fg) <- Byte.tryParse(colors[0].trim())) {
        if (let Some(bg) <- Byte.tryParse(colors[1].trim())) {           
            return quote(
                print( $(Color.foreground(fg) + Color.background(bg)) )
            )
        }
    }

    if (let Some(fg) <- tryParse(colors[0].trim())) {
        if (let Some(bg) <- tryParse(colors[1].trim())) {           
            return quote(
                print( $(Color.foreground(fg[0], fg[1], fg[2]) + Color.background(bg[0], bg[1], bg[2])) )
            )
        }
    }

    throw IllegalArgumentException("参数不匹配！")
}

/**@macro foreground
 * @brief 前景色设置宏
 *
 * @details 以给定颜色设置输出文本的前景色
 *
 * @param 标识符
 * @return 输出文本前景色控制命令
 * @throws 参数个数或参数类型不匹配
 * @note 支持TColor表示的3/4-bit颜色、Byte表示的256色、元组表示的真彩颜色
 */
public macro foreground(input: Tokens): Tokens {
    let v = input.toString().trim()
    if (let Some(color) <- TColor.tryParse(v)) {
        return quote(
            print( $(Color.foreground(color)) )
        )
    }

    if (let Some(color) <- Byte.tryParse(v)) {
        return quote(
            print( $(Color.foreground(color)) )
        )
    }

    if (let Some(color) <- tryParse(v)) {
        return quote(
            print( $(Color.foreground(color[0], color[1], color[2])) )
        )
    }

    throw IllegalArgumentException("参数数量或参数类型不匹配")
}

/**@macro background
 * @brief 背景色设置宏
 *
 * @details 以给定颜色对设置输出文本的背景色
 *
 * @param 标识符
 * @return 输出文本背景色控制命令
 * @throws 参数个数或参数类型不匹配
 * @note 支持TColor表示的3/4-bit颜色、Byte表示的256色、元组表示的真彩颜色
 */
public macro background(input: Tokens): Tokens {
    let v = input.toString().trim()
    if (let Some(color) <- TColor.tryParse(v)) {
        return quote(
            print( $(Color.background(color)) )
        )
    }

    if (let Some(color) <- Byte.tryParse(v)) {
        return quote(
            print( $(Color.background(color)) )
        )
    }

    if (let Some(color) <- tryParse(v)) {
        return quote(
            print( $(Color.background(color[0], color[1], color[2])) )
        )
    }

    throw IllegalArgumentException("参数数量或参数类型不匹配")
}

/**@macro styles
 * @brief 样式设置宏
 *
 * @details 设置输出文本样式
 *
 * @param 标识符序列
 * @return 输出文本样式设置控制命令
 * @throws 参数个数或参数类型不匹配
 */
public macro styles(input: Tokens): Tokens {
    let inputs = input.toString().split(",")
    let ss = Array<TStyle>(inputs.size, {i => TStyle.parse(inputs[i].trim())})
    return quote(
        print( $(Style.styles(ss)) )
    )
}

/**@macro unstyles
 * @brief 样式重置宏
 *
 * @details 重置/取消输出文本的样式
 *
 * @param 标识符序列
 * @return 输出文本样式重置控制命令
 * @throws 参数个数或参数类型不匹配
 */
public macro unstyles(input: Tokens): Tokens {
    let inputs = input.toString().split(",")
    let ss = Array<TStyle>(inputs.size, {i => TStyle.parse(inputs[i].trim())})
    return quote(
        print( $(Style.unstyles(ss)) )
    )
}

/**@macro gotoxy
 * @brief 光标移动宏
 *
 * @details 设置文本光标的位置
 *
 * @param 标识符序列
 * @return 输出移动光标的控制命令
 */
public macro gotoxy(input: Tokens): Tokens {
    let pos = Array<UInt16>(2, {i => UInt16.parse(input[i].value.trim())})
    return quote(
        print( $(Cursor.position(pos[0], pos[1])) )
    )
}

/**@macro scrollDown
 * @brief 屏幕下滚宏
 *
 * @details 向下滚动文本行
 *
 * @param 标识符序列
 * @return 输出文本行下滚的控制命令
 */
public macro scrollDown(input: Tokens): Tokens {
    return quote(
        print( $(Screen.scrollDown(UInt16.parse(input[0].value.trim()))) )
    )
}

/**@macro scrollDown
 * @brief 屏幕上滚宏
 *
 * @details 向上滚动文本行
 *
 * @param 标识符序列
 * @return 输出文本行上滚的控制命令
 */
public macro scrollUp(input: Tokens): Tokens {
    return quote(
        print( $(Screen.scrollUp(UInt16.parse(input[0].value.trim()))) )
    )
}

/**@macro resetAll
 * @brief 重置所有设置宏
 *
 * @details 重置文本输出的颜色、样式和光标等的设置
 *
 * @return 重置设置的控制命令
 * @note 重置设置不需要任何参数
 */
public macro resetALL(input: Tokens): Tokens {
    if (input.size > 0) {
        throw IllegalArgumentException("重置输出不需要参数！")
    }
    return quote(
        print( $(Color.reset() + Cursor.reset()) )
    )
}

/**@macro clearScreen
 * @brief 清屏宏
 *
 * @details 擦除整个屏幕
 *
 * @return 清屏控制命令
 * @note 不需要任何参数
 */
public macro clearScreen(input: Tokens): Tokens {
    if (input.size > 0) {
        throw IllegalArgumentException("清除屏幕不需要参数！")
    }
    return quote(
        print( $(Screen.clear(TCleanModel.ALL)) )
    )
}