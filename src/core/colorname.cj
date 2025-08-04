package ansies.core

import std.convert.Parsable

public enum ColorName <: Parsable<ColorName> & Equatable<ColorName> & ToString {
    | Black
    | Red
    | Green
    | Yellow
    | Blue
    | Magenta
    | Cyan
    | White
    | BrightBlack
    | BrightRed
    | BrightGreen
    | BrightYellow
    | BrightBlue
    | BrightMagenta
    | BrightCyan
    | BrightWhite

    public func toCode(): Byte {
        match(this) {
            case Black      => 30
            case Red        => 31
            case Green      => 32
            case Yellow     => 33
            case Blue       => 34
            case Magenta    => 35
            case Cyan       => 36
            case White      => 37
            case BrightBlack      => 90
            case BrightRed        => 91
            case BrightGreen      => 92
            case BrightYellow     => 93
            case BrightBlue       => 94
            case BrightMagenta    => 95
            case BrightCyan       => 96
            case BrightWhite      => 97
        }
    }

    public func toForeground(): String {
        return toCode().toString()
    }

    public func toBackground(): String {
        return (this.toCode() + 10).toString()
    }

    public static func tryParse(v: String): Option<ColorName> {
        match(v) {
            case "Black"    => Black
            case "Red"      => Red
            case "Green"    => Green
            case "Yellow"   => Yellow
            case "Magenta"  => Magenta
            case "Cyan"     => Cyan
            case "White"    => White
            case "BrightBlack"    => Black
            case "BrightRed"      => Red
            case "BrightGreen"    => Green
            case "BrightYellow"   => Yellow
            case "BrightMagenta"  => Magenta
            case "BrightCyan"     => Cyan
            case "BrightWhite"    => White
            case _          => None
        }
    }

    public static func parse(v: String): ColorName {
        if (let Some(name) <- tryParse(v)) {
            return name
        }
        throw(IllegalArgumentException())
    }

    public operator func ==(that: ColorName): Bool {
        return this.toCode() == that.toCode()
    }

    public func toString(): String {
        match(this) {
            case Black      => "Black"
            case Red        => "Red"
            case Green      => "Green"
            case Yellow     => "Yellow"
            case Blue       => "Blue"
            case Magenta    => "Magenta"
            case Cyan       => "Cyan"
            case White      => "WHITE"
            case BrightBlack      => "BrightBlack"
            case BrightRed        => "BrightRed"
            case BrightGreen      => "BrightGreen"
            case BrightYellow     => "BrightYellow"
            case BrightBlue       => "BrightBlue"
            case BrightMagenta    => "BrightMagenta"
            case BrightCyan       => "BrightCyan"
            case BrightWhite      => "BrightWHITE"
        }
    }
}
