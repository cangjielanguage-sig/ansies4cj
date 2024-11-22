package ansies.test

import std.unittest.*
import std.unittest.testmacro.Expect
import std.unittest.testmacro.Test

import ansies.csi.Color
import ansies.csi.TColor
import ansies.csi.Cursor

@Test
public func corlorTest() {
    let seq = Color.fbColor(TColor.RED, TColor.BLUE)
    print(seq + "dddddd")
    @Expect(seq, "\u{1b}[31;34m")
}

@Test
public func cursorTest() {
    @Expect(Cursor.position(12, 24), "\u{1b}[12;24H")
}