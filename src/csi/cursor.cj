/* 
Copyright (c) 2024 vchuoshen6
ansies4cj is licensed under Mulan PSL v2.
You can use this software according to the terms and conditions of the Mulan PSL v2.
You may obtain a copy of Mulan PSL v2 at:
         http://license.coscl.org.cn/MulanPSL2
THIS SOFTWARE IS PROVIDED ON AN "AS IS" BASIS, WITHOUT WARRANTIES OF ANY KIND, EITHER EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO NON-INFRINGEMENT, MERCHANTABILITY OR FIT FOR A PARTICULAR PURPOSE.
See the Mulan PSL v2 for more details.
*/

/**@file cursor.cj
 * @brief 文本光标控制序列
 * @package ansies.csi
 * @details 
 * @author vchuoshen6(vchuoshen6@163.com)
 * @version 0.1.0
 * @date 2024.11.24
 * @copyright Copyright (C) 2024 by vchuoshen6.
 * @since 0.55.3
 */
package ansies.csi

import ansies.core.*

/**@class Cursor
 * @brief 文本光标控制序列构造器
 * 
 * 以给定的参数，构造移动文本光标的转义序列
 * @note 所有函数均以静态成员函数的形式定义
 */
public class Cursor {
    ///< 重置光标控制序列
    public static func reset(): String { CSI + "H" }

    ///< 显示光标控制序列
    public static func show(): String { CSI + "?25h" }
    ///< 隐藏光标控制序列
    public static func hide(): String { CSI + "?25l" }

    /**@fn up
     * @brief 上移光标N行
     * 
     * @details 以光标所在行为基准，将光标上移给定的行数
     * @param offset 相对于光标所在行的偏移量
     */
    public static func up(offset: Int64): String { CUU(offset.toString()) }

    /**@fn down
     * @brief 下移光标N行
     * 
     * @details 以光标所在行为基准，将光标下移给定的行数
     * @param offset 相对于光标所在行的偏移量
     */
    public static func down(offset: Int64): String { CUD(offset.toString()) }

    /**@fn forward
     * @brief 前移光标N列
     * 
     * @details 将光标向右移动给定数量的字符位置
     * @param offset 光标移动位数
     */
    public static func forward(offset: Int64): String { CUF(offset.toString()) }

    /**@fn back
     * @brief 后移光标N列
     * 
     * @details 将光标向左移动给定数量的字符位置
     * @param offset 光标移动位数
     */
    public static func back(offset: Int64): String { CUB(offset.toString()) }

    /**@fn nextLines
     * @brief 下移光标N行且到行首
     * 
     * @details 将光标下移指定的行数且到行首
     * @param 下移的行数
     */
    public static func nextLines(count: UInt16): String {
        csiBuilder("E", count.toString())
    }

    public static func next(count: Int64): String { CNL(count.toString())}

    /**@fn previousLines
     * @brief 上移光标N行且到行首
     * 
     * @details 将光标上移指定的行数且到行首
     * @param 上移的行数
     */
    public static func previousLines(count: UInt16): String {
        csiBuilder("F", count.toString())
    }
    public static func previous(count: Int64): String {CPL(count.toString()) }

    /**@fn horizontalAbsolute
     * @brief 移动光标到指定列
     * 
     * @details 将光标移动到光标所在行的给定列
     * @param col 指定的列号
     */
    public static func horizontalAbsolute(col: UInt16): String {
        csiBuilder("G", col.toString())
    }
    public static func toCol(col: Int64): String { CHA(col.toString()) }

    /**@fn position
     * @brief 移动光标到指定的位置
     * 
     * @details 将光标移动到指定的行和列
     * @param row 行号
     * @param col 列号
     */
    public static func position(row: UInt16, col: UInt16): String {
        csiBuilder("H", row.toString(), col.toString())
    }
    public static func to(row: Int64, col: Int64): String { CUP(row.toString(), col.toString()) }

    /**@fn horizontalVerticalPosition
     * @brief 移动光标到指定的位置
     * 
     * @details 与position函数的功能相同，将光标移动到指定的行和列   
     * @param row 行号
     * @param col 列号 
     */
    public static func horizontalVerticalPosition(row: UInt16, col: UInt16): String {
        csiBuilder("f", row.toString(), col.toString())
    }
    public static func goto(row: Int64, col: Int64): String { HVP(row.toString(), col.toString()) }

    public static func toPrevTab(count: Int64): String { CBT(count.toString()) }

    public static func toNextTab(count: Int64): String { CHT(count.toString()) }
}