package ansies.test

import std.unittest.*
import std.unittest.testmacro.Expect
import std.unittest.testmacro.Test

import ansies.csi.Color
import ansies.csi.TColor
import ansies.csi.Cursor
import ansies.csi.TStyle
import ansies.csi.Style

import ansies.macros.color
import ansies.macros.styles

import ansies.utils.ColorText

@Test
public func corlorTest() {
    let seq = Color.fbColor(TColor.RED, TColor.BLUE)
    @Expect(seq, "\u{1b}[31;44m")
}

@Test
public func cursorTest() {
    @Expect(Cursor.position(12, 24), "\u{1b}[12;24H")
}

@Test
public func color_macro_test() {
    @color(TColor.RED, TColor.BLUE)
    @color(YELLOW, GREEN)
    @color(230, 100)
    @color((23, 43,44), (33, 23, 88))
    @styles(TStyle.BOLD, TStyle.ITALIC)
    print("this is a test.")
}
