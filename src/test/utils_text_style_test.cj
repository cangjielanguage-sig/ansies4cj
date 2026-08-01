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
    @Expect(ts.foreground.isNone(), true)
    @Expect(ts.background.isNone(), true)
}

@Test
public func textStyleInitWithParams(): Unit {
    let ts = TextStyle(fg: Some(AnsiColor.Red), bg: Some(AnsiColor.White), styles: [AnsiStyle.BOLD, AnsiStyle.ITALIC])
    @Expect(ts.foreground.isSome(), true)
    @Expect(ts.background.isSome(), true)
    @Expect(ts.getStyles().size, 2)
    @Expect(ts.bold, true)
    @Expect(ts.italic, true)
}

@Test
public func textStyleGetSetForeground(): Unit {
    let ts = TextStyle()
    ts.foreground = Some(AnsiColor.Red)
    @Expect(ts.foreground.isSome(), true)
    ts.foreground = None
    @Expect(ts.foreground.isNone(), true)
}

@Test
public func textStyleGetSetBackground(): Unit {
    let ts = TextStyle()
    ts.background = Some(AnsiColor.Blue)
    @Expect(ts.background.isSome(), true)
}

@Test
public func textStyleAddRemoveStyles(): Unit {
    let ts = TextStyle()
    ts.addStyle([AnsiStyle.BOLD, AnsiStyle.ITALIC])
    @Expect(ts.bold, true)
    @Expect(ts.italic, true)
    @Expect(ts.underLine, false)
    ts.removeStyle([AnsiStyle.BOLD])
    @Expect(ts.bold, false)
    @Expect(ts.italic, true)
}

@Test
public func textStyleIndividualStyleProps(): Unit {
    let ts = TextStyle()
    ts.italic = true; @Expect(ts.italic, true)
    ts.bold = true; @Expect(ts.bold, true)
    ts.underLine = true; @Expect(ts.underLine, true)
    ts.dim = true; @Expect(ts.dim, true)
    ts.blink = true; @Expect(ts.blink, true)
    ts.reverse = true; @Expect(ts.reverse, true)
    ts.strikeThrough = true; @Expect(ts.strikeThrough, true)
    ts.conceal = true; @Expect(ts.conceal, true)
    ts.DoubleUnderLine = true; @Expect(ts.DoubleUnderLine, true)
    ts.overLine = true; @Expect(ts.overLine, true)
    ts.framed = true; @Expect(ts.framed, true)
    ts.encircled = true; @Expect(ts.encircled, true)
    ts.superScript = true; @Expect(ts.superScript, true)
    ts.subScript = true; @Expect(ts.subScript, true)
}

@Test
public func textStyleClearStyles(): Unit {
    let ts = TextStyle(styles: [AnsiStyle.BOLD, AnsiStyle.ITALIC])
    ts.clearStyles()
    @Expect(ts.getStyles().size, 0)
    @Expect(ts.bold, false)
}

@Test
public func textStyleReset(): Unit {
    let ts = TextStyle(fg: Some(AnsiColor.Red), bg: Some(AnsiColor.Blue), styles: [AnsiStyle.BOLD])
    ts.reset()
    @Expect(ts.foreground.isNone(), true)
    @Expect(ts.background.isNone(), true)
    @Expect(ts.bold, false)
    @Expect(ts.isNone(), true)
}

@Test
public func textStyleEquality(): Unit {
    let a = TextStyle(fg: Some(AnsiColor.Red), styles: [AnsiStyle.BOLD])
    let b = TextStyle(fg: Some(AnsiColor.Red), styles: [AnsiStyle.BOLD])
    let c = TextStyle(fg: Some(AnsiColor.Blue), styles: [AnsiStyle.BOLD])
    @Expect(a == b, true)
    @Expect(a == c, false)
}

@Test
public func textStyleToEscapedString(): Unit {
    let ts = TextStyle(fg: Some(AnsiColor.Red), styles: [AnsiStyle.BOLD])
    @Expect(ts.toEscapedString(), "\u{1b}[38;2;128;0;0;1m")
}

@Test
public func textStyleRoundtrip(): Unit {
    let ts = TextStyle(fg: Some(AnsiColor.Red), bg: Some(AnsiColor.White), styles: [AnsiStyle.BOLD, AnsiStyle.ITALIC])
    let v = ts.toInteger()
    let ts2 = TextStyle.fromInteger(v)
    @Expect(ts2.bold, true)
    @Expect(ts2.italic, true)
    @Expect(ts2.foreground.isSome(), true)
    @Expect(ts2.background.isSome(), true)
}

@Test
public func textStyleIndexedColor(): Unit {
    let ts = TextStyle(fg: Some(AnsiColor.IndexedColor(42u8)))
    let v = ts.toInteger()
    let ts2 = TextStyle.fromInteger(v)
    @Expect(ts2.foreground.isSome(), true)
}
