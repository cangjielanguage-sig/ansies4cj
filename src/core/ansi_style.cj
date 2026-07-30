/* 
Copyright (c) 2024 vchuoshen6
ansies4cj is licensed under Mulan PSL v2.
You can use this software according to the terms and conditions of the Mulan PSL v2.
THIS SOFTWARE IS PROVIDED ON AN "AS IS" BASIS, WITHOUT WARRANTIES OF ANY KIND, EITHER EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO NON-INFRINGEMENT, MERCHANTABILITY OR FIT FOR A PARTICULAR PURPOSE.
See the Mulan PSL v2 for more details.
*/

/**@file ansi_style.cj
 * @brief 文本样式控制序列生成器
 * @package ansies.core
 * @details 
 * @author vchuoshen6
 * @version 0.1.0
 * @date 2024.11.24
 * @copyright Copyright (C) 2024 by vchuoshen6.
 * @since 0.55.3
 */
package ansies.core

import std.convert.Parsable

/**@enum AnsiStyle
 * @breif 文本样式枚举
 * @note 终端对部分样式的支持存在差异：
 *       - BOLD/DIM/ITALIC/UNDERLINE/BLINK/REVERSE/STRIKETHROUGH/CONCEAL: 广泛支持
 *       - DOUBLE_UNDERLINE/OVERLINE: kitty/iTerm2/WezTerm/foot 支持
 *       - FRAMED/ENCIRCLED/SUPERSCRIPT/SUBSCRIPT: 有限支持
 */
public enum AnsiStyle <: ToString & Equatable<AnsiStyle> & Parsable<AnsiStyle> & Codable<AnsiStyle> {
    | ITALIC              ///< 3:  斜体
    | BOLD                ///< 1:  粗体
    | DELETEDLINE         ///< 已废弃，使用 STRIKETHROUGH
    | UNDERLINE           ///< 4:  下划线
    | BLINK               ///< 5:  闪烁
    | REVERSE             ///< 7:  逆转（前景/背景反转）
    | DIM                 ///< 2:  弱化（降低强度）
    | STRIKETHROUGH       ///< 9:  删除线
    | CONCEAL             ///< 8:  隐藏（不可见文本）
    | DOUBLE_UNDERLINE    ///< 21: 双下划线
    | FRAMED              ///< 51: 边框
    | ENCIRCLED           ///< 52: 圈
    | OVERLINE            ///< 53: 上划线
    | SUPERSCRIPT         ///< 73: 上标
    | SUBSCRIPT           ///< 74: 下标

    public func toString(): String {
        match(this) {
            case ITALIC           => "Italic"
            case BOLD             => "Bold"
            case DELETEDLINE      => "DeletedLine"
            case UNDERLINE        => "UnderLine"
            case BLINK            => "Blink"
            case REVERSE          => "Reverse"
            case DIM              => "Dim"
            case STRIKETHROUGH    => "StrikeThrough"
            case CONCEAL          => "Conceal"
            case DOUBLE_UNDERLINE => "DoubleUnderLine"
            case FRAMED           => "Framed"
            case ENCIRCLED        => "Encircled"
            case OVERLINE         => "OverLine"
            case SUPERSCRIPT      => "SuperScript"
            case SUBSCRIPT        => "SubScript"
        }
    }

    public operator func ==(other: AnsiStyle): Bool {
        this.toEscapedCode() == other.toEscapedCode()
    }

    // in class IllegalArgumentException
    public static func parse(value: String): AnsiStyle {
        match(value.toAsciiUpper()) {
            case "ITALIC"            => ITALIC
            case "BOLD"              => BOLD
            case "DELETEDLINE"       => STRIKETHROUGH
            case "UNDERLINE"         => UNDERLINE
            case "BLINK"             => BLINK
            case "REVERSE"           => REVERSE
            case "DIM"               => DIM
            case "STRIKETHROUGH"     => STRIKETHROUGH
            case "CONCEAL"           => CONCEAL
            case "DOUBLEUNDERLINE"   => DOUBLE_UNDERLINE
            case "FRAMED"            => FRAMED
            case "ENCIRCLED"         => ENCIRCLED
            case "OVERLINE"          => OVERLINE
            case "SUPERSCRIPT"       => SUPERSCRIPT
            case "SUBSCRIPT"         => SUBSCRIPT
            case _                   => throw IllegalArgumentException("不支持的格式名称！")
        }
    }

    public static func tryParse(value: String): ?AnsiStyle {
        try {
            parse(value)
        } catch(_) {
            None
        }
    }

    // Codable<AnsiStyle>
    public func toInteger(): UInt64 {
        UInt64(toEscapedCode())
    }

    public static func fromInteger(v: UInt64): AnsiStyle {
        match(v) {
            case 1  => BOLD
            case 2  => DIM
            case 3  => ITALIC
            case 4  => UNDERLINE
            case 5  => BLINK
            case 7  => REVERSE
            case 8  => CONCEAL
            case 9  => STRIKETHROUGH
            case 21 => DOUBLE_UNDERLINE
            case 51 => FRAMED
            case 52 => ENCIRCLED
            case 53 => OVERLINE
            case 73 => SUPERSCRIPT
            case 74 => SUBSCRIPT
            case _  => throw IllegalArgumentException("无效的样式编码：${v}")
        }
    }

    // 生成控制码
    public func toEscapedCode(isSet!: Bool = true): Byte {
        match(this) {
            case ITALIC           => if (isSet) { 3 }  else { 23 }
            case BOLD             => if (isSet) { 1 }  else { 21 }
            case DIM              => if (isSet) { 2 }  else { 22 }
            case UNDERLINE        => if (isSet) { 4 }  else { 24 }
            case BLINK            => if (isSet) { 5 }  else { 25 }
            case REVERSE          => if (isSet) { 7 }  else { 27 }
            case CONCEAL          => if (isSet) { 8 }  else { 28 }
            case STRIKETHROUGH    => if (isSet) { 9 }  else { 29 }
            case DELETEDLINE      => if (isSet) { 9 }  else { 29 }
            case DOUBLE_UNDERLINE => if (isSet) { 21 } else { 24 }
            case FRAMED           => if (isSet) { 51 } else { 54 }
            case ENCIRCLED        => if (isSet) { 52 } else { 54 }
            case OVERLINE         => if (isSet) { 53 } else { 55 }
            case SUPERSCRIPT      => if (isSet) { 73 } else { 75 }
            case SUBSCRIPT        => if (isSet) { 74 } else { 75 }
        }
    }

    // 生成样式设置命令
    public static func set(style: AnsiStyle): String {
        SGR(style.toEscapedCode().toString())
    }

    // 生成取消样式设置命令
    public static func reset(style: AnsiStyle): String {
        SGR(style.toEscapedCode(isSet: false).toString())
    }
}
