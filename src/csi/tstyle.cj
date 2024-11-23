package ansies.csi

import std.core.ToString
import std.convert.Parsable

public enum TStyle <: ToString & Parsable<TStyle>{
    BOLD        |
    BLUR        |
    ITALIC      |
    UNDERLINE   |
    BLINK       |
    INVERSE     |
    INVISIBLE   |
    DELETELINE  

    public func toString(): String {
        return match(this) {
            case BOLD           =>  "BOLD"
            case BLUR           =>  "BLUR"
            case ITALIC         =>  "ITALIC"
            case UNDERLINE      =>  "UNDERLINE"
            case BLINK          =>  "BLINK"
            case INVERSE        =>  "INVERSE"
            case INVISIBLE      =>  "INVISIBLE"
            case DELETELINE     =>  "DELETELINE"
        }
    }

    public static func parse(v: String): TStyle {
        var v1 = v
        if (v1.startsWith("TStyle.")) {
            v1 = v1[7 .. v1.size]
        }
        return match(v1) {
            case "BOLD"           => BOLD
            case "BLUR"           => BLUR
            case "ITALIC"         => ITALIC
            case "UNDERLINE"      => UNDERLINE
            case "BLINK"          => BLINK
            case "INVERSE"        => INVERSE
            case "INVISIBLE"      => INVISIBLE
            case "DELETELINE"     => DELETELINE
            case _                => throw IllegalArgumentException("样式名无定义！")
        }
    }

    public static func tryParse(v: String): Option<TStyle> {
        try {
            return parse(v)
        } catch(_) {
            return None
        }
    }

    public func toSetCode(): String {
        return match(this) {
            case BOLD           =>  "1"
            case BLUR           =>  "2"
            case ITALIC         =>  "3"
            case UNDERLINE      =>  "4"
            case BLINK          =>  "5"
            case INVERSE        =>  "7"
            case INVISIBLE      =>  "8"
            case DELETELINE     =>  "9"
        }
    }

    public func toUnsetCode(): String {
        return match(this) {
            case BOLD           =>  "22"
            case BLUR           =>  "22"
            case ITALIC         =>  "23"
            case UNDERLINE      =>  "24"
            case BLINK          =>  "25"
            case INVERSE        =>  "27"
            case INVISIBLE      =>  "28"
            case DELETELINE     =>  "29"
        }
    }
}
