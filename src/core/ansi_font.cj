package ansies.core

/**@file ansi_font.cj
 * @brief 字体选择控制序列生成（默认字体 / 替代字体 / 字符集选择）
 * @package ansies.core
 */

public class AnsiFont {
    ///< 字符集选择
    public static func selectCharset(code: AnsiCharsetCode): String { "${ESC}(${code}" }

    ///< 默认字体设置
    public static func default(): String { SGR("10") }

    // in class IllegalArgumentException
    // Primary(default) font；11~20: Alternative Font
    public static func setAlternateFont(v: Byte): String {
        if (v >= 10 && v < 20) {
            SGR(v.toString())
        } else {
            throw IllegalArgumentException("参数错误，不支持的备用字体代码！")
        }
    }
}