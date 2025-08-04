package ansies.core

///< 常用字符集代码
public enum CharsetCode <: ToString & Equatable<CharsetCode> {
    | ASCII         // 标准 ASCII（默认）
    | UK            // 英国 ASCII（ISO-646）
    | SPECIAL       // 特殊字符和线条绘制，DEC VT100 特殊图形字符（替代字符集）
    | ALT           // 替代字符集
    | ALT_SPECIAL   // 替代特殊字符集
    | TECHNICAL     // DEC 技术字符集

    public func toRune(): Rune {
        match(this) {
            case ASCII         => r'B'
            case UK            => r'A'
            case SPECIAL       => r'0'
            case ALT           => r'1'
            case ALT_SPECIAL   => r'2'
            case TECHNICAL     => r'='
        }
    }

    public func toString(): String {
        return String(toRune())
    }

    public operator func ==(that: CharsetCode): Bool {
        this.toRune() == that.toRune()
    }
}
