/* 
Copyright (c) 2024 vchuoshen6
ansies4cj is licensed under Mulan PSL v2.
You can use this software according to the terms and conditions of the Mulan PSL v2.
You may obtain a copy of Mulan PSL v2 at:
         http://license.coscl.org.cn/MulanPSL2
THIS SOFTWARE IS PROVIDED ON AN "AS IS" BASIS, WITHOUT WARRANTIES OF ANY KIND, EITHER EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO NON-INFRINGEMENT, MERCHANTABILITY OR FIT FOR A PARTICULAR PURPOSE.
See the Mulan PSL v2 for more details.
*/

/**@file color.cj
 * @brief 颜色控制序列构造
 * @package ansies.csi
 * @details 
 * @author vchuoshen6(vchuoshen6@163.com)
 * @version 0.1.0
 * @date 2024.11.24
 * @copyright Copyright (C) 2024 by vchuoshen6.
 * @since 0.55.3
 */

package ansies.csi

///< 控制功能名称
let CORLORFUNCTION = "m"

/**@class Color
 * @brief 颜色控制序列构造器
 * 
 * 以给定的参数，构造颜色控制转义序列，支持前景色、背景色的独立设置，以及3/4-bit颜色的前背景同时设置
 * @note 所有函数均以静态成员函数的形式定义
 */
public class Color {
    ///< 默认颜色控制序列
    public static func default(): String {
        builder(CORLORFUNCTION, "39")
    }

    ///< 颜色重置控制序列
    public static func reset(): String {
        builder(CORLORFUNCTION, "0")
    }
    
    /**@fn foreground
     * @brief 前景色控制序列生成函数
     * 
     * @details 以给定的前景色枚举值生成前景色控制序列
     * @param 前景色
     * @param 控制序列
     */
    public static func foreground(color: TColor): String {
        builder(CORLORFUNCTION, color.toForeground())
    }

    /**@fn foreground
     * @brief 前景色控制序列生成函数
     * 
     * @details 以给定的8bit数值生成前景色控制序列
     * @param 单字节表示的颜色值
     * @param 控制序列
     */
    public static func foreground(color: Byte): String {
        builder(CORLORFUNCTION, "38", "5", color.toString())
    }

    /**@fn foreground
     * @brief 前景色控制序列生成函数
     * 
     * @details 以给定的24bit颜色数据生成前景色控制序列
     * @param 红色分量
     * @param 绿色分量
     * @param 蓝色分量
     * @param 控制序列
     */
    public static func foreground(R: Byte, G: Byte, B: Byte): String {
        builder(CORLORFUNCTION, "38", "2", R.toString(), G.toString(), B.toString())
    }

    /**@fn background
     * @brief 背景色控制序列生成函数
     * 
     * @details 以给定的背景色枚举值生成前景色控制序列
     * @param 背景色
     * @param 控制序列
     */
    public static func background(color: TColor): String {
        builder(CORLORFUNCTION, color.toBackground())
    }

    /**@fn foreground
     * @brief 背景色控制序列生成函数
     * 
     * @details 以给定的8bit数值生成背景色控制序列
     * @param 单字节表示的颜色值
     * @param 控制序列
     */
    public static func background(color: Byte): String {
        builder(CORLORFUNCTION, "48", "5", color.toString())
    }

    /**@fn foreground
     * @brief 背景色控制序列生成函数
     * 
     * @details 以给定的24bit颜色数据生成背景色控制序列
     * @param 红色分量
     * @param 绿色分量
     * @param 蓝色分量
     * @param 控制序列
     */
    public static func background(R: Byte, G: Byte, B: Byte): String {
        builder(CORLORFUNCTION, "48", "2", R.toString(), G.toString(), B.toString())
    }

    /**@fn fbColor
     * @brief 前背景色控制序列生成函数
     * 
     * @details 以给定的前背景色枚举值生成前景色控制序列
     * @param 前景色
     * @param 背景色
     * @param 控制序列
     */
    public static func fbColor(f: TColor, b: TColor): String {
        builder(CORLORFUNCTION, f.toForeground(), b.toBackground())
    }
}