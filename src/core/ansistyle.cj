/* 
Copyright (c) 2024 vchuoshen6
ansies4cj is licensed under Mulan PSL v2.
You can use this software according to the terms and conditions of the Mulan PSL v2.
THIS SOFTWARE IS PROVIDED ON AN "AS IS" BASIS, WITHOUT WARRANTIES OF ANY KIND, EITHER EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO NON-INFRINGEMENT, MERCHANTABILITY OR FIT FOR A PARTICULAR PURPOSE.
See the Mulan PSL v2 for more details.
*/

/**@file ansistyle.cj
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
 * @breif 文本样式控制序列生成器，斩不支持个别终端模拟器自定义的特殊样式
 */
public enum AnsiStyle <: ToString & Equatable<AnsiStyle> & Parsable<AnsiStyle> {
    | ITALIC         ///< 斜体
    | BOLD           ///< 粗体
    | DELETEDLINE    ///< 删除线
    | UNDERLINE      ///< 下划线
    | BLINK          ///< 闪烁
    | REVERSE        ///< 逆转
    | DIM            ///< 弱化（降低强度）
    | STRIKETHROUGH  ///< 删除线

    public func toString(): String {
        match(this) {
            case ITALIC      => "Italic"
            case BOLD        => "Bold"
            case DELETEDLINE => "DeletedLine"
            case UNDERLINE   => "UnderLine"
            case BLINK       => "Blink"
            case REVERSE     => "Reverse"
            case DIM         => "Dim"
            case STRIKETHROUGH  => "StrikeThrough"
        }
    }

    public operator func ==(other: AnsiStyle): Bool {
        toString() == other.toString()
    }

    // in class IllegalArgumentException
    public static func parse(value: String): AnsiStyle {
        match(value.toAsciiUpper()) {
            case "ITALIC"         => ITALIC
            case "BOLD"           => BOLD
            case "DELETEDLINE"    => DELETEDLINE
            case "UNDERLINE"      => UNDERLINE
            case "BLINK"          => BLINK
            case "REVERSE"        => REVERSE
            case "DIM"            => DIM
            case "STRIKETHROUGH"  => STRIKETHROUGH
            case _                => throw IllegalArgumentException("不支持的格式名称！")
        }
    }

    public static func tryParse(value: String): ?AnsiStyle {
        try {
            parse(value)
        } catch(_) {
            None
        }
    }

    // 生成控制码
    public func toEscapedCode(isSet!: Bool = true): Byte {
        let code: Byte = match(this) {
            case ITALIC      => 3
            case BOLD        => 1
            case DELETEDLINE => 9
            case UNDERLINE   => 4
            case BLINK       => 5
            case REVERSE     => 7
            case DIM         => 2
            case STRIKETHROUGH  => 9
        }
        if (isSet) {
            code
        } else {
            code + 20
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
