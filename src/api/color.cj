package ansies.api

/**@file color.cj
 * @brief 文本颜色控制序列封装（SGR）
 * @package ansies.api
 * @details 纯 SGR 前景/背景色控制，用于输出文本着色。
 *          终端窗口本身的颜色配置（默认前景色/背景色/光标色/调色板）见 Window 类。
 *          @note setDefaultForeground()/setDefaultBackground() 是恢复 SGR 默认色（SGR 39/49），
 *          非 OSC 终端颜色设置——后者见 Window.setDefaultForeground(r,g,b)。
 */
import ansies.core.{SGR, AnsiColor, AnsiColorSpec}

public class Color {
    /// 设置前景色（SGR 3x/38/9x）
    public static func foreground(color: AnsiColor): String {
        SGR(AnsiColorSpec(color, background: false).parameters())
    }

    /// 设置背景色（SGR 4x/48/10x）
    public static func background(color: AnsiColor): String {
        SGR(AnsiColorSpec(color, background: true).parameters())
    }

    /// 同时设置前景色与背景色（SGR）
    public static func setColor(bg: AnsiColor, fg: AnsiColor): String {
        SGR(AnsiColorSpec(bg, background: true).parameters().concat(AnsiColorSpec(fg, background: false).parameters()))
    }

    /// 恢复默认前景色（SGR 39）
    public static func setDefaultForeground(): String { SGR("39") }

    /// 恢复默认背景色（SGR 49）
    public static func setDefaultBackground(): String { SGR("49") }

    /// 恢复默认前景色与背景色（SGR 39;49）
    public static func setDefault(): String { SGR("39", "49") }
}