/* 
Copyright (c) 2024 vchuoshen6
ansies4cj is licensed under Mulan PSL v2.
You can use this software according to the terms and conditions of the Mulan PSL v2.
You may obtain a copy of Mulan PSL v2 at:
         http://license.coscl.org.cn/MulanPSL2
THIS SOFTWARE IS PROVIDED ON AN "AS IS" BASIS, WITHOUT WARRANTIES OF ANY KIND, EITHER EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO NON-INFRINGEMENT, MERCHANTABILITY OR FIT FOR A PARTICULAR PURPOSE.
See the Mulan PSL v2 for more details.
*/
/**@file tcolor.cj
 * @package ansies.csi
 * @brief 颜色枚举类型定义
 * @details 
 * @author vchuoshen6(vchuoshen6@163.com)
 * @version 0.1.0
 * @date 2024.11.24
 * @copyright Copyright (C) 2024 by vchuoshen6.
 * @since 0.55.3
 */

package ansies.csi

import std.convert.Parsable
import std.core.ToString
import std.core.StringBuilder

/**@enum TColor
 * @brief 定义3/4-bit颜色的符号
 * 
 * 实现接口：ToStrig, Parsable
 */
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

    /**@fn toString
     * @brief 将颜色值转换名称
     * @return 颜色符号字符串
     */
    public func toString(): String {
        return match(this) {
            case BLACK          => "BLACK"
            case RED            => "RED"
            case GREEN          => "GREEN"
            case YELLOW         => "YELLOW"
            case BLUE           => "BLUE"
            case MAGENTA        => "MAGENTA"
            case CYAN           => "CYAN"
            case WHITE          => "WHITE"
            case BRIGHTBLACK    => "BRIGHT BLACK"
            case BRIGHTRED      => "BRIGHT RED"
            case BRIGHTGREEN    => "BRIGHT REEN"
            case BRIGHTYELLOW   => "BRIGHT YELLOW"
            case BRIGHTBLUE     => "BRIGHT BLUE"
            case BRIGHTMAGENTA  => "BRIGHT MAGENTA"
            case BRIGHTCYAN     => "BRIGHT CYAN"
            case BRIGHTWHITE    => "BRIGHT HITE"
        }
    }

    /**@fn parse
     * @brief 将颜色名转换为与颜色枚举类型对应的值
     * @details 将颜色名转换为相应的颜色值，名称字符串可使用枚举类型名称“TColor."为前导，如TColor.RED，以解决名称冲突问题。
     * @param 颜色名称
     * @return 颜色值
     * @throws IllegalArgumentException 参数名无定义时，抛出异常
     */
    public static func parse(v: String): TColor {
        var v1 = v
        if (v1.startsWith("TColor.")) {
            v1 = v1[7 .. v1.size]
        }
        return match(v1) {
            case "BLACK"          => BLACK
            case "RED"            => RED
            case "GREEN"          => GREEN
            case "YELLOW"         => YELLOW
            case "BLUE"           => BLUE
            case "MAGENTA"        => MAGENTA
            case "CYAN"           => CYAN
            case "WHITE"          => WHITE
            case "BRIGHTBLACK"    => BRIGHTBLACK
            case "BRIGHTRED"      => BRIGHTRED
            case "BRIGHTGREEN"    => BRIGHTGREEN
            case "BRIGHTYELLOW"   => BRIGHTYELLOW
            case "BRIGHTBLUE"     => BRIGHTBLUE
            case "BRIGHTMAGENTA"  => BRIGHTMAGENTA
            case "BRIGHTCYAN"     => BRIGHTCYAN
            case "BRIGHTWHITE"    => BRIGHTWHITE
            case _                => throw IllegalArgumentException("颜色名无定义！") 
        }
    }

    /**@fn tryParse
     * @brief 将颜色名转换为与颜色枚举类型对应的值
     * @details 将颜色名转换为相应的颜色值，名称字符串可使用枚举类型名称“TColor."为前导，如TColor.RED，以解决名称冲突问题。
     * @param 颜色名称
     * @return 备择颜色值 Option<TColor>
     * - 转换成功，返回备择颜色值
     * - 转换失败，返回None
     */
    public static func tryParse(v: String): Option<TColor> {
        try {
            return parse(v)
        } catch(_) {
            return None
        }
    }

    /**@fn toForeground
     * @brief 获取颜色对应前景色的编码
     * @details 遵循ECMA-48/ISO 6429标准，将颜色值转换为对应的编码
     * @param 颜色名称
     * @return 前景色编码
     */
    public func toForeground(): String {
        return match(this) {
            case BLACK          => "30"
            case RED            => "31"
            case GREEN          => "32"
            case YELLOW         => "33"
            case BLUE           => "34"
            case MAGENTA        => "35"
            case CYAN           => "36"
            case WHITE          => "37"
            case BRIGHTBLACK    => "90"
            case BRIGHTRED      => "91"
            case BRIGHTGREEN    => "92"
            case BRIGHTYELLOW   => "93"
            case BRIGHTBLUE     => "94"
            case BRIGHTMAGENTA  => "95"
            case BRIGHTCYAN     => "96"
            case BRIGHTWHITE    => "97"
        }
    }

    /**@fn toBackground
     * @brief 获取颜色对应背景色的编码
     * @details 遵循ECMA-48/ISO 6429标准，将颜色值转换为对应的背景色编码
     * @param 颜色名称
     * @return 背景景色编码
     */
    public func toBackground(): String {
        return match(this) {
            case BLACK          => "40"
            case RED            => "41"
            case GREEN          => "42"
            case YELLOW         => "43"
            case BLUE           => "44"
            case MAGENTA        => "45"
            case CYAN           => "46"
            case WHITE          => "47"
            case BRIGHTBLACK    => "100"
            case BRIGHTRED      => "101"
            case BRIGHTGREEN    => "102"
            case BRIGHTYELLOW   => "103"
            case BRIGHTBLUE     => "104"
            case BRIGHTMAGENTA  => "105"
            case BRIGHTCYAN     => "106"
            case BRIGHTWHITE    => "107"
        }
    }
}

