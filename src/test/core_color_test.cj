package ansies.test

import std.convert.Parsable
import std.collection.HashMap
import std.unittest.testmacro.Test
import std.unittest.testmacro.Expect

import ansies.core.{AnsiColor, SGR}

@Test
public func colorParse(): Unit {
    @Expect(AnsiColor.parse("Black") == AnsiColor.Black, true)
    @Expect(AnsiColor.parse("RED") == AnsiColor.Red, true)
    @Expect(AnsiColor.parse("green") == AnsiColor.Green, true)
    @Expect(AnsiColor.parse("BRIGHTWHITE") == AnsiColor.BrightWhite, true)
    @Expect(AnsiColor.parse("Default") == AnsiColor.Default, true)
    @Expect(AnsiColor.parse("#96") == AnsiColor.Color8b(96u8), true)
    @Expect(AnsiColor.parse("(255,0,0)") == AnsiColor.Color24b(0xFF0000u32), true)
}

@Test
public func colorTryParse(): Unit {
    @Expect(AnsiColor.tryParse("Blue").isSome(), true)
    @Expect(AnsiColor.tryParse("InvalidColor").isNone(), true)
    @Expect(AnsiColor.tryParse("#1b").isSome(), true)
}

@Test
public func colorForegroundBackground(): Unit {
    @Expect(AnsiColor.foreground(AnsiColor.Red), "\u{1b}[31m")
    @Expect(AnsiColor.background(AnsiColor.Red), "\u{1b}[41m")
    @Expect(AnsiColor.foreground(AnsiColor.BrightGreen), "\u{1b}[92m")
    @Expect(AnsiColor.background(AnsiColor.BrightGreen), "\u{1b}[102m")
    @Expect(AnsiColor.foreground(AnsiColor.Default), "\u{1b}[39m")
    @Expect(AnsiColor.background(AnsiColor.Default), "\u{1b}[49m")
    @Expect(AnsiColor.foreground(AnsiColor.Color8b(42u8)), "\u{1b}[38;5;42m")
    @Expect(AnsiColor.background(AnsiColor.Color8b(42u8)), "\u{1b}[48;5;42m")
    @Expect(AnsiColor.foreground(AnsiColor.Color24b(0x00868B)), "\u{1b}[38;2;0;134;139m")
    @Expect(AnsiColor.background(AnsiColor.Color24b(0x00868B)), "\u{1b}[48;2;0;134;139m")
}

@Test
public func colorReset(): Unit {
    @Expect(AnsiColor.reset(), "\u{1b}[0m")
}

@Test
public func colorEquality(): Unit {
    @Expect(AnsiColor.Red == AnsiColor.Red, true)
    @Expect(AnsiColor.Red == AnsiColor.Blue, false)
    @Expect(AnsiColor.Color8b(10u8) == AnsiColor.Color8b(10u8), true)
    @Expect(AnsiColor.Color8b(10u8) == AnsiColor.Color8b(20u8), false)
    @Expect(AnsiColor.Color24b(0xFF0000) == AnsiColor.Color24b(0xFF0000), true)
}

@Test
public func colorCodable(): Unit {
    @Expect(AnsiColor.Red.toInteger(), 1u64)
    @Expect(AnsiColor.BrightRed.toInteger(), 9u64)
    @Expect(AnsiColor.Default.toInteger(), 16u64)
    @Expect(AnsiColor.fromInteger(1u64) == AnsiColor.Red, true)
    @Expect(AnsiColor.fromInteger(9u64) == AnsiColor.BrightRed, true)
    @Expect(AnsiColor.fromInteger(16u64) == AnsiColor.Default, true)
    @Expect(AnsiColor.fromInteger(0x100u64 | 42u64) == AnsiColor.Color8b(42u8), true)
}

@Test
public func colorCreateFrom(): Unit {
    let palette = HashMap<String, UInt32>([("MYRED", 0xFF0000)])
    let c = AnsiColor.createFrom("MYRED", palette)
    match(c) {
        case AnsiColor.Color24b(v) => @Expect(v, 0xFF0000u32)
        case _ => @Expect(false, true)
    }
}
