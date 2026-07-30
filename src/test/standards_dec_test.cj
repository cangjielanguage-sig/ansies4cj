package ansies.test

import std.unittest.testmacro.Test
import std.unittest.testmacro.Expect

import ansies.standards.DEC
import ansies.standards.DECCursorStyle

@Test
public func decShowHideCursor(): Unit {
    @Expect(DEC.showCursor(), "\u{1b}[?25h")
    @Expect(DEC.hideCursor(), "\u{1b}[?25l")
}

@Test
public func decCursorKeys(): Unit {
    @Expect(DEC.appCursorKeys(), "\u{1b}[?1h")
    @Expect(DEC.normalCursorKeys(), "\u{1b}[?1l")
}

@Test
public func decScreenModes(): Unit {
    @Expect(DEC.alternateScreen(), "\u{1b}[?1049h")
    @Expect(DEC.mainScreen(), "\u{1b}[?1049l")
    @Expect(DEC.reverseScreen(), "\u{1b}[?5h")
    @Expect(DEC.normalScreen(), "\u{1b}[?5l")
}

@Test
public func decScrollRegion(): Unit {
    @Expect(DEC.setScrollRegion(5, 20), "\u{1b}[5;20r")
    @Expect(DEC.resetScrollRegion(), "\u{1b}[r")
}

@Test
public func decCursorStyle(): Unit {
    @Expect(DEC.setCursorStyle(DECCursorStyle.BlinkBlock), "\u{1b}[1 q")
    @Expect(DEC.setCursorStyle(DECCursorStyle.SteadyUnderline), "\u{1b}[4 q")
    @Expect(DEC.resetCursorStyle(), "\u{1b}[0 q")
}

@Test
public func decCursorStyleEnum(): Unit {
    @Expect(DECCursorStyle.DefaultBlinkBlock.toCode(), 0u8)
    @Expect(DECCursorStyle.SteadyBar.toCode(), 6u8)
}
