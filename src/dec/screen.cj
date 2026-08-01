/* 
Copyright (c) 2024 vchuoshen6
ansies4cj is licensed under Mulan PSL v2.
You can use this software according to the terms and conditions of the Mulan PSL v2.
THIS SOFTWARE IS PROVIDED ON AN "AS IS" BASIS, WITHOUT WARRANTIES OF ANY KIND, EITHER EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO NON-INFRINGEMENT, MERCHANTABILITY OR FIT FOR A PARTICULAR PURPOSE.
See the Mulan PSL v2 for more details.
*/

/**@file screen.cj
 * @brief 文本屏幕擦除
 * @package ansies.csi
 * @details 
 * @author vchuoshen6
 * @version 0.1.0
 * @date 2024.11.24
 * @copyright Copyright (C) 2024 by vchuoshen6.
 * @since 0.55.3
 */
 
package ansies.dec

import std.convert.Parsable
import std.core.ToString
import std.core.Equatable

import ansies.core.{AnsiCleanModel, ED, EL, SU, SD, SL, SR, SM, RM, DECSTBM}

/**@class Screen
 * @breif 屏幕擦除控制序列生成器
 */
public class Screen {
    /**@fn clear
     * @brief 擦除屏幕区域
     * 
     * @details 以光标所在位置为基准，擦除指定的屏幕区域
     *
     * @param model 擦除模式
     * - TOEND:     擦除光标到屏幕末端的所有文本
     * - TOBEGIN:   擦除光标到屏幕始端的所有文本
     * - ENTIRE:    擦除整个屏幕的所有文本
     * - ALL:       擦除整个屏幕的所有文本，并清除回滚缓冲区中的所有内容
     */
    public static func clear(model: AnsiCleanModel): String { ED([model.toEscapedCode().toString()]) }
    public static func clear(): String { clear(AnsiCleanModel.ALL) }

    /**@fn clearLine
     * @brief 擦除光标所在行的区域
     * 
     * @details 以光标所在位置为基准，擦除光标所在行的指定区域
     *
     * @param model 擦除模式
     * - TOEND:     擦除光标到行尾的所有文本
     * - TOBEGIN:   擦除光标到行首的所有文本
     * - ENTIRE:    擦除整光标所在行的所有文本
     */
    public static func clearLine(model: AnsiCleanModel): String { 
        if (model == AnsiCleanModel.ALL) {
            throw IllegalArgumentException("clearLine 不支持 ALL 模式，请使用 ENTIRE 擦除整行")
        }
        EL([model.toEscapedCode().toString()])
    }
    public static func clearLine(): String { clearLine(AnsiCleanModel.ENTIRE) }

    /**@fn scrollup
     * @brief 上滚屏幕
     *
     * @details 向上滚动屏幕，整页上滚给定的行数，新行添加在页面底部(not ANSI.SYS)
     * 
     * @param count 上滚行数  
     */
    public static func scrollUp(count: UInt16): String { SU(count.toString()) }

    /**@fn scrollup
     * @brief 下滚屏幕
     *
     * @details 向下滚动屏幕，整页下滚给定的行数，新行添加在页面顶部(not ANSI.SYS)
     * 
     * @param count 下滚行数  
     */
    public static func scrollDown(count: UInt16): String { SD(count.toString()) }

    public static func scrollLeft(count: UInt16): String { SL(count.toString()) }

    public static func scrollRight(count: UInt16): String { SR(count.toString()) }

    //=== DEC 屏幕模式 ===//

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

    //=== DEC 滚动区域 (DECSTBM) ===//

    ///< DECSTBM: 设置上/下滚动区域
    public static func setScrollRegion(top: UInt16, bottom: UInt16): String {
        DECSTBM([top.toString(), bottom.toString()])
    }
    ///< DECSTBM: 重置滚动区域为整个屏幕
    public static func resetScrollRegion(): String {
        DECSTBM([])
    }
}
