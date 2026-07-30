package ansies.test

import std.unittest.testmacro.Test
import std.unittest.testmacro.Expect

import ansies.core.{AnsiStyle, AnsiCleanModel, SGR}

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
    @Expect(AnsiStyle.BOLD.toEscapedCode(), 1u8)
    @Expect(AnsiStyle.DIM.toEscapedCode(), 2u8)
    @Expect(AnsiStyle.ITALIC.toEscapedCode(), 3u8)
    @Expect(AnsiStyle.UNDERLINE.toEscapedCode(), 4u8)
    @Expect(AnsiStyle.BLINK.toEscapedCode(), 5u8)
    @Expect(AnsiStyle.REVERSE.toEscapedCode(), 7u8)
    @Expect(AnsiStyle.CONCEAL.toEscapedCode(), 8u8)
    @Expect(AnsiStyle.STRIKETHROUGH.toEscapedCode(), 9u8)
    @Expect(AnsiStyle.DELETEDLINE.toEscapedCode(), 9u8)
    @Expect(AnsiStyle.DOUBLE_UNDERLINE.toEscapedCode(), 21u8)
    @Expect(AnsiStyle.FRAMED.toEscapedCode(), 51u8)
    @Expect(AnsiStyle.ENCIRCLED.toEscapedCode(), 52u8)
    @Expect(AnsiStyle.OVERLINE.toEscapedCode(), 53u8)
    @Expect(AnsiStyle.SUPERSCRIPT.toEscapedCode(), 73u8)
    @Expect(AnsiStyle.SUBSCRIPT.toEscapedCode(), 74u8)
}

@Test
public func styleToEscapedCodeReset(): Unit {
    @Expect(AnsiStyle.BOLD.toEscapedCode(isSet: false), 21u8)
    @Expect(AnsiStyle.ITALIC.toEscapedCode(isSet: false), 23u8)
    @Expect(AnsiStyle.STRIKETHROUGH.toEscapedCode(isSet: false), 29u8)
    @Expect(AnsiStyle.DOUBLE_UNDERLINE.toEscapedCode(isSet: false), 24u8)
    @Expect(AnsiStyle.FRAMED.toEscapedCode(isSet: false), 54u8)
    @Expect(AnsiStyle.OVERLINE.toEscapedCode(isSet: false), 55u8)
    @Expect(AnsiStyle.SUPERSCRIPT.toEscapedCode(isSet: false), 75u8)
    @Expect(AnsiStyle.SUBSCRIPT.toEscapedCode(isSet: false), 75u8)
}

@Test
public func styleSetReset(): Unit {
    @Expect(AnsiStyle.set(AnsiStyle.BOLD), "\u{1b}[1m")
    @Expect(AnsiStyle.reset(AnsiStyle.BOLD), "\u{1b}[21m")
    @Expect(AnsiStyle.set(AnsiStyle.OVERLINE), "\u{1b}[53m")
    @Expect(AnsiStyle.reset(AnsiStyle.OVERLINE), "\u{1b}[55m")
}

@Test
public func styleEquality(): Unit {
    @Expect(AnsiStyle.BOLD == AnsiStyle.BOLD, true)
    @Expect(AnsiStyle.BOLD == AnsiStyle.ITALIC, false)
    @Expect(AnsiStyle.DELETEDLINE == AnsiStyle.STRIKETHROUGH, true)
}

@Test
public func styleCodable(): Unit {
    @Expect(AnsiStyle.BOLD.toInteger(), 1u64)
    @Expect(AnsiStyle.OVERLINE.toInteger(), 53u64)
    @Expect(AnsiStyle.fromInteger(1u64) == AnsiStyle.BOLD, true)
    @Expect(AnsiStyle.fromInteger(53u64) == AnsiStyle.OVERLINE, true)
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
    @Expect(AnsiCleanModel.TOEND.toEscapedCode(), 0u8)
    @Expect(AnsiCleanModel.TOBEGIN.toEscapedCode(), 1u8)
    @Expect(AnsiCleanModel.ENTIRE.toEscapedCode(), 2u8)
    @Expect(AnsiCleanModel.ALL.toEscapedCode(), 3u8)
}

@Test
public func cleanCodable(): Unit {
    @Expect(AnsiCleanModel.TOEND.toInteger(), 0u64)
    @Expect(AnsiCleanModel.ALL.toInteger(), 3u64)
    @Expect(AnsiCleanModel.fromInteger(0u64) == AnsiCleanModel.TOEND, true)
    @Expect(AnsiCleanModel.fromInteger(3u64) == AnsiCleanModel.ALL, true)
}
