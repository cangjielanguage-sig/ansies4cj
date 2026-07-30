package ansies.test

import std.unittest.testmacro.Test
import std.unittest.testmacro.Expect

import ansies.core.AnsiColor
import ansies.core.AnsiStyle
import ansies.utils.TextStyle

@Test
public func textStyleInit(): Unit {
    let ts = TextStyle()
    @Expect(ts.isNone(), true)
    @Expect(ts.getStyles().size, 0)
    @Expect(ts.foreground().isNone(), true)
}

@Test
public func textStyleInitWithParams(): Unit {
    let ts = TextStyle(fg: Option<AnsiColor>.Some(AnsiColor.Red), bg: Option<AnsiColor>.Some(AnsiColor.White), styles: [AnsiStyle.BOLD, AnsiStyle.ITALIC])
    @Expect(ts.foreground().isSome(), true)
    @Expect(ts.background().isSome(), true)
    @Expect(ts.getStyles().size, 2)
}

@Test
public func textStyleGetSetForeground(): Unit {
    let ts = TextStyle()
    ts.setForeground(Option<AnsiColor>.Some(AnsiColor.Red))
    @Expect(ts.foreground().isSome(), true)
    ts.setForeground(Option<AnsiColor>.None)
    @Expect(ts.foreground().isNone(), true)
}

@Test
public func textStyleGetSetBackground(): Unit {
    let ts = TextStyle()
    ts.setBackground(Option<AnsiColor>.Some(AnsiColor.Blue))
    @Expect(ts.background().isSome(), true)
}

@Test
public func textStyleAddRemoveStyles(): Unit {
    let ts = TextStyle()
    ts.addStyle([AnsiStyle.BOLD, AnsiStyle.ITALIC])
    @Expect(ts.isBold(), true)
    @Expect(ts.isItalic(), true)
    @Expect(ts.isUnderline(), false)
    ts.removeStyle([AnsiStyle.BOLD])
    @Expect(ts.isBold(), false)
    @Expect(ts.isItalic(), true)
}

@Test
public func textStyleIndividualStyleMethods(): Unit {
    let ts = TextStyle()
    ts.setBold(true); @Expect(ts.isBold(), true)
    ts.setItalic(true); @Expect(ts.isItalic(), true)
    ts.setUnderline(true); @Expect(ts.isUnderline(), true)
    ts.setDim(true); @Expect(ts.isDim(), true)
    ts.setBlink(true); @Expect(ts.isBlink(), true)
    ts.setReverse(true); @Expect(ts.isReverse(), true)
    ts.setStrikethrough(true); @Expect(ts.isStrikethrough(), true)
    ts.setConceal(true); @Expect(ts.isConceal(), true)
    ts.setDoubleUnderline(true); @Expect(ts.isDoubleUnderline(), true)
    ts.setOverline(true); @Expect(ts.isOverline(), true)
    ts.setFramed(true); @Expect(ts.isFramed(), true)
    ts.setEncircled(true); @Expect(ts.isEncircled(), true)
    ts.setSuperscript(true); @Expect(ts.isSuperscript(), true)
    ts.setSubscript(true); @Expect(ts.isSubscript(), true)
}

@Test
public func textStyleClearStyles(): Unit {
    let ts = TextStyle(styles: [AnsiStyle.BOLD, AnsiStyle.ITALIC])
    ts.clearStyles()
    @Expect(ts.getStyles().size, 0)
    @Expect(ts.isNone(), true)
}

@Test
public func textStyleReset(): Unit {
    let ts = TextStyle(fg: Option<AnsiColor>.Some(AnsiColor.Red), bg: Option<AnsiColor>.Some(AnsiColor.Blue), styles: [AnsiStyle.BOLD])
    ts.reset()
    @Expect(ts.foreground().isNone(), true)
    @Expect(ts.background().isNone(), true)
    @Expect(ts.isNone(), true)
}

@Test
public func textStyleEquality(): Unit {
    let a = TextStyle(fg: Option<AnsiColor>.Some(AnsiColor.Red), styles: [AnsiStyle.BOLD])
    let b = TextStyle(fg: Option<AnsiColor>.Some(AnsiColor.Red), styles: [AnsiStyle.BOLD])
    let c = TextStyle(fg: Option<AnsiColor>.Some(AnsiColor.Blue), styles: [AnsiStyle.BOLD])
    @Expect(a == b, true)
    @Expect(a == c, false)
}

@Test
public func textStyleToEscapedString(): Unit {
    let ts = TextStyle(fg: Option<AnsiColor>.Some(AnsiColor.Red), styles: [AnsiStyle.BOLD])
    @Expect(ts.toEscapedString(), "\u{1b}[31;1m")
}

@Test
public func textStyleCodableRoundtrip(): Unit {
    let ts = TextStyle(fg: Option<AnsiColor>.Some(AnsiColor.Red), bg: Option<AnsiColor>.Some(AnsiColor.White), styles: [AnsiStyle.BOLD, AnsiStyle.ITALIC])
    let v = ts.toInteger()
    let ts2 = TextStyle.fromInteger(v)
    @Expect(ts2.isBold(), true)
    @Expect(ts2.isItalic(), true)
}

@Test
public func textStyleCodableColors(): Unit {
    let ts = TextStyle(fg: Option<AnsiColor>.Some(AnsiColor.Color8b(42u8)))
    let v = ts.toInteger()
    let ts2 = TextStyle.fromInteger(v)
    @Expect(ts2.foreground().isSome(), true)
}
