package ansies.helpers

import ansies.core.{SGR, AnsiColor}

public class Color {
    public static func background(color: AnsiColor): String {
        SGR(color.toEscapedCode(background: true).map({x => x.toString()}))
    }

    public static func foreground(color: AnsiColor): String {
        SGR(color.toEscapedCode(background: false).map({x => x.toString()}))
    }

    public static func setColor(bg: AnsiColor, fg: AnsiColor): String {
        SGR(bg.toEscapedCode(background: true).concat(fg.toEscapedCode()).map({x => x.toString()}))
    }

    public static func setDefaultBackground(): String {
        SGR("49")
    }

    public static func setDefaultForeground(): String {
        SGR("39")
    }

    public static func setDefault(): String {
        SGR("39", "49")
    }
}