package ansies.helpers

import std.collection.ArrayList
import ansies.core.{SGR, AnsiColor, AnsiStyle}

public class TextStyle <: Equatable<TextStyle> {
    private var value: UInt8 = 0

    public var foreground: ?AnsiColor = None
    public var background: ?AnsiColor = None

    public init(fg!: ?AnsiColor = None, bg!: ?AnsiColor = None, styles!: Array<AnsiStyle> = []) {
        value = 0
        this.foreground = fg
        this.background = bg
        addStyle(styles)
    }

    public func reset(): Unit {
        value = 0
        foreground = None
        background = None
    }

    public func isNone(): Bool {
        value == 0 && foreground.isNone() && background.isNone()
    }

    public func getStyles(): Array<AnsiStyle> {
        let result = ArrayList<AnsiStyle>()
        for (i in [1u8, 2u8, 4u8, 8u8, 16u8, 32u8, 64u8, 128u8]) {
            match(value & i) {
                case 1   => result.add(AnsiStyle.ITALIC)
                case 2   => result.add(AnsiStyle.BOLD)
                case 4   => result.add(AnsiStyle.DELETEDLINE)
                case 8   => result.add(AnsiStyle.UNDERLINE)
                case 16  => result.add(AnsiStyle.BLINK)
                case 32  => result.add(AnsiStyle.REVERSE)
                case 64  => result.add(AnsiStyle.DIM)
                case 128 => result.add(AnsiStyle.STRIKETHROUGH)
                case _   => continue
            }
        }
        result.toArray()
    }

    public func addStyle(styles: Array<AnsiStyle>): Unit {
        var x = 0u8
        for(style in styles) {
            x += match(style) {
                case ITALIC         => 1
                case BOLD           => 2
                case DELETEDLINE    => 4
                case UNDERLINE      => 8
                case BLINK          => 16
                case REVERSE        => 32
                case DIM            => 64
                case STRIKETHROUGH  => 128
            }
        }
        value |= x
    }

    public func removeStyle(styles: Array<AnsiStyle>): Unit {
        var x = 0u8
        for(style in styles) {
            x += match(style) {
                case ITALIC         => 1
                case BOLD           => 2
                case DELETEDLINE    => 4
                case UNDERLINE      => 8
                case BLINK          => 16
                case REVERSE        => 32
                case DIM            => 64
                case STRIKETHROUGH  => 128
            }
        }
        value &= !x
    }

    public func clearStyles(): Unit {
       value = 0
    }

    public operator func ==(ot: TextStyle): Bool {
        value == ot.value && foreground == ot.foreground && background == ot.background
    }


    public func toEscapedString(): String {
        let args = ArrayList<String>()
        if (let Some(color) <- foreground) {
            args.add(all: color.toEscapedCode(background: false).map({x => x.toString()}))
        }
        if (let Some(color) <- background) {
            args.add(all: color.toEscapedCode(background: true).map({x => x.toString()}))
        }

        for (s in getStyles()) {
            args.add(s.toEscapedCode(isSet: true).toString())
        }

        if (args.isEmpty()) {
            ""
        } else {
            SGR(args.toArray())
        }
    }

    public static func setDefaultBackground(): String {
        SGR(AnsiColor.Default.toEscapedCode(background: true).map({x => x.toString()}))
    }

    public static func setDefaultForeground(): String {
        SGR(AnsiColor.Default.toEscapedCode(background: false).map({x => x.toString()}))
    }

    public static func resetStyles(styles: Array<AnsiStyle>): String {
        let args = ArrayList<String>()
        for (s in styles) {
            args.add(s.toEscapedCode(isSet: false).toString())
        }
        if (args.isEmpty()) {
            ""
        } else {
            SGR(args.toArray())
        }
    }
}