/* 
Copyright (c) 2024 vchuoshen6
ansies4cj is licensed under Mulan PSL v2.
You can use this software according to the terms and conditions of the Mulan PSL v2.
THIS SOFTWARE IS PROVIDED ON AN "AS IS" BASIS, WITHOUT WARRANTIES OF ANY KIND, EITHER EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO NON-INFRINGEMENT, MERCHANTABILITY OR FIT FOR A PARTICULAR PURPOSE.
See the Mulan PSL v2 for more details.
*/

/**@file kitty.cj
 * @brief kitty 终端扩展控制序列封装
 * @package ansies.standards
 * @details 封装 kitty 终端协议扩展的控制序列，
 *          包括 SGR 下划线风格、上划线、下划线颜色等。
 *          参考：https://sw.kovidgoyal.net/kitty/protocol-extensions/
 * @author vchuoshen6
 * @version 0.1.0
 * @date 2024.11.24
 * @copyright Copyright (C) 2024 by vchuoshen6.
 * @since 0.55.3
 */

package ansies.standards

import ansies.core.SGR
import ansies.core.Codable

/**@class KittySGR
 * @brief kitty 扩展的 SGR 序列封装
 * @details 这些扩展由 kitty 提出，现已被 iTerm2、WezTerm、foot 等终端广泛支持。
 *          涉及 SGR 子参数（冒号分隔）语法。
 */
public class KittySGR {
    //=== 下划线风格 (Underline Style) ===//

    ///< 设置下划线风格 (CSI 4 : style m)
    public static func underlineStyle(style: UnderlineStyle): String {
        SGR(["4:${style.toCode()}"])
    }

    ///< 设置带颜色的下划线 (CSI 4 : style ; 58 : 2 : R : G : B m)
    public static func underlineStyleWithColor(style: UnderlineStyle, R: Byte, G: Byte, B: Byte): String {
        SGR(["4:${style.toCode()}", "58:2:${R.toString()}:${G.toString()}:${B.toString()}"])
    }

    ///< 重置下划线为无
    public static func resetUnderline(): String {
        SGR(["4:0"])
    }

    //=== 上划线 (Overline) ===//

    ///< 设置上划线 (CSI 53 m)
    public static func overline(): String { SGR(["53"]) }
    ///< 取消上划线 (CSI 55 m)
    public static func resetOverline(): String { SGR(["55"]) }

    //=== 下划线颜色 (Underline Color) ===//

    ///< 设置下划线颜色为真彩色 (CSI 58 : 2 : R : G : B m)
    public static func underlineColor(R: Byte, G: Byte, B: Byte): String {
        SGR(["58:2:${R.toString()}:${G.toString()}:${B.toString()}"])
    }
    ///< 设置下划线颜色为 256 色索引 (CSI 58 : 5 : idx m)
    public static func underlineColor256(idx: Byte): String {
        SGR(["58:5:${idx.toString()}"])
    }
    ///< 重置下划线颜色为默认 (CSI 59 m)
    public static func resetUnderlineColor(): String { SGR(["59"]) }
}

/**@enum UnderlineStyle
 * @brief kitty 下划线风格枚举 (SGR 4 : Ps)
 */
public enum UnderlineStyle <: ToString & Codable<UnderlineStyle> {
    | None
    | Straight
    | Double
    | Curly
    | Dotted
    | Dashed

    public func toCode(): String {
        match(this) {
            case None     => "0"
            case Straight => "1"
            case Double   => "2"
            case Curly    => "3"
            case Dotted   => "4"
            case Dashed   => "5"
        }
    }

    public func toString(): String {
        match(this) {
            case None     => "None"
            case Straight => "Straight"
            case Double   => "Double"
            case Curly    => "Curly"
            case Dotted   => "Dotted"
            case Dashed   => "Dashed"
        }
    }

    // Codable<UnderlineStyle>
    public func toInteger(): UInt64 {
        match(this) {
            case None     => 0u64
            case Straight => 1u64
            case Double   => 2u64
            case Curly    => 3u64
            case Dotted   => 4u64
            case Dashed   => 5u64
        }
    }

    public static func fromInteger(v: UInt64): UnderlineStyle {
        match(v) {
            case 0 => None
            case 1 => Straight
            case 2 => Double
            case 3 => Curly
            case 4 => Dotted
            case 5 => Dashed
            case _ => throw IllegalArgumentException("无效的下划线风格编码：${v}")
        }
    }
}
