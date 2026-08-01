package ansies.core

/**@file ansi_charset_code.cj
 * @brief 字符集代码枚举 — 定义终端可切换的字符集（ASCII/DEC 线绘制等）
 * @package ansies.core
 */

///< 常用字符集代码
public enum AnsiCharsetCode <: ToString & Equatable<AnsiCharsetCode> {
    | ASCII         // 标准 ASCII（默认）
    | UK            // 英国 ASCII（ISO-646）
    | SPECIAL       // 特殊字符和线条绘制，DEC VT100 特殊图形字符（替代字符集）
    | ALT           // 替代字符集
    | ALTSPECIAL    // 替代特殊字符集
    | TECHNICAL     // DEC 技术字符集

    public func toRune(): Rune {
        match(this) {
            case ASCII         => r'B'
            case UK            => r'A'
            case SPECIAL       => r'0'
            case ALT           => r'1'
            case ALTSPECIAL    => r'2'
            case TECHNICAL     => r'='
        }
    }

    public func toString(): String {
        return String(toRune())
    }

    public operator func ==(that: AnsiCharsetCode): Bool {
        this.toRune() == that.toRune()
    }
}
