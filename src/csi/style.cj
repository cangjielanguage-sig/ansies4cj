/* 
Copyright (c) 2024 vchuoshen6
ansies4cj is licensed under Mulan PSL v2.
You can use this software according to the terms and conditions of the Mulan PSL v2.
You may obtain a copy of Mulan PSL v2 at:
         http://license.coscl.org.cn/MulanPSL2
THIS SOFTWARE IS PROVIDED ON AN "AS IS" BASIS, WITHOUT WARRANTIES OF ANY KIND, EITHER EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO NON-INFRINGEMENT, MERCHANTABILITY OR FIT FOR A PARTICULAR PURPOSE.
See the Mulan PSL v2 for more details.
*/

/**@file style.cj
 * @brief 文本样式控制序列生成器
 * @package ansies.csi
 * @details 
 * @author vchuoshen6(vchuoshen6@163.com)
 * @version 0.1.0
 * @date 2024.11.24
 * @copyright Copyright (C) 2024 by vchuoshen6.
 * @since 0.55.3
 */
 
package ansies.csi

import std.collection.Set

import ansies.core.CSI
import ansies.core.Modifier

///< 样式控制功能名称
let FUNCTIONNAME: String = "m"

/**@class Style
 * @breif 文本样式控制序列生成器
 */
public class Style {
    /**@fn styles
     * @brief 样式设置控制序列
     *
     * @details 以给定的样式列表，设定输出文本的样式
     * 
     * @param 样式列表
     */
    public static func styles(ss: Array<TStyle>): String {
        csiBuilder(FUNCTIONNAME, Array<String>(ss.size, {i => ss[i].toSetCode()}))
    }
    public static func set(ms: Set<Modifier>): String {
        if (ms.isEmpty()) { return "" }
        var seq: String = CSI
        for (m in ms.iterator()) {
            seq += m.toSetCode() + ";"
        }
        return seq[0 .. (seq.size - 1)] + "\u{6D}"
    }

    /**@fn styles
     * @brief 样式重置控制序列
     *
     * @details 以给定的样式列表，重置输出文本的样式
     * 
     * @param 样式列表
     */
    public static func unstyles(ss: Array<TStyle>): String {
        csiBuilder(FUNCTIONNAME, Array<String>(ss.size, {i => ss[i].toUnsetCode()}))
    }

    public static func unset(ms: Set<Modifier>): String {
        if (ms.isEmpty()) { return "" }
        var seq = CSI
        for (m in ms.iterator()) {
            seq += m.toResetCode() + ";"
        }
        return seq[0 .. (seq.size - 1)] + "\u{6D}"
    }
}