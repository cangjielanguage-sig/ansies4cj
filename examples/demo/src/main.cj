/**
 * @file main.cj
 * @brief ansies 包功能演示 — 颜色/样式/光标/屏幕/扩展
 *
 * 运行：
 *   cd examples/demo && cjpm run
 */

package cjDemo

import std.env
import std.process.*
import ansies.core.{SGR, AnsiColor, AnsiStyle, AnsiCleanModel, DSR, XTWINOPTS}
import ansies.dec.{Color, Style, Cursor, Screen, DECCursorStyle}
import ansies.utils.StyledText
import ansies.utils.TextStyle
import ansies.terminal.{parseCpr, parseWindowSize}

// ====================== 颜色演示 ======================

func demoColors(): Unit {
    println("\n=== 标准16色 ===")
    for (c in [AnsiColor.Black, AnsiColor.Red, AnsiColor.Green, AnsiColor.Yellow,
               AnsiColor.Blue, AnsiColor.Magenta, AnsiColor.Cyan, AnsiColor.White]) {
        env.getStdOut().write(Color.background(c) + "  " + c.toString() + "  " + SGR("0") + " ")
    }
    println()

    println("\n=== 高强度色 ===")
    for (c in [AnsiColor.BrightBlack, AnsiColor.BrightRed, AnsiColor.BrightGreen,
               AnsiColor.BrightYellow, AnsiColor.BrightBlue, AnsiColor.BrightMagenta,
               AnsiColor.BrightCyan, AnsiColor.BrightWhite]) {
        env.getStdOut().write(Color.background(c) + "  " + c.toString() + "  " + SGR("0") + " ")
    }
    println()

    println("\n=== 256色（前72色） ===")
    for (cv in 0 .. 72) {
        if (cv % 24 == 0 && cv > 0) { println() }
        env.getStdOut().write(Color.background(AnsiColor.IndexedColor(UInt8(cv))) + " " + cv.toString() + " " + SGR("0"))
    }
    println()

    println("\n=== 真彩色 ===")
    env.getStdOut().write(Color.background(AnsiColor.parse("#00868B")) + " #00868B " + SGR("0") + "  ")
    env.getStdOut().write(Color.foreground(AnsiColor.parse("#FF4500")) + " #FF4500 " + SGR("0"))
    println()
}

// ====================== 样式演示 ======================

func demoStyles(): Unit {
    println("\n=== 文本样式 ===")
    for (s in [AnsiStyle.BOLD, AnsiStyle.DIM, AnsiStyle.ITALIC, AnsiStyle.UNDERLINE,
               AnsiStyle.BLINK, AnsiStyle.REVERSE, AnsiStyle.STRIKETHROUGH,
               AnsiStyle.OVERLINE, AnsiStyle.DOUBLE_UNDERLINE]) {
        env.getStdOut().write(Style.set(s) + s.toString() + Style.reset(s) + "  ")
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
    // 转义序列在终端中不可见，转义后以文本形式展示
    println("样式序列: " + ts.toEscapedString().replace("\u{1b}", "ESC"))
    let v = ts.toInteger()
    let ts2 = TextStyle.fromInteger(v)
    println("编码往返: " + ts2.toEscapedString().replace("\u{1b}", "ESC"))
    println("一致: " + (ts == ts2).toString())
}

// ====================== 光标演示 ======================

func demoCursor(): Unit {
    println("\n=== 光标控制 ===")
    env.getStdOut().write(Cursor.to(3, 30))
    env.getStdOut().write(Color.foreground(AnsiColor.Green) + "← 这里" + SGR("0"))
    env.getStdOut().write(Cursor.down(1))
    println("(上一行通过 Cursor 定位)")
}

// ====================== 屏幕演示 ======================

func demoScreen(): Unit {
    println("\n=== 屏幕控制 ===")
    env.getStdOut().write("当前行擦除演示: ")
    env.getStdOut().write(Color.foreground(AnsiColor.Red) + "这些文字将被擦除" + SGR("0"))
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
    env.getStdOut().write("方块闪烁: " + Cursor.setCursorStyle(DECCursorStyle.BlinkBlock))
    env.getStdOut().write("\n恢复默认: " + Cursor.resetCursorStyle())
    println()
}

// ====================== 终端交互查询演示 ======================
// 交互式查询的参考流程：
//   1. 向终端发送查询序列（写入 stdout）
//   2. 从 stdin 按字节读取终端的回复（CSI 回复不以换行结尾，
//      以最终字节如 R / t 结尾，故不能用 readln 否则需等回车）
//   3. 调用 terminal/ 的纯解析函数解析回复
// 注意：实际应用中应在此处暂停自己的 stdin 读取循环，
//       并设置超时保护，避免阻塞等待终端回复。

/// 按字节读取终端回复，直到遇到指定终止字符为止
/// @param terminator 终止字符（如 r'R'、r't'）
/// @return 读取到的完整回复字符串（含 ESC 前缀）
func readTerminalResponse(terminator: Rune): String {
    let result = StringBuilder()
    while (true) {
        let r = env.getStdIn().read()
        if (let Some(ch) <- r) {
            result.append(ch)
            if (ch == terminator) {
                break
            }
        } else {
            break  // EOF
        }
    }
    result.toString()
}

func demoInteraction(): Unit {
    println("\n=== 终端交互查询 ===")
    println("（请在真实终端中运行，以下查询需要终端回复）")

    // 关闭终端回显，避免查询序列与终端回复显示在屏幕上
    let echoOff = try {
        execute("stty", ["-echo"])
        true
    } catch(_) {
        false  // 非终端环境或 stty 不可用
    }

    try {
        // 1. 查询光标位置：发送 DSR(6) → 终端回复 \033[row;colR
        env.getStdOut().write(DSR(["6"]))
        env.getStdOut().flush()
        let cprRaw = readTerminalResponse(r'R')
        println("光标位置回复: " + cprRaw.replace("\u{1b}", "ESC"))
        if (let Some(pos) <- parseCpr(cprRaw)) {
            println("  解析结果: 行 " + pos.row.toString() + ", 列 " + pos.col.toString())
        }

        // 2. 查询窗口字符大小：发送 XTWINOPTS(18) → 终端回复 \033[8;rows;colst
        env.getStdOut().write(XTWINOPTS(["18"]))
        env.getStdOut().flush()
        let winRaw = readTerminalResponse(r't')
        println("窗口大小回复: " + winRaw.replace("\u{1b}", "ESC"))
        if (let Some(size) <- parseWindowSize(winRaw)) {
            println("  解析结果: " + size.rows.toString() + " 行 x " + size.cols.toString() + " 列")
        }
    } catch(_) {
        println("  当前环境无交互终端，跳过查询（请在真实终端中查看效果）")
    } finally {
        // 恢复终端回显
        if (echoOff) {
            try { execute("stty", ["echo"]) } catch(_) {}
        }
    }
}

// ====================== 入口 ======================

main() {
    println("╔══════════════════════════════╗")
    println("║   ansies 包功能演示 v1.3.105  ║")
    println("╚══════════════════════════════╝")

    demoColors()
    demoStyles()
    demoStyledText()
    demoTextStyle()
    demoCursor()
    demoScreen()
    demoDEC()
    demoInteraction()

    println("\n演示结束。")
}
