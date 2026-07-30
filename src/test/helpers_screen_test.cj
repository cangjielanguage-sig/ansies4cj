package ansies.test

import std.unittest.testmacro.Test
import std.unittest.testmacro.Expect

import ansies.core.AnsiCleanModel
import ansies.helpers.Screen

@Test
public func screenClear(): Unit {
    @Expect(Screen.clear(AnsiCleanModel.ENTIRE), "\u{1b}[2J")
    @Expect(Screen.clear(AnsiCleanModel.ALL), "\u{1b}[3J")
    @Expect(Screen.clear(), "\u{1b}[3J")
}

@Test
public func screenClearLine(): Unit {
    @Expect(Screen.clearLine(AnsiCleanModel.TOEND), "\u{1b}[0K")
    @Expect(Screen.clearLine(AnsiCleanModel.TOBEGIN), "\u{1b}[1K")
    @Expect(Screen.clearLine(AnsiCleanModel.ENTIRE), "\u{1b}[2K")
    @Expect(Screen.clearLine(), "\u{1b}[2K")
}

@Test
public func screenScroll(): Unit {
    @Expect(Screen.scrollUp(5), "\u{1b}[5S")
    @Expect(Screen.scrollDown(3), "\u{1b}[3T")
    @Expect(Screen.scrollLeft(10), "\u{1b}[10 @")
    @Expect(Screen.scrollRight(10), "\u{1b}[10 A")
}
