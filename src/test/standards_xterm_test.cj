package ansies.test

import std.unittest.testmacro.Test
import std.unittest.testmacro.Expect

import ansies.extensions.XTerm

@Test
public func xtermBracketedPaste(): Unit {
    @Expect(XTerm.enableBracketedPaste(), "\u{1b}[?2004h")
    @Expect(XTerm.disableBracketedPaste(), "\u{1b}[?2004l")
}

@Test
public func xtermFocusEvents(): Unit {
    @Expect(XTerm.enableFocusEvents(), "\u{1b}[?1004h")
    @Expect(XTerm.disableFocusEvents(), "\u{1b}[?1004l")
}

@Test
public func xtermSyncOutput(): Unit {
    @Expect(XTerm.enableSyncOutput(), "\u{1b}[?2026h")
    @Expect(XTerm.disableSyncOutput(), "\u{1b}[?2026l")
}

@Test
public func xtermMouse(): Unit {
    @Expect(XTerm.enableMouseNormal(), "\u{1b}[?1000h")
    @Expect(XTerm.disableMouseNormal(), "\u{1b}[?1000l")
    @Expect(XTerm.enableMouseSgr(), "\u{1b}[?1006h")
    @Expect(XTerm.disableMouseSgr(), "\u{1b}[?1006l")
}

@Test
public func xtermWindow(): Unit {
    @Expect(XTerm.reportWindowSize(), "\u{1b}[18t")
    @Expect(XTerm.reportWindowPixels(), "\u{1b}[14t")
    @Expect(XTerm.maximizeWindow(), "\u{1b}[9;1t")
    @Expect(XTerm.restoreWindow(), "\u{1b}[9;0t")
    @Expect(XTerm.minimizeWindow(), "\u{1b}[2t")
    @Expect(XTerm.raiseWindow(), "\u{1b}[5t")
    @Expect(XTerm.refreshWindow(), "\u{1b}[7t")
}
