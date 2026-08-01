/* 
Copyright (c) 2024 vchuoshen6
ansies4cj is licensed under Mulan PSL v2.
You can use this software according to the terms and conditions of the Mulan PSL v2.
THIS SOFTWARE IS PROVIDED ON AN "AS IS" BASIS, WITHOUT WARRANTIES OF ANY KIND, EITHER EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO NON-INFRINGEMENT, MERCHANTABILITY OR FIT FOR A PARTICULAR PURPOSE.
See the Mulan PSL v2 for more details.
*/

/**@file cursor.cj
 * @brief 文本光标控制序列
 * @package ansies.csi
 * @details 
 * @author vchuoshen6
 * @version 0.1.0
 * @date 2024.11.24
 * @copyright Copyright (C) 2024 by vchuoshen6.
 * @since 0.55.3
 */
package ansies.dec

import ansies.core.{CUU, CUD, CUF, CUB, CNL, CPL, CHA, CUP, CBT, CHT, HVP, SM, RM, DECSCUSR, DECSC, DECRC, DECKPAM, DECKPNM}

/**@class Cursor
 * @brief 文本光标控制序列构造器
 * 
 * 以给定的参数，构造移动文本光标的转义序列
 * @note 所有函数均以静态成员函数的形式定义
 */
public class Cursor {
    ///< 重置光标控制序列
    public static func reset(): String { CUP("") }

    ///< DEC private: 显示光标 (DECTCEM)
    public static func show(): String { SM(["?25"]) }
    ///< DEC private: 隐藏光标 (DECTCEM)
    public static func hide(): String { RM(["?25"]) }
    ///< DECTCEM: 显示光标
    public static func showCursor(): String { SM(["?25"]) }
    ///< DECTCEM: 隐藏光标
    public static func hideCursor(): String { RM(["?25"]) }
    ///< DECCKM: 应用程序光标键模式（方向键发送 OABCD 而非 ABCD）
    public static func appCursorKeys(): String { SM(["?1"]) }
    ///< DECCKM: 正常光标键模式
    public static func normalCursorKeys(): String { RM(["?1"]) }
    ///< DECKPAM: 应用键盘模式（小键盘发送 SS3 序列）
    public static func keypadApplication(): String { DECKPAM }
    ///< DECKPNM: 数字键盘模式
    public static func keypadNumeric(): String { DECKPNM }

    //=== DEC 光标位置保存/恢复 ===//

    ///< DECSC: 保存当前光标位置
    public static func savePosition(): String { DECSC }
    ///< DECRC: 恢复之前保存的光标位置
    public static func restorePosition(): String { DECRC }

    /**@fn up
     * @brief 上移光标N行
     * 
     * @details 以光标所在行为基准，将光标上移给定的行数
     * @param offset 相对于光标所在行的偏移量
     */
    public static func up(offset: UInt16): String { CUU(offset.toString()) }

    /**@fn down
     * @brief 下移光标N行
     * 
     * @details 以光标所在行为基准，将光标下移给定的行数
     * @param offset 相对于光标所在行的偏移量
     */
    public static func down(offset: UInt16): String { CUD(offset.toString()) }

    /**@fn forward
     * @brief 前移光标N列
     * 
     * @details 将光标向右移动给定数量的字符位置
     * @param offset 光标移动位数
     */
    public static func forward(offset: UInt16): String { CUF(offset.toString()) }

    /**@fn back
     * @brief 后移光标N列
     * 
     * @details 将光标向左移动给定数量的字符位置
     * @param offset 光标移动位数
     */
    public static func back(offset: UInt16): String { CUB(offset.toString()) }

    /**@fn nextLines
     * @brief 下移光标N行且到行首
     * 
     * @details 将光标下移指定的行数且到行首
     * @param 下移的行数
     */
    public static func nextLines(count: UInt16): String {
        CNL(count.toString())
    }

    public static func next(count: UInt16): String { CNL(count.toString())}

    /**@fn previousLines
     * @brief 上移光标N行且到行首
     * 
     * @details 将光标上移指定的行数且到行首
     * @param 上移的行数
     */
    public static func previousLines(count: UInt16): String {
        CPL(count.toString())
    }
    public static func previous(count: UInt16): String { CPL(count.toString()) }

    /**@fn horizontalAbsolute
     * @brief 移动光标到指定列
     * 
     * @details 将光标移动到光标所在行的给定列
     * @param col 指定的列号
     */
    public static func horizontalAbsolute(col: UInt16): String {
        CHA(col.toString())
    }
    public static func toCol(col: UInt16): String { CHA(col.toString()) }

    /**@fn position
     * @brief 移动光标到指定的位置
     * 
     * @details 将光标移动到指定的行和列
     * @param row 行号
     * @param col 列号
     */
    public static func position(row: UInt16, col: UInt16): String {
        CUP(row.toString(), col.toString())
    }
    public static func to(row: UInt16, col: UInt16): String { CUP(row.toString(), col.toString()) }

    /**@fn horizontalVerticalPosition
     * @brief 移动光标到指定的位置
     * 
     * @details 与position函数的功能相同，将光标移动到指定的行和列   
     * @param row 行号
     * @param col 列号 
     */
    public static func horizontalVerticalPosition(row: UInt16, col: UInt16): String {
        HVP(row.toString(), col.toString())
    }
    public static func goto(row: UInt16, col: UInt16): String { HVP(row.toString(), col.toString()) }

    public static func toPrevTab(count: UInt16): String { CBT(count.toString()) }

    public static func toNextTab(count: UInt16): String { CHT(count.toString()) }

    //=== DEC 光标形状 (DECSCUSR) ===//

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