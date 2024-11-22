package ansies.csi

public class Cursor {
    public static func reset(): String {
        builder("H")
    }

    public static func show(): String {
        builder("h", "?25")
    }

    public static func hide(): String {
        builder("l", "?25")
    }

    public static func up(offset: UInt16): String {
        builder("A", offset.toString())
    }

    public static func down(offset: UInt16): String {
        builder("B", offset.toString())
    }

    public static func forward(offset: UInt16): String {
        builder("C", offset.toString())
    }

    public static func back(offset: UInt16): String {
        builder("D", offset.toString())
    }

    public static func nextLines(count: UInt16): String {
        builder("E", count.toString())
    }

    public static func previousLines(count: UInt16): String {
        builder("F", count.toString())
    }

    public static func horizontalAbsolute(col: UInt16): String {
        builder("G", col.toString())
    }

    public static func position(row: UInt16, col: UInt16): String {
        builder("H", row.toString(), col.toString())
    }

    public static func horizontalVerticalPosition(row: UInt16, col: UInt16): String {
        builder("f", row.toString(), col.toString())
    }
}