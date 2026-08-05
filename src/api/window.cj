/* 
Copyright (c) 2024 vchuoshen6. Licensed under Mulan PSL v2.
*/

/**@file window.cj
 * @brief 终端窗口配置序列封装（OSC 0/1/2/4/10/11/12/52）
 * @package ansies.api
 * @details 纯函数静态方法，仅生成转义序列字符串，不写入 stdout。
 *          统一管理终端窗口的标题、默认颜色、调色板、剪贴板等设置。
 *          被 xterm/kitty/WezTerm/iTerm2/Windows Terminal/foot 等支持。
 * @note Color 类负责 SGR 文本着色（输出文本的颜色），Window 类负责终端窗口本身的配置（终端主题色、标题等）。
 */
package ansies.api

import ansies.core.{STITLE, SICON, SWINTITLE, SFGCOLOR, SBGCOLOR, SCURCOL, SPALETTE, SCLIPBRD}
import std.convert.Formattable

/**@class Window
 * @brief 终端窗口配置（OSC 序列）
 * @details 所有方法均为静态纯函数，仅生成转义序列，不写入 stdout。
 */
public class Window {
    //=== 窗口标题（OSC 0/1/2） ===//

    /// 设置窗口标题与图标标签（OSC 0）
    public static func setTitleAndIcon(title: String): String { STITLE([title]) }

    /// 设置图标标签（OSC 1）
    public static func setIconLabel(label: String): String { SICON([label]) }

    /// 设置窗口标题（OSC 2）
    public static func setWindowTitle(title: String): String { SWINTITLE([title]) }

    //=== 默认颜色（OSC 10/11/12） ===//

    /// 设置默认前景色（OSC 10 #rrggbb）
    /// @param r 红色分量（0-255）
    /// @param g 绿色分量（0-255）
    /// @param b 蓝色分量（0-255）
    public static func setDefaultForeground(r: UInt8, g: UInt8, b: UInt8): String {
        SFGCOLOR(["#${r.format("02x")}${g.format("02x")}${b.format("02x")}"])
    }

    /// 设置默认背景色（OSC 11 #rrggbb）
    /// @param r 红色分量（0-255）
    /// @param g 绿色分量（0-255）
    /// @param b 蓝色分量（0-255）
    public static func setDefaultBackground(r: UInt8, g: UInt8, b: UInt8): String {
        SBGCOLOR(["#${r.format("02x")}${g.format("02x")}${b.format("02x")}"])
    }

    /// 设置光标颜色（OSC 12 #rrggbb）
    /// @param r 红色分量（0-255）
    /// @param g 绿色分量（0-255）
    /// @param b 蓝色分量（0-255）
    public static func setCursorColor(r: UInt8, g: UInt8, b: UInt8): String {
        SCURCOL(["#${r.format("02x")}${g.format("02x")}${b.format("02x")}"])
    }

    //=== 调色板（OSC 4） ===//

    /// 设置调色板指定索引的颜色（OSC 4 ; idx ; #rrggbb）
    /// @param idx 调色板索引（0-255）
    /// @param r   红色分量
    /// @param g   绿色分量
    /// @param b   蓝色分量
    public static func setPaletteColor(idx: UInt8, r: UInt8, g: UInt8, b: UInt8): String {
        SPALETTE([idx.toString(), "#${r.format("02x")}${g.format("02x")}${b.format("02x")}"])
    }

    /// 重置调色板指定索引颜色（OSC 4 ; idx ; ?）
    /// @param idx 调色板索引（0-255）
    public static func resetPaletteColor(idx: UInt8): String {
        SPALETTE([idx.toString(), "?"])
    }

    //=== 剪贴板（OSC 52） ===//

    /// 复制 base64 文本到系统剪贴板（OSC 52 ; Pc ; Pd）
    /// @param base64 已编码的 Base64 文本
    /// @param clipboard 剪贴板选择（"" 默认，通常保持默认）
    public static func copyToClipboard(base64: String, clipboard!: String = ""): String {
        SCLIPBRD([clipboard, base64])
    }
}