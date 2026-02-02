package ansies.test

import std.env
import std.unittest.TestClass
import std.unittest.Configuration
import std.unittest.TestSuite
import std.unittest.KeyFromTopLevel
import std.unittest.UnitTestCase
import std.unittest.expectEqual
import std.unittest.TestPackage
import std.unittest.testmacro.Expect
import std.unittest.testmacro.Test

import ansies.core.{SGR, AnsiStyle}
import ansies.helpers.Colorize
import ansies.helpers.Cursor
import ansies.macros.color
import ansies.macros.styles

@Test
public func corlorTest(): Unit {
    var seq = Colorize.fbColor("Red", "Blue")
    @Expect(seq, "\u{1b}[31;44m")
    seq = Colorize.fbColor("Blue", "Red")
    @Expect(seq, "\u{1b}[34;41m")
}

@Test
public func cursorTest(): Unit {
    @Expect(Cursor.position(12, 24), "\u{1b}[12;24H")
    @Expect(Cursor.to(12, 24), "\u{1b}[12;24H")
}

@Test
public func colorMacroTest(): Unit {
    @color("RED", "BLUE")
    @color("YELLOW", "GREEN")
    @color(230, 100)
    @color((23, 43,44), (33, 23, 88))
    @styles(AnsiStyle.BOLD, AnsiStyle.ITALIC)
    print("this is a test.")
}
