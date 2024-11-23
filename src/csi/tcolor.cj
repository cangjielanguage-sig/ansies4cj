package ansies.csi

import std.convert.Parsable
import std.core.ToString
import std.core.StringBuilder

public enum TColor <: ToString & Parsable<TColor> {
    BLACK         |   //黑色
    RED           |   //红色
    GREEN         |   //绿色
    YELLOW        |   //黄色
    BLUE          |   //蓝色
    MAGENTA       |   //品红、桃红
    CYAN          |   //青色
    WHITE         |   //白色
    BRIGHTBLACK   |   //亮黑色
    BRIGHTRED     |   //亮红色
    BRIGHTGREEN   |   //亮绿色
    BRIGHTYELLOW  |   //亮黄色
    BRIGHTBLUE    |   //亮蓝色
    BRIGHTMAGENTA |   //亮品红、桃红
    BRIGHTCYAN    |   //亮青色
    BRIGHTWHITE       //亮白色

    public func toString(): String {
        return match(this) {
            case BLACK          => "BLACK"
            case RED            => "RED"
            case GREEN          => "GREEN"
            case YELLOW         => "YELLOW"
            case BLUE           => "BLUE"
            case MAGENTA        => "MAGENTA"
            case CYAN           => "CYAN"
            case WHITE          => "WHITE"
            case BRIGHTBLACK    => "BRIGHT BLACK"
            case BRIGHTRED      => "BRIGHT RED"
            case BRIGHTGREEN    => "BRIGHT REEN"
            case BRIGHTYELLOW   => "BRIGHT YELLOW"
            case BRIGHTBLUE     => "BRIGHT BLUE"
            case BRIGHTMAGENTA  => "BRIGHT MAGENTA"
            case BRIGHTCYAN     => "BRIGHT CYAN"
            case BRIGHTWHITE    => "BRIGHT HITE"
        }
    }

    public static func parse(v: String): TColor {
        var v1 = v
        if (v1.startsWith("TColor.")) {
            v1 = v1[7 .. v1.size]
        }
        return match(v1) {
            case "BLACK"          => BLACK
            case "RED"            => RED
            case "GREEN"          => GREEN
            case "YELLOW"         => YELLOW
            case "BLUE"           => BLUE
            case "MAGENTA"        => MAGENTA
            case "CYAN"           => CYAN
            case "WHITE"          => WHITE
            case "BRIGHTBLACK"    => BRIGHTBLACK
            case "BRIGHTRED"      => BRIGHTRED
            case "BRIGHTGREEN"    => BRIGHTGREEN
            case "BRIGHTYELLOW"   => BRIGHTYELLOW
            case "BRIGHTBLUE"     => BRIGHTBLUE
            case "BRIGHTMAGENTA"  => BRIGHTMAGENTA
            case "BRIGHTCYAN"     => BRIGHTCYAN
            case "BRIGHTWHITE"    => BRIGHTWHITE
            case _                => throw IllegalArgumentException("颜色名无定义！") 
        }
    }

    public static func tryParse(v: String): Option<TColor> {
        try {
            return parse(v)
        } catch(_) {
            return None
        }
    }

    public func toForeground(): String {
        return match(this) {
            case BLACK          => "30"
            case RED            => "31"
            case GREEN          => "32"
            case YELLOW         => "33"
            case BLUE           => "34"
            case MAGENTA        => "35"
            case CYAN           => "36"
            case WHITE          => "37"
            case BRIGHTBLACK    => "90"
            case BRIGHTRED      => "91"
            case BRIGHTGREEN    => "92"
            case BRIGHTYELLOW   => "93"
            case BRIGHTBLUE     => "94"
            case BRIGHTMAGENTA  => "95"
            case BRIGHTCYAN     => "96"
            case BRIGHTWHITE    => "97"
        }
    }

    public func toBackground(): String {
        return match(this) {
            case BLACK          => "40"
            case RED            => "41"
            case GREEN          => "42"
            case YELLOW         => "43"
            case BLUE           => "44"
            case MAGENTA        => "45"
            case CYAN           => "46"
            case WHITE          => "47"
            case BRIGHTBLACK    => "100"
            case BRIGHTRED      => "101"
            case BRIGHTGREEN    => "102"
            case BRIGHTYELLOW   => "103"
            case BRIGHTBLUE     => "104"
            case BRIGHTMAGENTA  => "105"
            case BRIGHTCYAN     => "106"
            case BRIGHTWHITE    => "107"
        }
    }
}

