package ansies.csi

let CORLORFUNCTION = "m"
public class Color {
    public static func default(): String {
        builder(CORLORFUNCTION, "39")
    }

    public static func reset(): String {
        builder(CORLORFUNCTION, "0")
    }
    
    public static func foreground(color: TColor): String {
        builder(CORLORFUNCTION, color.toString())
    }

    public static func foreground(color: Byte): String {
        builder(CORLORFUNCTION, "38", "5", color.toString())
    }

    public static func foreground(R: Byte, G: Byte, B: Byte): String {
        builder(CORLORFUNCTION, "38", "2", R.toString(), G.toString(), B.toString())
    }

    public static func background(color: TColor): String {
        builder(CORLORFUNCTION, color.toString())
    }

    public static func background(color: Byte): String {
        builder(CORLORFUNCTION, "39", "5", color.toString())
    }

    public static func background(R: Byte, G: Byte, B: Byte): String {
        builder(CORLORFUNCTION, "39", "2", R.toString(), G.toString(), B.toString())
    }
    public static func fbColor(f: TColor, b: TColor): String {
        builder(CORLORFUNCTION, f.toForeground(), b.toBackground())
    }
}