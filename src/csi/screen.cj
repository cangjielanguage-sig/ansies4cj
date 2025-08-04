/* 
Copyright (c) 2024 vchuoshen6
ansies4cj is licensed under Mulan PSL v2.
You can use this software according to the terms and conditions of the Mulan PSL v2.
You may obtain a copy of Mulan PSL v2 at:
         http://license.coscl.org.cn/MulanPSL2
THIS SOFTWARE IS PROVIDED ON AN "AS IS" BASIS, WITHOUT WARRANTIES OF ANY KIND, EITHER EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO NON-INFRINGEMENT, MERCHANTABILITY OR FIT FOR A PARTICULAR PURPOSE.
See the Mulan PSL v2 for more details.
*/

/**@file screen.cj
 * @brief 文本屏幕擦除
 * @package ansies.csi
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
import std.core.Equatable

import ansies.core.*

/**@enum ClenaModel
 * @brief 清除模式
 * @details 定义文本屏幕的清除模式
 * - TOEND: 向后/右擦除
 * - TOBEGIN：向前/左擦除
 * - ENTIRE：全部擦除
 * - ALL：全部擦除并删除先前保存的信息
 * 
 * 实现接口：ToString、Parsable、Equatable
 */
public enum TCleanModel <: ToString & Parsable<TCleanModel> & Equatable<TCleanModel> {
    TOEND   |   ///< 到尾部
    TOBEGIN |   ///< 到头部
    ENTIRE  |   ///< 完整
    ALL         ///< 所有

    public func toString(): String {
        return match(this) {
            case TOEND      => "0"
            case TOBEGIN    => "1"
            case ENTIRE     => "2"
            case ALL        => "3"
        }
    }

    public operator func == (other: TCleanModel): Bool {
        return this.toString() == other.toString()
    }

    public static func parse(v: String): TCleanModel {
        return match(v) {
            case "0" => TOEND
            case "1" => TOBEGIN
            case "2" => ENTIRE
            case "3" => ALL
            case _   => throw IllegalArgumentException("名称不支持！")
        }
    }

    public static func tryParse(v: String): Option<TCleanModel> {
        try {
            return parse(v)
        } catch(_) {
            return None
        }
    }
}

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
    public static func clear(model: TCleanModel): String {
        csiBuilder("J", model.toString())
    }
    public static func clear(model: CleanModel): String { ED(model.toString()) }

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
    public static func clearLine(model: TCleanModel): String {
        var arg: String = model.toString()
        if (model != TCleanModel.TOBEGIN && model != TCleanModel.TOBEGIN && model != TCleanModel.ENTIRE) {
            arg = TCleanModel.ENTIRE.toString()
        }
        csiBuilder("K", arg)
    }
    public static func clearLine(model: CleanModel): String { 
        if (model == CleanModel.ALL) { return "" } else { EL(model.toString()) }
    }

    /**@fn scrollup
     * @brief 上滚屏幕
     *
     * @details 向上滚动屏幕，整页上滚给定的行数，新行添加在页面底部(not ANSI.SYS)
     * 
     * @param count 上滚行数  
     */
    public static func scrollUp(count: UInt16) {
        csiBuilder("S", count.toString())
    }
    public static func scrollUp(count: Int64) { SU(count.toString()) }

    /**@fn scrollup
     * @brief 下滚屏幕
     *
     * @details 向下滚动屏幕，整页下滚给定的行数，新行添加在页面顶部(not ANSI.SYS)
     * 
     * @param count 下滚行数  
     */
    public static func scrollDown(count: UInt16) {
        csiBuilder("T", count.toString())
    }
    public static func scrollDown(count: Int64) { SD(count.toString()) }

    public static func scrollLeft(count: Int64) { SL(count.toString()) }

    public static func scrollRight(count: Int64) { SR(count.toString()) }
}
