/* 
Copyright (c) 2024 vchuoshen6
ansies4cj is licensed under Mulan PSL v2.
You can use this software according to the terms and conditions of the Mulan PSL v2.
THIS SOFTWARE IS PROVIDED ON AN "AS IS" BASIS, WITHOUT WARRANTIES OF ANY KIND, EITHER EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO NON-INFRINGEMENT, MERCHANTABILITY OR FIT FOR A PARTICULAR PURPOSE.
See the Mulan PSL v2 for more details.
*/

/**@file color.cj
 * @brief 颜色控制序列构造
 * @package ansies.csi
 * @details 
 * @author vchuoshen6
 * @version 0.1.0
 * @date 2024.11.24
 * @copyright Copyright (C) 2024 by vchuoshen6.
 * @since 0.55.3
 */

package ansies.helpers

import ansies.core.{SGR, AnsiColor}

/**@class Colorize
 * @brief 颜色处理控制序列构造器
 * 
 * 以给定的参数，构造颜色控制转义序列，支持前景色、背景色的独立设置，以及3/4-bit颜色的前背景同时设置
 * @note 所有函数均以静态成员函数的形式定义
 */
public class Colorize {
    ///< 默认颜色控制序列
    public static func defaultForeground(): String { AnsiColor.foreground(AnsiColor.Default) }
    public static func defaultBackground(): String { AnsiColor.background(AnsiColor.Default) }

    ///< 颜色重置控制序列
    public static func reset(): String { SGR("0") }
    
    /**@fn foreground
     * @brief 前景色控制序列生成函数
     * 
     * @details 以给定的前景色枚举值生成前景色控制序列
     * @param 前景色
     * @param 控制序列
     */
    public static func foreground(color: AnsiColor): String {
        AnsiColor.foreground(color)
    }

    /**@fn background
     * @brief 背景色控制序列生成函数
     * 
     * @details 以给定的背景色枚举值生成前景色控制序列
     * @param 背景色
     * @param 控制序列
     */
    public static func background(color: AnsiColor): String {
        AnsiColor.background(color)
    }

    /**@fn foreground
     * @brief 16色前景色控制序列生成函数
     * 
     * @details 以给定的前景色枚举值生成前景色控制序列
     * @param 前景色
     * @param 控制序列
     */
    public static func foreground(color: String): String {
        AnsiColor.foreground(AnsiColor.parse(color))
    }

    /**@fn background
     * @brief 16色背景色控制序列生成函数
     * 
     * @details 以给定的前景色枚举值生成前景色控制序列
     * @param 背景色
     * @param 控制序列
     */
    public static func background(color: String): String {
        AnsiColor.background(AnsiColor.parse(color))
    }
    /**@fn foreground
     * @brief 前景色控制序列生成函数
     * 
     * @details 以给定的8bit数值生成前景色控制序列
     * @param 单字节表示的256色颜色值
     * @param 控制序列
     */
    public static func foreground(color: Byte): String {
        AnsiColor.foreground(AnsiColor.Color8b(color))
    }

    /**@fn foreground
     * @brief 背景色控制序列生成函数
     * 
     * @details 以给定的8bit数值生成背景色控制序列
     * @param 单字节表示的256色颜色值
     * @param 控制序列
     */
    public static func background(color: Byte): String {
        AnsiColor.background(AnsiColor.Color8b(color))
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
        AnsiColor.foreground(AnsiColor.Color24b(UInt32(R) << 16 | UInt32(G) << 8 | UInt32(B)))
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
        AnsiColor.background(AnsiColor.Color24b(UInt32(R) << 16 | UInt32(G) << 8 | UInt32(B)))
    }

    /**@fn fbColor
     * @brief 前背景色控制序列生成函数
     * 
     * @details 以给定的前背景色枚举值生成前景色控制序列
     * @param 前景色
     * @param 背景色
     * @param 控制序列
     */
    public static func fbColor(f: AnsiColor, b: AnsiColor): String {
        SGR(f.toEscapedCode(background: false).concat(b.toEscapedCode(background: true)).map({x => x.toString()}))
    }
    
    public static func fbColor(fg: String, bg: String): String {
        fbColor(AnsiColor.parse(fg), AnsiColor.parse(bg))
    }

    public static func fbColor(fg: Byte, bg: Byte): String {
        fbColor(AnsiColor.Color8b(fg), AnsiColor.Color8b(bg))
    }

    public static func fbColor(fg: (Byte, Byte, Byte), bg: (Byte, Byte, Byte)): String {
        let fgColor = AnsiColor.Color24b(UInt32(fg[0]) << 16 | UInt32(fg[1]) << 8 | UInt32(fg[2]))
        let bgColor = AnsiColor.Color24b(UInt32(bg[0]) << 16 | UInt32(bg[1]) << 8 | UInt32(bg[2]))
        fbColor(fgColor, bgColor)
    }

}