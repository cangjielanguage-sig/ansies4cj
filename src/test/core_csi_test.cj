package ansies.test

import std.unittest.testmacro.Test
import std.unittest.testmacro.Expect

import ansies.core.{CUU, CUD, CUF, CUB, CNL, CPL, CHA, CUP, CBT, CHT, HVP}
import ansies.core.{ED, EL, SU, SD, SL, SR}
import ansies.core.{SGR, SM, RM}
import ansies.core.{DECSTBM, DECSCUSR}

@Test
public func csiCursorFunctions(): Unit {
    @Expect(CUU(["5"]), "\u{1b}[5A")
    @Expect(CUD(["3"]), "\u{1b}[3B")
    @Expect(CUF(["10"]), "\u{1b}[10C")
    @Expect(CUB(["4"]), "\u{1b}[4D")
    @Expect(CNL(["2"]), "\u{1b}[2E")
    @Expect(CPL(["3"]), "\u{1b}[3F")
    @Expect(CHA(["20"]), "\u{1b}[20G")
    @Expect(CUP(["10", "5"]), "\u{1b}[10;5H")
    @Expect(HVP(["10", "5"]), "\u{1b}[10;5f")
    @Expect(CBT(["2"]), "\u{1b}[2Z")
    @Expect(CHT(["3"]), "\u{1b}[3I")
}

@Test
public func csiEraseFunctions(): Unit {
    @Expect(ED(["0"]), "\u{1b}[0J")
    @Expect(ED(["2"]), "\u{1b}[2J")
    @Expect(EL(["0"]), "\u{1b}[0K")
    @Expect(EL(["1"]), "\u{1b}[1K")
    @Expect(EL(["2"]), "\u{1b}[2K")
}

@Test
public func csiScrollFunctions(): Unit {
    @Expect(SU(["5"]), "\u{1b}[5S")
    @Expect(SD(["3"]), "\u{1b}[3T")
    @Expect(SL(["10"]), "\u{1b}[10 @")
    @Expect(SR(["10"]), "\u{1b}[10 A")
}

@Test
public func csiSGR(): Unit {
    @Expect(SGR(["0"]), "\u{1b}[0m")
    @Expect(SGR(["31"]), "\u{1b}[31m")
    @Expect(SGR(["31", "44"]), "\u{1b}[31;44m")
    @Expect(SGR(["1", "31"]), "\u{1b}[1;31m")
}

@Test
public func csiModeFunctions(): Unit {
    @Expect(SM(["?25"]), "\u{1b}[?25h")
    @Expect(RM(["?25"]), "\u{1b}[?25l")
    @Expect(SM(["?1049"]), "\u{1b}[?1049h")
    @Expect(RM(["?1049"]), "\u{1b}[?1049l")
}

@Test
public func csiDECFunctions(): Unit {
    @Expect(DECSTBM(["5", "20"]), "\u{1b}[5;20r")
    @Expect(DECSCUSR(["3"]), "\u{1b}[3 q")
}
