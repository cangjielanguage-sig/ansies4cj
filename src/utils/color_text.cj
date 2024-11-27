package ansies.utils

import ansies.csi.TColor
import ansies.csi.Color
import ansies.csi.TStyle
import ansies.csi.Style
import ansies.csi.Cursor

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

    public func color(f: Byte, b: Byte): ColorText {
        prefix += Color.foreground(f) + Color.background(b)
        return this
    }

    public func color(f: (Byte, Byte, Byte), b: (Byte, Byte, Byte)): ColorText {
        prefix += Color.foreground(f[0], f[1], f[2]) + Color.background(b[0], b[1], b[2])
        return this
    }

    public func foreground(c: TColor): ColorText {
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

    public func printAt(row: UInt16, col: UInt16): Unit {
        print(prefix + Cursor.position(row, col) + text)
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