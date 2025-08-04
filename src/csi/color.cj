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

import ansies.core.SGR
import ansies.core.Modifier
import ansies.core.ColorName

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
    public static func default(): String { SGR(Modifier.DefaultColor.toSetCode())}

    ///< 颜色重置控制序列
    public static func reset(): String { SGR("0") }
    
    /**@fn foreground
     * @brief 前景色控制序列生成函数
     * 
     * @details 以给定的前景色枚举值生成前景色控制序列
     * @param 前景色
     * @param 控制序列
     */
    public static func foreground(color: TColor): String {
        csiBuilder(CORLORFUNCTION, color.toForeground())
    }

    /**@fn background
     * @brief 背景色控制序列生成函数
     * 
     * @details 以给定的背景色枚举值生成前景色控制序列
     * @param 背景色
     * @param 控制序列
     */
    public static func background(color: TColor): String {
        csiBuilder(CORLORFUNCTION, color.toBackground())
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
        csiBuilder(CORLORFUNCTION, f.toForeground(), b.toBackground())
    }

    public static func foreground(color: Modifier): String { //这里需要注意使用的修饰符号
        if (Modifier.isColorModifier(color)) {
            return SGR(color.toSetCode())
        }
        return ""
    }

    /**@fn foreground
     * @brief 前景色控制序列生成函数
     * 
     * @details 以给定的前景色枚举值生成前景色控制序列
     * @param 前景色
     * @param 控制序列
     */
    public static func foreground(color: ColorName): String {
        return SGR(Modifier.FgColor(color).toSetCode())
    }

    /**@fn foreground
     * @brief 前景色控制序列生成函数
     * 
     * @details 以给定的8bit数值生成前景色控制序列
     * @param 单字节表示的颜色值
     * @param 控制序列
     */
    public static func foreground(color: Byte): String {
        if (color < 16) {
            SGR(Modifier.FgColor4(color).toSetCode())
        }
        return SGR(Modifier.FgColor8(color).toSetCode())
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
        SGR(Modifier.FgColor24(R, G, B).toSetCode())
    }


    public static func background(color: Modifier): String { //这里需要注意使用的修饰符号
        if (Modifier.isColorModifier(color)) {
            return SGR(color.toSetCode())
        }
        return ""
    }

    /**@fn background
     * @brief 背景色控制序列生成函数
     * 
     * @details 以给定的背景色枚举值生成前景色控制序列
     * @param 背景色
     * @param 控制序列
     */
    public static func background(color: ColorName): String {
        return SGR(Modifier.BgColor(color).toSetCode())
    }

    /**@fn foreground
     * @brief 背景色控制序列生成函数
     * 
     * @details 以给定的8bit数值生成背景色控制序列
     * @param 单字节表示的颜色值
     * @param 控制序列
     */
    public static func background(color: Byte): String {
        if (color < 16) {
            SGR(Modifier.BgColor4(color).toSetCode())
        }
        return SGR(Modifier.BgColor8(color).toSetCode())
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
        SGR(Modifier.BgColor24(R, G, B).toSetCode())
    }

    /**@fn fbColor
     * @brief 前背景色控制序列生成函数
     * 
     * @details 以给定的前背景色枚举值生成前景色控制序列
     * @param 前景色
     * @param 背景色
     * @param 控制序列
     */
    public static func fbColor(f: ColorName, b: ColorName): String {
        SGR(Modifier.BgColor(b).toSetCode(), Modifier.FgColor(f).toSetCode())
    }

    public static func fbColor(fg: Byte, bg: Byte): String {
        SGR(Modifier.BgColor8(bg).toSetCode(), Modifier.FgColor8(fg).toSetCode())
    }

    public static func fbColor(fg: (Byte, Byte, Byte), bg: (Byte, Byte, Byte)): String {
        SGR(Modifier.BgColor24(bg[0], bg[1], bg[2]).toSetCode(), Modifier.FgColor24(fg[0], fg[1], fg[2]).toSetCode())
    }

}