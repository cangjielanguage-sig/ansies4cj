package ansies.csi

import std.convert.Parsable
import std.core.ToString
import std.core.Equatable

public enum CleanModel <: ToString & Parsable<CleanModel> & Equatable<CleanModel> {
    TOEND   |
    TOBEGIN |
    ENTIRE  |
    ALL

    public func toString(): String {
        return match(this) {
            case TOEND      => "0"
            case TOBEGIN    => "1"
            case ENTIRE     => "2"
            case ALL        => "3"
        }
    }

    public operator func == (other: CleanModel): Bool {
        return this.toString() == other.toString()
    }

    public static func parse(v: String): CleanModel {
        return match(v) {
            case "0" => TOEND
            case "1" => TOBEGIN
            case "2" => ENTIRE
            case "3" => ALL
            case _   => throw IllegalArgumentException("名称不支持！")
        }
    }

    public static func tryParse(v: String): Option<CleanModel> {
        try {
            return parse(v)
        } catch(_) {
            return None
        }

    }
}

public class Screen {
    /*
    * 清屏
    *
    * Clears part of the screen. If n is 0 (or missing), clear from cursor to end of screen. 
    * If n is 1, clear from cursor to beginning of the screen. 
    * If n is 2, clear entire screen (and moves cursor to upper left on DOS ANSI.SYS). 
    * If n is 3, clear entire screen and delete all lines saved in the scrollback buffer (this feature was added for xterm and is supported by other terminal applications).
    */
    public static func clear(model: CleanModel): String {
        builder("J", model.toString())
    }

    /**
    *
    *
    * Erases part of the line. 
    * If n is 0 (or missing), clear from cursor to the end of the line. 
    * If n is 1, clear from cursor to beginning of the line. 
    * If n is 2, clear entire line. Cursor position does not change.
    */
    public static func clearLine(model: CleanModel): String {
        var arg: String = model.toString()
        if (model != CleanModel.TOBEGIN && model != CleanModel.TOBEGIN && model != CleanModel.ENTIRE) {
            arg = CleanModel.ENTIRE.toString()
        }
        builder("K", arg)
    }

    /**
    *
    *
    * Scroll whole page up by n (default 1) lines. New lines are added at the bottom. (not ANSI.SYS) 
    */
    public static func scrollUp(count: UInt16) {
        builder("S", count.toString())
    }

    /**
    *
    *
    * Scroll whole page down by n (default 1) lines. New lines are added at the top. (not ANSI.SYS) 
    */
    public static func scrollDown(count: UInt16) {
        builder("T", count.toString())
    }
}
