package ansies.test

import std.unittest.testmacro.Test
import std.unittest.testmacro.Expect

import ansies.utils.StyledText
import ansies.core.AnsiColor
import ansies.core.AnsiStyle

// 说明：TextStyle 将颜色统一编码为 24 位 TrueColor RGB，
// 因此命名色（如 Red）会输出 38;2;R;G;B 序列而非 3/4-bit 码。

@Test
public func styledTextSimple(): Unit {
    let st = StyledText("Hello")
    @Expect(st.toString(), "Hello\u{1b}[0m")
}

@Test
public func styledTextForeground(): Unit {
    let st = StyledText("Hello").foreground("red")
    @Expect(st.toString(), "\u{1b}[38;2;128;0;0mHello\u{1b}[0m")
}

@Test
public func styledTextBackground(): Unit {
    let st = StyledText("Hello").background("blue")
    @Expect(st.toString(), "\u{1b}[48;2;0;0;128mHello\u{1b}[0m")
}

@Test
public func styledTextColor(): Unit {
    let st = StyledText("Hello").color("red", "white")
    @Expect(st.toString(), "\u{1b}[38;2;128;0;0;48;2;192;192;192mHello\u{1b}[0m")
}

@Test
public func styledTextBold(): Unit {
    let st = StyledText("Hello").bold()
    @Expect(st.toString(), "\u{1b}[1mHello\u{1b}[0m")
}

@Test
public func styledTextItalic(): Unit {
    let st = StyledText("Hello").italic()
    @Expect(st.toString(), "\u{1b}[3mHello\u{1b}[0m")
}

@Test
public func styledTextUnderline(): Unit {
    let st = StyledText("Hello").underline()
    @Expect(st.toString(), "\u{1b}[4mHello\u{1b}[0m")
}

@Test
public func styledTextMultiSegment(): Unit {
    let st = StyledText("Red ")
        .foreground("red").bold()
        .then("Blue ")
        .foreground("blue").italic()
        .then("Normal")
    let result = st.toString()
    @Expect(result.contains("\u{1b}[38;2;128;0;0;1m"), true)
    @Expect(result.contains("Red "), true)
    @Expect(result.contains("\u{1b}[38;2;0;0;128;3m"), true)
    @Expect(result.contains("Blue "), true)
    @Expect(result.contains("Normal"), true)
    @Expect(result.endsWith("\u{1b}[0m"), true)
}

@Test
public func styledTextStyles(): Unit {
    let st = StyledText("Hello").styles([AnsiStyle.BOLD, AnsiStyle.ITALIC])
    @Expect(st.toString(), "\u{1b}[3;1mHello\u{1b}[0m")
}

@Test
public func styledTextClear(): Unit {
    let st = StyledText("Hello").foreground("red")
    st.clear()
    @Expect(st.toString(), "")
}

@Test
public func styledTextColorOverloads(): Unit {
    let st1 = StyledText("Hello").foreground(AnsiColor.Red)
    @Expect(st1.toString(), "\u{1b}[38;2;128;0;0mHello\u{1b}[0m")

    let st2 = StyledText("Hello").foreground(200u8)
    @Expect(st2.toString(), "\u{1b}[38;2;255;0;215mHello\u{1b}[0m")

    let st3 = StyledText("Hello").foreground(0u8, 134u8, 139u8)
    @Expect(st3.toString(), "\u{1b}[38;2;0;134;139mHello\u{1b}[0m")
}

@Test
public func styledTextBackgroundOverloads(): Unit {
    let st1 = StyledText("Hello").background(AnsiColor.Blue)
    @Expect(st1.toString(), "\u{1b}[48;2;0;0;128mHello\u{1b}[0m")

    let st2 = StyledText("Hello").background(AnsiColor.IndexedColor(42u8))
    @Expect(st2.toString(), "\u{1b}[48;2;0;215;135mHello\u{1b}[0m")
}

@Test
public func styledTextColorOverloads2(): Unit {
    let st1 = StyledText("Hello").color(AnsiColor.Red, AnsiColor.White)
    @Expect(st1.toString(), "\u{1b}[38;2;128;0;0;48;2;192;192;192mHello\u{1b}[0m")

    let st2 = StyledText("Hello").color(200u8, 42u8)
    @Expect(st2.toString(), "\u{1b}[38;2;255;0;215;48;2;0;215;135mHello\u{1b}[0m")
}
