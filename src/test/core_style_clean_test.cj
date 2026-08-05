package ansies.test

import std.unittest.testmacro.Test
import std.unittest.testmacro.Expect

import ansies.core.{AnsiStyle, AnsiCleanModel, AnsiStyleSpec, AnsiParameterProvider}
import ansies.api.Style

// ====================== AnsiStyle ======================

@Test
public func styleParse(): Unit {
    @Expect(AnsiStyle.parse("BOLD") == AnsiStyle.BOLD, true)
    @Expect(AnsiStyle.parse("italic") == AnsiStyle.ITALIC, true)
    @Expect(AnsiStyle.parse("STRIKETHROUGH") == AnsiStyle.STRIKETHROUGH, true)
    @Expect(AnsiStyle.parse("DELETEDLINE") == AnsiStyle.STRIKETHROUGH, true)
    @Expect(AnsiStyle.parse("OVERLINE") == AnsiStyle.OVERLINE, true)
    @Expect(AnsiStyle.parse("CONCEAL") == AnsiStyle.CONCEAL, true)
    @Expect(AnsiStyle.parse("SUPERSCRIPT") == AnsiStyle.SUPERSCRIPT, true)
    @Expect(AnsiStyle.parse("SUBSCRIPT") == AnsiStyle.SUBSCRIPT, true)
}

@Test
public func styleTryParse(): Unit {
    @Expect(AnsiStyle.tryParse("BOLD").isSome(), true)
    @Expect(AnsiStyle.tryParse("UNKNOWN").isNone(), true)
}

@Test
public func styleToEscapedCode(): Unit {
    @Expect(AnsiStyleSpec(AnsiStyle.BOLD, isSet: true).parameters(), ["1"])
    @Expect(AnsiStyleSpec(AnsiStyle.DIM, isSet: true).parameters(), ["2"])
    @Expect(AnsiStyleSpec(AnsiStyle.ITALIC, isSet: true).parameters(), ["3"])
    @Expect(AnsiStyleSpec(AnsiStyle.UNDERLINE, isSet: true).parameters(), ["4"])
    @Expect(AnsiStyleSpec(AnsiStyle.BLINK, isSet: true).parameters(), ["5"])
    @Expect(AnsiStyleSpec(AnsiStyle.REVERSE, isSet: true).parameters(), ["7"])
    @Expect(AnsiStyleSpec(AnsiStyle.CONCEAL, isSet: true).parameters(), ["8"])
    @Expect(AnsiStyleSpec(AnsiStyle.STRIKETHROUGH, isSet: true).parameters(), ["9"])
    @Expect(AnsiStyleSpec(AnsiStyle.DELETEDLINE, isSet: true).parameters(), ["9"])
    @Expect(AnsiStyleSpec(AnsiStyle.DOUBLEUNDERLINE, isSet: true).parameters(), ["21"])
    @Expect(AnsiStyleSpec(AnsiStyle.FRAMED, isSet: true).parameters(), ["51"])
    @Expect(AnsiStyleSpec(AnsiStyle.ENCIRCLED, isSet: true).parameters(), ["52"])
    @Expect(AnsiStyleSpec(AnsiStyle.OVERLINE, isSet: true).parameters(), ["53"])
    @Expect(AnsiStyleSpec(AnsiStyle.SUPERSCRIPT, isSet: true).parameters(), ["73"])
    @Expect(AnsiStyleSpec(AnsiStyle.SUBSCRIPT, isSet: true).parameters(), ["74"])
}

@Test
public func styleToEscapedCodeReset(): Unit {
    @Expect(AnsiStyleSpec(AnsiStyle.BOLD, isSet: false).parameters(), ["21"])
    @Expect(AnsiStyleSpec(AnsiStyle.ITALIC, isSet: false).parameters(), ["23"])
    @Expect(AnsiStyleSpec(AnsiStyle.STRIKETHROUGH, isSet: false).parameters(), ["29"])
    @Expect(AnsiStyleSpec(AnsiStyle.DOUBLEUNDERLINE, isSet: false).parameters(), ["24"])
    @Expect(AnsiStyleSpec(AnsiStyle.FRAMED, isSet: false).parameters(), ["54"])
    @Expect(AnsiStyleSpec(AnsiStyle.OVERLINE, isSet: false).parameters(), ["55"])
    @Expect(AnsiStyleSpec(AnsiStyle.SUPERSCRIPT, isSet: false).parameters(), ["75"])
    @Expect(AnsiStyleSpec(AnsiStyle.SUBSCRIPT, isSet: false).parameters(), ["75"])
}

@Test
public func styleSetReset(): Unit {
    @Expect(Style.set(AnsiStyle.BOLD), "\u{1b}[1m")
    @Expect(Style.reset(AnsiStyle.BOLD), "\u{1b}[21m")
    @Expect(Style.set(AnsiStyle.OVERLINE), "\u{1b}[53m")
    @Expect(Style.reset(AnsiStyle.OVERLINE), "\u{1b}[55m")
}

@Test
public func styleEquality(): Unit {
    @Expect(AnsiStyle.BOLD == AnsiStyle.BOLD, true)
    @Expect(AnsiStyle.BOLD == AnsiStyle.ITALIC, false)
    @Expect(AnsiStyle.DELETEDLINE == AnsiStyle.DELETEDLINE, true)
    @Expect(AnsiStyle.DELETEDLINE == AnsiStyle.STRIKETHROUGH, false)
}

// ====================== AnsiCleanModel ======================

@Test
public func cleanParse(): Unit {
    @Expect(AnsiCleanModel.parse("TOEND") == AnsiCleanModel.TOEND, true)
    @Expect(AnsiCleanModel.parse("tobegin") == AnsiCleanModel.TOBEGIN, true)
    @Expect(AnsiCleanModel.parse("ENTIRE") == AnsiCleanModel.ENTIRE, true)
    @Expect(AnsiCleanModel.parse("ALL") == AnsiCleanModel.ALL, true)
}

@Test
public func cleanTryParse(): Unit {
    @Expect(AnsiCleanModel.tryParse("TOEND").isSome(), true)
    @Expect(AnsiCleanModel.tryParse("INVALID").isNone(), true)
}

@Test
public func cleanToEscapedCode(): Unit {
    @Expect(AnsiCleanModel.TOEND.parameters(), ["0"])
    @Expect(AnsiCleanModel.TOBEGIN.parameters(), ["1"])
    @Expect(AnsiCleanModel.ENTIRE.parameters(), ["2"])
    @Expect(AnsiCleanModel.ALL.parameters(), ["3"])
}
