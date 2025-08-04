package ansies.utils

import std.collection.Set
import std.collection.HashSet
import std.env

import ansies.csi.TColor
import ansies.csi.Color
import ansies.csi.TStyle
import ansies.csi.Style
import ansies.csi.Cursor
import ansies.core.ColorName
import ansies.core.Modifier

///< 字符串功能扩展，颜色、样式设置，打印在指定位置等
public class ColorText {
    private var prefix: String = ""
    public var text: String = ""

    public init(v: String) {
        text = v
    }

    public func color(f: TColor, b: TColor): ColorText {
        prefix += Color.fbColor(f, b)
        return this
    }

    public func color(f: ColorName, b: ColorName): ColorText {
        prefix += Color.fbColor(f, b)
        return this
    }

    public func color(f: Byte, b: Byte): ColorText {
        prefix += Color.fbColor(f, b)
        return this
    }

    public func color(f: (Byte, Byte, Byte), b: (Byte, Byte, Byte)): ColorText {
        prefix += Color.fbColor(f, b)
        return this
    }

    public func foreground(c: TColor): ColorText {
        prefix += Color.foreground(c)
        return this
    }

    public func foreground(c: ColorName): ColorText {
        prefix += Color.foreground(c)
        return this
    }

    public func foreground(c: Byte): ColorText {
        prefix += Color.foreground(c)
        return this
    }

    public func foreground(r: Byte, g: Byte, b: Byte): ColorText {
        prefix += Color.foreground(r, g, b)
        return this
    }

    public func background(c: TColor): ColorText {
        prefix += Color.background(c)
        return this
    }

    public func background(c: ColorName): ColorText {
        prefix += Color.background(c)
        return this
    }

    public func background(c: Byte): ColorText {
        prefix += Color.background(c)
        return this
    }

    public func background(r: Byte, g: Byte, b: Byte): ColorText {
        prefix += Color.background(r, g, b)
        return this
    }

    public func styles(styleList: Array<TStyle>): ColorText {
        prefix += Style.styles(styleList)
        return this
    }

    public func styles(args: Array<Modifier>): ColorText {
        prefix += Style.set(HashSet<Modifier>(args))
        return this
    }

    public func styles(ss: Set<Modifier>): ColorText {
        prefix += Style.set(ss)
        return this
    }

    public func printAt(row: UInt16, col: UInt16): Unit {
        env.getStdOut().write(prefix + Cursor.to(Int64(row), Int64(col)) + text)
    }

    public func printRightAt(row: UInt16, col: UInt16): Unit {
        var start: Int64 = 0
        start = Int64(col) - text.size
        if (start < 0) {
            start = 0
        }
        printAt(row, UInt16(start))
    }
}