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
 *       - DOUBLEUNDERLINE/OVERLINE: kitty/iTerm2/WezTerm/foot 支持
 *       - FRAMED/ENCIRCLED/SUPERSCRIPT/SUBSCRIPT: 有限支持
 */
public enum AnsiStyle <: ToString & Equatable<AnsiStyle> & Parsable<AnsiStyle> {
    | ITALIC              ///< 3:  斜体
    | BOLD                ///< 1:  粗体
    | @Deprecated DELETEDLINE   ///< 已废弃，请使用 STRIKETHROUGH
    | UNDERLINE           ///< 4:  下划线
    | BLINK               ///< 5:  闪烁
    | REVERSE             ///< 7:  逆转（前景/背景反转）
    | DIM                 ///< 2:  弱化（降低强度）
    | STRIKETHROUGH       ///< 9:  删除线
    | CONCEAL             ///< 8:  隐藏（不可见文本）
    | DOUBLEUNDERLINE    ///< 21: 双下划线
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
            case DOUBLEUNDERLINE => "DoubleUnderLine"
            case FRAMED           => "Framed"
            case ENCIRCLED        => "Encircled"
            case OVERLINE         => "OverLine"
            case SUPERSCRIPT      => "SuperScript"
            case SUBSCRIPT        => "SubScript"
        }
    }

    public operator func ==(other: AnsiStyle): Bool {  //cjlint-ignore !G.OPR.01 description
        match((this, other)) {
            case (ITALIC         ,ITALIC         ) => true
            case (BOLD           ,BOLD           ) => true
            case (DELETEDLINE    ,DELETEDLINE    ) => true
            case (UNDERLINE      ,UNDERLINE      ) => true
            case (BLINK          ,BLINK          ) => true
            case (REVERSE        ,REVERSE        ) => true
            case (DIM            ,DIM            ) => true
            case (STRIKETHROUGH  ,STRIKETHROUGH  ) => true
            case (CONCEAL        ,CONCEAL        ) => true
            case (DOUBLEUNDERLINE,DOUBLEUNDERLINE) => true
            case (FRAMED         ,FRAMED         ) => true
            case (ENCIRCLED      ,ENCIRCLED      ) => true
            case (OVERLINE       ,OVERLINE       ) => true
            case (SUPERSCRIPT    ,SUPERSCRIPT    ) => true
            case (SUBSCRIPT      ,SUBSCRIPT      ) => true
            case _ => false

        }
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
            case "DOUBLEUNDERLINE"   => DOUBLEUNDERLINE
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
}
