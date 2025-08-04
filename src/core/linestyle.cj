package ansies.core

public enum LineStyle <: ToString {
    | None
    | Single
    | Double
    | Curly
    | Dotted
    | Dashed

    public func toCode(): String {
        match(this) {
            case None       => "0"
            case Single     => "1"
            case Double     => "2"
            case Curly      => "3"
            case Dotted     => "4"
            case Dashed     => "5"
        }
    }

    public func toString(): String {
        match(this) {
            case None       => "None"
            case Single     => "Signal"
            case Double     => "Double"
            case Curly      => "Curly"
            case Dotted     => "Dotted"
            case Dashed     => "Dashed"
        }
    }
}