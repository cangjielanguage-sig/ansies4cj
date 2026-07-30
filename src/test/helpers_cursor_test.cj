package ansies.test

import std.unittest.testmacro.Test
import std.unittest.testmacro.Expect

import ansies.helpers.Cursor

@Test
public func cursorReset(): Unit {
    @Expect(Cursor.reset(), "\u{1b}[H")
}

@Test
public func cursorShowHide(): Unit {
    @Expect(Cursor.show(), "\u{1b}[?25h")
    @Expect(Cursor.hide(), "\u{1b}[?25l")
}

@Test
public func cursorMove(): Unit {
    @Expect(Cursor.up(5), "\u{1b}[5A")
    @Expect(Cursor.down(3), "\u{1b}[3B")
    @Expect(Cursor.forward(10), "\u{1b}[10C")
    @Expect(Cursor.back(4), "\u{1b}[4D")
}

@Test
public func cursorNextPrevious(): Unit {
    @Expect(Cursor.next(2), "\u{1b}[2E")
    @Expect(Cursor.previous(3), "\u{1b}[3F")
    @Expect(Cursor.nextLines(2), "\u{1b}[2E")
    @Expect(Cursor.previousLines(3), "\u{1b}[3F")
}

@Test
public func cursorToCol(): Unit {
    @Expect(Cursor.toCol(20), "\u{1b}[20G")
    @Expect(Cursor.horizontalAbsolute(20), "\u{1b}[20G")
}

@Test
public func cursorTo(): Unit {
    @Expect(Cursor.to(10, 5), "\u{1b}[10;5H")
    @Expect(Cursor.position(10, 5), "\u{1b}[10;5H")
}

@Test
public func cursorGoto(): Unit {
    @Expect(Cursor.goto(10, 5), "\u{1b}[10;5f")
    @Expect(Cursor.horizontalVerticalPosition(10, 5), "\u{1b}[10;5f")
}

@Test
public func cursorTab(): Unit {
    @Expect(Cursor.toPrevTab(2), "\u{1b}[2Z")
    @Expect(Cursor.toNextTab(3), "\u{1b}[3I")
}
