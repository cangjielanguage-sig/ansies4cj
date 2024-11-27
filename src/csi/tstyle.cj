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

package ansies.csi

import std.core.ToString
import std.convert.Parsable

/**@enum TStyle
 * @brief 定义文本样式
 * 
 * 实现接口：ToStrig, Parsable
 */
public enum TStyle <: ToString & Parsable<TStyle>{
    BOLD        |   ///< 粗体
    BLUR        |   ///< 模糊
    ITALIC      |   ///< 斜体
    UNDERLINE   |   ///< 下划线
    BLINK       |   ///< 闪烁
    INVERSE     |   ///< 逆转
    INVISIBLE   |   ///< 隐显
    DELETELINE      ///< 删除线

    /**@fn toString
     * @brief 样式转换为字符串
     * @return 样式名称字符串
     */
    public func toString(): String {
        return match(this) {
            case BOLD           =>  "BOLD"
            case BLUR           =>  "BLUR"
            case ITALIC         =>  "ITALIC"
            case UNDERLINE      =>  "UNDERLINE"
            case BLINK          =>  "BLINK"
            case INVERSE        =>  "INVERSE"
            case INVISIBLE      =>  "INVISIBLE"
            case DELETELINE     =>  "DELETELINE"
        }
    }

    /**@fn parse
     * @brief 将样式名转换为与样式枚举类型对应的值
     * @details 将样式名转换为相应的样式值，名称字符串可使用枚举类型名称“TStyle."为前导，如TStyle.RED，以解决名称冲突问题。
     * @param 样式名称
     * @return 样式值
     * @throws IllegalArgumentException 参数名无定义时，抛出异常
     */
    public static func parse(v: String): TStyle {
        var v1 = v
        if (v1.startsWith("TStyle.")) {
            v1 = v1[7 .. v1.size]
        }
        return match(v1) {
            case "BOLD"           => BOLD
            case "BLUR"           => BLUR
            case "ITALIC"         => ITALIC
            case "UNDERLINE"      => UNDERLINE
            case "BLINK"          => BLINK
            case "INVERSE"        => INVERSE
            case "INVISIBLE"      => INVISIBLE
            case "DELETELINE"     => DELETELINE
            case _                => throw IllegalArgumentException("样式名无定义！")
        }
    }

    /**@fn tryParse
     * @brief 将样式名转换为与颜色枚举类型对应的值
     * @details 将样式名转换为相应的颜色值，名称字符串可使用枚举类型名称“TStyle."为前导，如TStyle.RED，以解决名称冲突问题。
     * @param 样式名称
     * @return 备择样式值 Option<TStyle>
     * - 转换成功，返回备择样式值
     * - 转换失败，返回None
     */
    public static func tryParse(v: String): Option<TStyle> {
        try {
            return parse(v)
        } catch(_) {
            return None
        }
    }

    /**@fn toSetCode
     * @brief 获取样式设置的编码值
     * @details 遵循ECMA-48/ISO 6429标准，将样式转换为对应的样式设置编码
     * @param 样式名称
     * @return 样式设置编码
     */
    public func toSetCode(): String {
        return match(this) {
            case BOLD           =>  "1"
            case BLUR           =>  "2"
            case ITALIC         =>  "3"
            case UNDERLINE      =>  "4"
            case BLINK          =>  "5"
            case INVERSE        =>  "7"
            case INVISIBLE      =>  "8"
            case DELETELINE     =>  "9"
        }
    }

    /**@fn toUnsetCode
     * @brief 获取样式重置的编码
     * @details 遵循ECMA-48/ISO 6429标准，将样式转换为对应的重置样式编码
     * @param 样式名称
     * @return 样式重置编码
     */
    public func toUnsetCode(): String {
        return match(this) {
            case BOLD           =>  "22"
            case BLUR           =>  "22"
            case ITALIC         =>  "23"
            case UNDERLINE      =>  "24"
            case BLINK          =>  "25"
            case INVERSE        =>  "27"
            case INVISIBLE      =>  "28"
            case DELETELINE     =>  "29"
        }
    }
}
