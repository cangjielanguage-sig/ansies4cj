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
import std.collection.ArrayList

import ansies.core.ColorName
import ansies.core.Modifier
import ansies.csi.Cursor
import ansies.csi.Screen
import ansies.csi.Color
import ansies.core.CleanModel

/**@fn tryParse
 * @brief 3Byte数据的元组类型解析
 *
 * @details 将字符串解析为由3个Byte数据构成的元组
 *
 * @param 字符串
 * @return 包含3个Byte数据的元组
 * @throws 参数类型或参数个数不匹配
 */
 /* 不再使用 
func tryParse(v: String): ?(Byte, Byte, Byte) {
    let v1 = v[1 .. (v.size - 1)].split(",", removeEmpty: true)
    if (v1.size != 3) {
        throw IllegalArgumentException("参数个数不匹配！")
    }
    if (let Some(r) <- Byte.tryParse(v1[0])) {
        if (let Some(g) <- Byte.tryParse(v1[1])) {
            if (let Some(b) <- Byte.tryParse(v1[2])) {
                return (r, g, b)
            }
        }
    }
    throw IllegalArgumentException("参数类型不匹配！")
}
*/

/**@macro color
 * @brief 颜色设置宏
 *
 * @details 以给定颜色对设置输出文本的前景色和背景色
 *
 * @param 标识符序列
 * @return 输出文本颜色控制命令
 * @throws 参数个数或参数类型不匹配
 * @note 支持ColorName，以及使用字节值表示的3/4-bit颜色、256色、元组表示的真彩颜色，暂不支持16、256色彩的名称,
 *       颜色名称可以添加"bright"，以支持16色名称
 */
public macro color(input: Tokens): Tokens {
    var colors = ArrayList<String>()
    for (token in input) {
        if (token.kind == TokenKind.LPAREN || token.kind == TokenKind.RPAREN || token.kind == TokenKind.COMMA) {
            continue
        }
        colors.add(token.value)
    }

    if (colors.size == 1) {
        if (colors[0].startsWith("Bright")) {
            let len = colors[0].size
            return quote(
                env.getStdOut().write(Color.foreground($(colors[0][6 .. len]), isBright: true))
            )
        }
        return quote(
            env.getStdOut().write(Color.foreground($(input)))
        )
    } else if (colors.size == 3) {
        return quote(
            env.getStdOut().write(Color.foreground($(input)))
        )
    } else if (colors.size == 2) {
        return quote(
            env.getStdOut().write(Color.fbColor($(input)))
        )
    } else if (colors.size == 6) {
        return quote(
            env.getStdOut().write(Color.fbColor($(input)))
        )
    } else {
        throw(IllegalArgumentException())
    }
}

/**@macro foreground
 * @brief 前景色设置宏
 *
 * @details 以给定颜色设置输出文本的前景色
 *
 * @param 标识符
 * @return 输出文本前景色控制命令
 * @throws 参数个数或参数类型不匹配
 * @note 支持ColorName，以及使用字节值表示的3/4-bit颜色、256色、元组表示的真彩颜色，暂不支持16、256色彩的名称,
 *       颜色名称可以添加"bright"，以支持16色名称
 */
public macro foreground(input: Tokens): Tokens {
    if (input.size == 1) {
        if (input[0].value.startsWith("Bright")) {
            let arg = Token(TokenKind.IDENTIFIER, input[0].value[6 .. input[0].value.size])
            return quote(
                env.getStdOut().write(Color.foreground($(arg), isBright: true))
            )
        }
        return quote( env.getStdOut().write(Color.foreground($(input))) )
    } else if (input.size == 5) {
        return quote(env.getStdOut().write(Color.foreground($(input))))
    } else {
        throw IllegalArgumentException("参数数量或参数类型不匹配")
    }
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
    if (input.size == 1) {
        if (input[0].value.startsWith("Bright")) {
            let len = input[0].value.size
            return quote(env.getStdOut().write(Color.background($(input[0].value[6 .. len]), isBright: true)))
        }
        return quote(env.getStdOut().write(Color.background($(input))))
    } else if (input.size == 5) {
        return quote(env.getStdOut().write(Color.background($(input))))
    } else {
        throw IllegalArgumentException("参数数量或参数类型不匹配")
    }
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
    return quote(env.getStdOut().write(Style.set(HashSet<Modifier>($(input)))))}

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
    return quote(env.getStdOut().write(Style.unset(HashSet<Modifier>($(input)))))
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
    quote(env.getStdOut().write(Cursor.to($(input))))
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
    return quote(env.getStdOut().write(Screen.scrollDown($(input))))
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
    return quote(env.getStdOut().write(Screen.scrollUp($(input))))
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
        env.getStdOut().write(Color.reset())
        env.getStdOut().write(Cursor.reset())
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
    return quote(env.getStdOut().write(Screen.clear(CleanModel.ALL)))
}