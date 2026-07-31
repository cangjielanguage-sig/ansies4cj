/* 
Copyright (c) 2024 vchuoshen6
ansies4cj is licensed under Mulan PSL v2.
You can use this software according to the terms and conditions of the Mulan PSL v2.
THIS SOFTWARE IS PROVIDED ON AN "AS IS" BASIS, WITHOUT WARRANTIES OF ANY KIND, EITHER EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO NON-INFRINGEMENT, MERCHANTABILITY OR FIT FOR A PARTICULAR PURPOSE.
See the Mulan PSL v2 for more details.
*/

/**@file dec.cj
 * @brief DEC 私用模式与控制序列封装
 * @package ansies.standards
 * @details 封装 DEC VTxxx 系列私用模式 (Private Modes) 和常用扩展，
 *          通过 SM 设置 (?Pm h) / RM 重置 (?Pm l) 生成控制序列。
 * @author vchuoshen6
 * @version 0.1.0
 * @date 2024.11.24
 * @copyright Copyright (C) 2024 by vchuoshen6.
 * @since 0.55.3
 */

package ansies.standards

import ansies.core.{SM, RM, DECSTBM, DECSCUSR}

/**@class DEC
 * @brief DEC 私用模式与控制序列封装
 */
public class DEC {
    //=== 光标 ===//

    ///< DECTCEM: 显示光标
    public static func showCursor(): String { SM(["?25"]) }
    ///< DECTCEM: 隐藏光标
    public static func hideCursor(): String { RM(["?25"]) }
    ///< DECCKM: 应用程序光标键模式（方向键发送 OABCD 而非 ABCD）
    public static func appCursorKeys(): String { SM(["?1"]) }
    ///< DECCKM: 正常光标键模式
    public static func normalCursorKeys(): String { RM(["?1"]) }

    //=== 屏幕 ===//

    ///< DECSCNM: 反转屏幕模式
    public static func reverseScreen(): String { SM(["?5"]) }
    ///< DECSCNM: 正常屏幕模式
    public static func normalScreen(): String { RM(["?5"]) }
    ///< DECOM: 设置原点模式（光标行列相对于滚动区域）
    public static func originMode(): String { SM(["?6"]) }
    ///< DECOM: 重置原点模式
    public static func resetOriginMode(): String { RM(["?6"]) }
    ///< DECCOLM: 设置 132 列模式
    public static func setColumns132(): String { SM(["?3"]) }
    ///< DECCOLM: 设置 80 列模式
    public static func setColumns80(): String { RM(["?3"]) }

    ///< 切换到备用屏幕缓冲区 (DEC 1049)
    public static func alternateScreen(): String { SM(["?1049"]) }
    ///< 切换回主屏幕缓冲区 (DEC 1049)
    public static func mainScreen(): String { RM(["?1049"]) }

    //=== 滚动区域 ===//

    ///< DECSTBM: 设置上/下滚动区域
    public static func setScrollRegion(top: UInt16, bottom: UInt16): String {
        DECSTBM([top.toString(), bottom.toString()])
    }
    ///< DECSTBM: 重置滚动区域为整个屏幕
    public static func resetScrollRegion(): String {
        DECSTBM([])
    }

    //=== 光标形状 ===//

    ///< DECSCUSR: 设置光标形状
    public static func setCursorStyle(style: DECCursorStyle): String {
        DECSCUSR([style.toEscapedCode().toString()])
    }

    ///< DECSCUSR: 重置光标形状为默认 (块状闪烁)
    public static func resetCursorStyle(): String {
        DECSCUSR(["0"])
    }
}

/**@enum DECCursorStyle
 * @brief DECSCUSR 光标形状枚举
 */
public enum DECCursorStyle <: ToString {
    | DefaultBlinkBlock       ///< 0: 默认 — 闪烁块状
    | BlinkBlock              ///< 1: 闪烁块状
    | SteadyBlock             ///< 2: 稳定块状
    | BlinkUnderline          ///< 3: 闪烁下划线
    | SteadyUnderline         ///< 4: 稳定下划线
    | BlinkBar                ///< 5: 闪烁竖线
    | SteadyBar               ///< 6: 稳定竖线

    public func toEscapedCode(): UInt8 {
        match(this) {
            case DefaultBlinkBlock  => 0
            case BlinkBlock         => 1
            case SteadyBlock        => 2
            case BlinkUnderline     => 3
            case SteadyUnderline    => 4
            case BlinkBar           => 5
            case SteadyBar          => 6
        }
    }

    public func toString(): String {
        match(this) {
            case DefaultBlinkBlock  => "DefaultBlinkBlock"
            case BlinkBlock         => "BlinkBlock"
            case SteadyBlock        => "SteadyBlock"
            case BlinkUnderline     => "BlinkUnderline"
            case SteadyUnderline    => "SteadyUnderline"
            case BlinkBar           => "BlinkBar"
            case SteadyBar          => "SteadyBar"
        }
    }
}
