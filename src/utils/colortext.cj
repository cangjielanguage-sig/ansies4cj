package ansies.utils

import std.collection.ArrayList
import std.env

import ansies.core.{SGR, AnsiColor, AnsiStyle}
import ansies.helpers.Cursor

///< 字符串功能扩展，颜色、样式设置，打印在指定位置等
public class ColorText <: ToString {
    private let prefix = ArrayList<Byte>()
    public var text: String = ""

    public init(v: String) {
        text = v
    }

    public func clear(): ColorText {
        prefix.clear()
        this
    }

    public func toString(): String {
        SGR(prefix.toArray().map<String>({d => d.toString()})) + text + SGR("0")
    }

    public func color(f: AnsiColor, b: AnsiColor): ColorText {
        prefix.add(all: f.toEscapedCode(background: false).concat(b.toEscapedCode(background: true)))
        this
    }

    public func color(f: String, b: String): ColorText {
        prefix.add(all: AnsiColor.parse(f).toEscapedCode(background: false).concat(AnsiColor.parse(b).toEscapedCode(background: true)))
        this
    }

    public func color(f: Byte, b: Byte): ColorText {
        prefix.add(all: AnsiColor.Color8b(f).toEscapedCode(background: false).concat(AnsiColor.Color8b(b).toEscapedCode(background: true)))
        this
    }

    public func color(f: (Byte, Byte, Byte), b: (Byte, Byte, Byte)): ColorText {
        let fg: UInt32 = UInt32(f[0]) << 16 | UInt32(f[1]) << 8 | UInt32(f[2])
        let bg: UInt32 = UInt32(b[0]) << 16 | UInt32(b[1]) << 8 | UInt32(b[2])
        prefix.add(all: AnsiColor.Color24b(fg).toEscapedCode(background: false).concat(AnsiColor.Color24b(bg).toEscapedCode(background: true)))
        this
    }

    public func foreground(c: AnsiColor): ColorText {
        prefix.add(all: c.toEscapedCode(background: false))
        this
    }

    public func foreground(c: String): ColorText {
        prefix.add(all: AnsiColor.parse(c).toEscapedCode(background: false))
        this
    }

    public func foreground(c: Byte): ColorText {
        prefix.add(all: AnsiColor.Color8b(c).toEscapedCode(background: false))
        this
    }

    public func foreground(r: Byte, g: Byte, b: Byte): ColorText {
        let c: UInt32 = UInt32(r) << 16 | UInt32(g) << 8 | UInt32(b)
        prefix.add(all: AnsiColor.Color24b(c).toEscapedCode(background: false))
        this
    }

    public func background(c: AnsiColor): ColorText {
        prefix.add(all: c.toEscapedCode(background: true))
        this
    }

    public func background(c: String): ColorText {
        prefix.add(all: AnsiColor.parse(c).toEscapedCode(background: true))
        this
    }

    public func background(c: Byte): ColorText {
        prefix.add(all: AnsiColor.Color8b(c).toEscapedCode(background: true))
        this
    }

    public func background(r: Byte, g: Byte, b: Byte): ColorText {
        let c: UInt32 = UInt32(r) << 16 | UInt32(g) << 8 | UInt32(b)
        prefix.add(all: AnsiColor.Color24b(c).toEscapedCode(background: true))
        this
    }

    public func styles(styleList: Array<AnsiStyle>): ColorText {
        for (style in styleList) {
            prefix.add(style.toEscapedCode(isSet: true))
        }
        this
    }

    public func resetStyles(styleList: Array<AnsiStyle>): ColorText {
        for (style in styleList) {
            prefix.add(style.toEscapedCode(isSet: false))
        }
        this
    }

    public func printAt(row: UInt16, col: UInt16): Unit {
        env.getStdOut().write(Cursor.to(Int64(row), Int64(col)) + toString())
    }
}