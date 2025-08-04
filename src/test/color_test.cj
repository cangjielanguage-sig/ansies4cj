package ansies.test

import std.env
import std.unittest.*
import std.unittest.testmacro.Expect
import std.unittest.testmacro.Test
import std.collection.HashSet

import ansies.csi.Color
import ansies.csi.TColor
import ansies.csi.Cursor
import ansies.csi.TStyle
import ansies.csi.Style
import ansies.macros.color
import ansies.macros.styles
import ansies.utils.ColorText
import ansies.core.ColorName
import ansies.core.Modifier

@Test
public func corlorTest() {
    var seq = Color.fbColor(TColor.RED, TColor.BLUE)
    @Expect(seq, "\u{1b}[31;44m")
    seq = Color.fbColor(ColorName.Red, ColorName.Blue)
    @Expect(seq, "\u{1b}[44;31m")
}

@Test
public func cursorTest() {
    @Expect(Cursor.position(12, 24), "\u{1b}[12;24H")
    @Expect(Cursor.to(12, 24), "\u{1b}[12;24H")
}

@Test
public func color_macro_test() {
    @color(TColor.RED, TColor.BLUE)
    @color(TColor.YELLOW, TColor.GREEN)
    @color(230, 100)
    @color((23, 43,44), (33, 23, 88))
    @styles(Modifier.Bold, Modifier.Italic)
    print("this is a test.")

    @color(ColorName.Red, ColorName.Blue)
    @color(ColorName.Yellow, ColorName.Green)
    @color(230, 100)
    @color((23, 43,44), (33, 23, 88))
    @styles(Modifier.Bold, Modifier.Italic)
    print("this is a test.")
}
