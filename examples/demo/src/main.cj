/**
 * @file main.cj
 * @brief ansies 包功能演示 — 颜色/样式/光标/屏幕/扩展
 *
 * 运行：
 *   cd examples/demo && cjpm run
 */

package cjDemo

import std.env
import ansies.core.{SGR, AnsiColor, AnsiStyle, AnsiCleanModel}
import ansies.helpers.Cursor
import ansies.helpers.Screen
import ansies.utils.StyledText
import ansies.utils.TextStyle
import ansies.standards.DEC
import ansies.standards.DECCursorStyle

// ====================== 颜色演示 ======================

func demoColors(): Unit {
    println("\n=== 标准16色 ===")
    for (c in [AnsiColor.Black, AnsiColor.Red, AnsiColor.Green, AnsiColor.Yellow,
               AnsiColor.Blue, AnsiColor.Magenta, AnsiColor.Cyan, AnsiColor.White]) {
        env.getStdOut().write(AnsiColor.background(c) + "  " + c.toString() + "  " + AnsiColor.reset() + " ")
    }
    println()

    println("\n=== 高强度色 ===")
    for (c in [AnsiColor.BrightBlack, AnsiColor.BrightRed, AnsiColor.BrightGreen,
               AnsiColor.BrightYellow, AnsiColor.BrightBlue, AnsiColor.BrightMagenta,
               AnsiColor.BrightCyan, AnsiColor.BrightWhite]) {
        env.getStdOut().write(AnsiColor.background(c) + "  " + c.toString() + "  " + AnsiColor.reset() + " ")
    }
    println()

    println("\n=== 256色（前72色） ===")
    for (cv in 0 .. 72) {
        if (cv % 24 == 0 && cv > 0) { println() }
        env.getStdOut().write(AnsiColor.background(AnsiColor.Color8b(UInt8(cv))) + " " + cv.toString() + " " + AnsiColor.reset())
    }
    println()

    println("\n=== 真彩色 ===")
    env.getStdOut().write(AnsiColor.background(AnsiColor.Color24b(0x00868B)) + " 0x00868B " + AnsiColor.reset() + "  ")
    env.getStdOut().write(AnsiColor.foreground(AnsiColor.Color24b(0xFF4500)) + " 0xFF4500 " + AnsiColor.reset())
    println()
}

// ====================== 样式演示 ======================

func demoStyles(): Unit {
    println("\n=== 文本样式 ===")
    for (s in [AnsiStyle.BOLD, AnsiStyle.DIM, AnsiStyle.ITALIC, AnsiStyle.UNDERLINE,
               AnsiStyle.BLINK, AnsiStyle.REVERSE, AnsiStyle.STRIKETHROUGH,
               AnsiStyle.OVERLINE, AnsiStyle.DOUBLE_UNDERLINE]) {
        env.getStdOut().write(AnsiStyle.set(s) + s.toString() + AnsiStyle.reset(s) + "  ")
    }
    println()

    println("\n=== 组合样式 ===")
    env.getStdOut().write(SGR(["1", "31", "44"]) + " 粗体+红字+蓝底 " + SGR(["0"]))
    println()
}

// ====================== StyledText 演示 ======================

func demoStyledText(): Unit {
    println("\n=== StyledText 多段样式 ===")
    let st = StyledText(" 红色粗体 ")
        .color("white", "red").bold()
        .then(" 蓝色斜体 ")
        .color("white", "blue").italic()
        .then(" 默认 ")
    env.getStdOut().write(st.toString())
    println()
}

// ====================== TextStyle 演示 ======================

func demoTextStyle(): Unit {
    println("\n=== TextStyle 编码 ===")
    let ts = TextStyle(fg: Some(AnsiColor.Red), bg: Some(AnsiColor.White),
                       styles: [AnsiStyle.BOLD, AnsiStyle.ITALIC])
    println("样式序列: " + ts.toEscapedString())
    let v = ts.toInteger()
    let ts2 = TextStyle.fromInteger(v)
    println("编码往返: " + ts2.toEscapedString())
    println("一致: " + (ts == ts2).toString())
}

// ====================== 光标演示 ======================

func demoCursor(): Unit {
    println("\n=== 光标控制 ===")
    env.getStdOut().write(Cursor.to(3, 30))
    env.getStdOut().write(AnsiColor.foreground(AnsiColor.Green) + "← 这里" + AnsiColor.reset())
    env.getStdOut().write(Cursor.down(1))
    println("(上一行通过 Cursor 定位)")
}

// ====================== 屏幕演示 ======================

func demoScreen(): Unit {
    println("\n=== 屏幕控制 ===")
    env.getStdOut().write("当前行擦除演示: ")
    env.getStdOut().write(AnsiColor.foreground(AnsiColor.Red) + "这些文字将被擦除" + AnsiColor.reset())
    env.getStdOut().write(Screen.clearLine(AnsiCleanModel.TOEND))
    println(" (已擦除)")

    env.getStdOut().write(Screen.scrollDown(3))
    println("屏幕下滚3行")
    env.getStdOut().write(Screen.scrollUp(3))
    println("屏幕上滚3行")
}

// ====================== DEC 演示 ======================

func demoDEC(): Unit {
    println("\n=== DEC 光标形状 ===")
    env.getStdOut().write("方块闪烁: " + DEC.setCursorStyle(DECCursorStyle.BlinkBlock))
    env.getStdOut().write("\n恢复默认: " + DEC.resetCursorStyle())
    println()
}

// ====================== 入口 ======================

main() {
    println("╔══════════════════════════════╗")
    println("║   ansies 包功能演示 v1.2.0  ║")
    println("╚══════════════════════════════╝")

    demoColors()
    demoStyles()
    demoStyledText()
    demoTextStyle()
    demoCursor()
    demoScreen()
    demoDEC()

    println("\n演示结束。")
}
