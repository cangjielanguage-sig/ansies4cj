/**
 * @file main.cj
 * @brief ansies 包功能演示 — 按终端分组展示用法
 *
 * 运行：
 *   cd examples/demo && cjpm run
 *
 * 说明：
 *   - 通用功能（颜色/样式/光标/屏幕/文本）任何终端可用
 *   - 终端特有功能（xterm/kitty/iTerm2/Windows Terminal/foot）仅在该终端上有效，
 *     其它终端上通常被忽略或降级
 *   - 查询/解析对偶（Query/Response）与交互查询需在真实终端中运行
 */

package cjDemo

import std.env
import std.process.*
import ansies.core.{SGR, AnsiColor, AnsiStyle, AnsiCleanModel, AnsiCursorStyle}
import ansies.api.{Color, Style, Cursor, Screen, TextStyle, Query, Response, Hyperlink, Window}
import ansies.utils.StyledText
import ansies.extensions.{XTerm, Kitty, UnderlineStyle, Iterm2, WinTerm, ProgressState, Foot, parseWindowSize}

/// 转义序列以文本形式展示（用于无可见效果或跨终端查看序列内容）
func showSeq(seq: String, desc: String): Unit {
    println(desc + " => " + seq.replace("\u{1b}", "ESC"))
}

// ====================== 1. 标准实现（任何终端通用） ======================

func demoStandard(): Unit {
    println("\n===== 1. 标准实现（core/api，任何终端可用） =====")

    // 颜色：标准 16 色 + 256 色 + 真彩色
    println("-- 标准 16 色 --")
    for (c in [AnsiColor.Black, AnsiColor.Red, AnsiColor.Green, AnsiColor.Yellow,
               AnsiColor.Blue, AnsiColor.Magenta, AnsiColor.Cyan, AnsiColor.White,
               AnsiColor.BrightBlack, AnsiColor.BrightRed, AnsiColor.BrightGreen,
               AnsiColor.BrightYellow, AnsiColor.BrightBlue, AnsiColor.BrightMagenta,
               AnsiColor.BrightCyan, AnsiColor.BrightWhite]) {
        env.getStdOut().write(Color.background(c) + "  " + c.toString() + "  " + SGR("0") + " ")
    }
    println()

    println("-- 真彩色 --")
    env.getStdOut().write(Color.background(AnsiColor.parse("#00868B")) + " #00868B " + SGR("0") + "  ")
    env.getStdOut().write(Color.foreground(AnsiColor.parse("#FF4500")) + " #FF4500 " + SGR("0"))
    println()

    // 样式
    println("-- 文本样式 --")
    for (s in [AnsiStyle.BOLD, AnsiStyle.DIM, AnsiStyle.ITALIC, AnsiStyle.UNDERLINE,
               AnsiStyle.BLINK, AnsiStyle.REVERSE, AnsiStyle.STRIKETHROUGH,
               AnsiStyle.OVERLINE, AnsiStyle.DOUBLEUNDERLINE]) {
        env.getStdOut().write(Style.set(s) + s.toString() + Style.reset(s) + "  ")
    }
    println()

    // StyledText 多段样式
    println("-- StyledText 多段样式 --")
    let st = StyledText(" 红色粗体 ")
        .color("white", "red").bold()
        .then(" 蓝色斜体 ")
        .color("white", "blue").italic()
        .then(" 默认 ")
    env.getStdOut().write(st.toString())
    println()

    // TextStyle 位域编码往返
    println("-- TextStyle 编码往返 --")
    let ts = TextStyle(fg: Some(AnsiColor.Red), bg: Some(AnsiColor.White),
                       styles: [AnsiStyle.BOLD, AnsiStyle.ITALIC])
    showSeq(ts.toEscapedString(), "样式序列")
    let ts2 = TextStyle.fromInteger(ts.toInteger())
    println("编码往返一致: " + (ts == ts2).toString())

    // 光标与屏幕
    println("-- 光标与屏幕 --")
    env.getStdOut().write(Cursor.to(3, 30))
    env.getStdOut().write(Color.foreground(AnsiColor.Green) + "← 这里" + SGR("0"))
    env.getStdOut().write(Cursor.down(1))
    println("(上一行通过 Cursor 定位)")
    env.getStdOut().write(Screen.clearLine(AnsiCleanModel.TOEND))
    env.getStdOut().write(Screen.scrollDown(3))
    println("屏幕下滚3行")
    env.getStdOut().write(Screen.scrollUp(3))
    println("屏幕上滚3行")

    // DEC 光标形状
    println("-- DEC 光标形状 --")
    env.getStdOut().write("方块闪烁: " + Cursor.setCursorStyle(AnsiCursorStyle.BlinkingBlock))
    env.getStdOut().write("\n恢复默认: " + Cursor.resetCursorStyle())
    println()
}

// ====================== 2. xterm ======================

func demoXterm(): Unit {
    println("\n===== 2. xterm（extensions/XTerm） =====")
    println("（括号粘贴/焦点/同步输出/鼠标模式等需在 xterm 系终端中查看效果）")

    // 括号粘贴模式
    showSeq(XTerm.enableBracketedPaste(), "启用括号粘贴")
    showSeq(XTerm.disableBracketedPaste(), "禁用括号粘贴")
    // 焦点事件
    showSeq(XTerm.enableFocusEvents(), "启用焦点事件")
    showSeq(XTerm.disableFocusEvents(), "禁用焦点事件")
    // 同步输出
    showSeq(XTerm.enableSyncOutput(), "启用同步输出")
    showSeq(XTerm.disableSyncOutput(), "禁用同步输出")
    // SGR 鼠标
    showSeq(XTerm.enableMouseSgr(), "启用 SGR 鼠标模式")
    showSeq(XTerm.disableMouseSgr(), "禁用 SGR 鼠标模式")
    // 窗口操作
    showSeq(XTerm.reportWindowSize(), "报告窗口大小")
    showSeq(XTerm.reportWindowPixels(), "报告窗口像素")
    showSeq(XTerm.maximizeWindow(), "最大化窗口")
    showSeq(XTerm.minimizeWindow(), "最小化窗口")
    showSeq(XTerm.restoreWindow(), "恢复窗口")
    // 应用键盘模式
    showSeq(XTerm.enableAppKeypad(), "启用应用键盘模式")
    showSeq(XTerm.disableAppKeypad(), "禁用应用键盘模式")
}

// ====================== 3. kitty ======================

func demoKitty(): Unit {
    println("\n===== 3. kitty（extensions/Kitty，SGR 子参数） =====")
    println("（下划线风格/颜色子参数：kitty、iTerm2、WezTerm、foot 等支持）")

    // 下划线风格（SGR 4 : style）
    for (u in [UnderlineStyle.None, UnderlineStyle.Straight, UnderlineStyle.Double,
               UnderlineStyle.Curly, UnderlineStyle.Dotted, UnderlineStyle.Dashed]) {
        env.getStdOut().write(Kitty.underlineStyle(u) + " 下划线:" + u.toString() + "  " + SGR("0"))
    }
    println()

    // 下划线颜色（SGR 58 : 2 : R : G : B）
    env.getStdOut().write(Kitty.underlineStyle(UnderlineStyle.Straight) + Kitty.underlineColor(255u8, 0u8, 0u8) + " 红色下划线 " + SGR("0"))
    println()

    showSeq(Kitty.resetUnderline(), "重置下划线")
    showSeq(Kitty.overline(), "上划线")
    showSeq(Kitty.resetOverline(), "取消上划线")
    showSeq(Kitty.resetUnderlineColor(), "重置下划线颜色")
}

// ====================== 4. iTerm2 ======================

func demoIterm2(): Unit {
    println("\n===== 4. iTerm2（extensions/Iterm2，OSC 133/1337） =====")
    println("（Shell 集成/内联图片/剪贴板/徽章需在 iTerm2 中查看效果）")

    // Shell 集成（OSC 133）
    showSeq(Iterm2.markPromptStart(), "标记提示开始")
    showSeq(Iterm2.markPromptEnd(), "标记提示结束")
    showSeq(Iterm2.markOutputStart(), "标记命令输出开始")
    showSeq(Iterm2.markOutputEnd(), "标记命令输出结束")
    showSeq(Iterm2.setMark("section-1"), "设置高亮标记")

    // 剪贴板 / 徽章（OSC 1337）
    showSeq(Iterm2.copyToClipboard("aGVsbG8="), "复制到剪贴板（base64）")
    showSeq(Iterm2.setBadge("aGVsbG8="), "设置徽章（base64）")
    showSeq(Iterm2.setCurrentDir("/home/user/project"), "设置工作目录")
    showSeq(Iterm2.setUnreadCount(3), "设置未读数")
    showSeq(Iterm2.clearScrollback(), "清除回滚缓冲")
    showSeq(Iterm2.reportCellSize(), "查询单元格尺寸")
    showSeq(Iterm2.reportColor(5), "查询调色板颜色")
}

// ====================== 5. Windows Terminal ======================

func demoWinTerm(): Unit {
    println("\n===== 5. Windows Terminal（extensions/WinTerm，OSC 9） =====")
    println("（任务栏进度/通知需在 Windows Terminal 中查看效果）")

    // 任务栏进度（OSC 9 ; 4）
    showSeq(WinTerm.setProgress(ProgressState.Default, 50), "任务栏进度 50%")
    showSeq(WinTerm.setProgress(ProgressState.Error, 0), "任务栏进度（错误）")
    showSeq(WinTerm.indeterminateProgress(), "不确定进度")
    showSeq(WinTerm.hideProgress(), "隐藏进度")
    showSeq(WinTerm.notify("编译完成"), "系统通知")
    showSeq(WinTerm.setCurrentDir("C:\\project"), "设置工作目录")
    showSeq(WinTerm.enableWin32Input(), "启用 Win32 输入模式")
    showSeq(WinTerm.disableWin32Input(), "禁用 Win32 输入模式")
}

// ====================== 6. foot ======================

func demoFoot(): Unit {
    println("\n===== 6. foot（extensions/Foot） =====")
    println("（foot 是 Wayland 终端，光标推入/弹出、OSC 7/777 通知需在 foot 中查看）")

    showSeq(Foot.pushCursor(), "推入光标位置")
    showSeq(Foot.popCursor(), "弹出光标位置")
    showSeq(Foot.setWorkingDirPath("/home/user/project"), "设置工作目录（file://）")
    showSeq(Foot.notify("构建完成", "编译通过"), "发送通知（OSC 777）")
}

// ====================== 7. 超链接（跨终端 OSC 8） ======================

func demoHyperlink(): Unit {
    println("\n===== 7. 超链接（api/Hyperlink.decorate，OSC 8，跨终端） =====")
    println("（kitty/iTerm2/WezTerm/Windows Terminal/foot 支持；xterm/旧 GNOME 不支持）")

    env.getStdOut().write(Hyperlink.decorate("https://example.com", dispText: "点击访问 example.com"))
    println()
    showSeq(Hyperlink.decorate("https://atomgit.com", dispText: "AtomGit"), "超链接序列")
}

// ====================== 8. 查询/解析对偶（Query ↔ Response） ======================
// 非交互部分：展示请求序列生成与模拟回复解析，无需真实终端

func demoQueryResponse(): Unit {
    println("\n===== 8. 查询/解析对偶（api/Query ↔ api/Response） =====")
    println("-- 请求序列（Query 生成，发送由调用方完成） --")
    showSeq(Query.cursorPosition(), "光标位置")
    showSeq(Query.deviceAttributes(), "设备属性")
    showSeq(Query.deviceStatus(), "设备状态")
    showSeq(Query.secondaryDeviceAttributes(), "次生设备属性")
    showSeq(Query.decMode(["1"]), "DEC 模式")
    showSeq(Query.decRqss("r"), "DECRQSS")
    showSeq(Query.paletteColor(5), "调色板颜色")
    showSeq(Query.foregroundColor(), "前景色")

    println("-- 模拟回复解析（Response 解析） --")
    if (let Some(pos) <- Response.parseCpr("\u{1b}[12;24R")) {
        println("CPR 解析: 行 " + pos.row.toString() + ", 列 " + pos.col.toString())
    }
    if (let Some(r) <- Response.parseDECRQSS("\u{1b}P1$r5;20r\u{1b}\\")) {
        println("DECRQSS 解析: valid=" + r.valid.toString() + ", value=" + r.value)
    }
    if (let Some(c) <- Response.parseOscColor("\u{1b}]10;rgb:ffff/0000/0000\u{1b}\\")) {
        println("前景色解析: r=" + c.r.toString() + ", g=" + c.g.toString() + ", b=" + c.b.toString())
    }
    if (let Some(p) <- Response.parsePaletteColor("\u{1b}]4;5;rgb:ffff/0000/0000\u{1b}\\")) {
        println("调色板解析: idx=" + p.index.toString() + ", r=" + p.color.r.toString())
    }
}

// ====================== 9. 交互式查询（需真实终端） ======================
// 交互式查询的参考流程：
//   1. 向终端发送查询序列（Query 生成，写入 stdout）
//   2. 从 stdin 按字节读取终端的回复（以最终字节 R / t 结尾）
//   3. 调用 Response 的纯解析函数解析回复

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

/// 交互式查询辅助：显示说明 → 等待回车 → 发送查询 → 读取回复 → 输出结果
/// @param desc       测试说明
/// @param request    查询请求序列
/// @param terminator 回复终止字符（如 r'R'、r't'、r'\\'）
/// @param onRaw      回复处理回调（打印解析结果）
func interactiveQuery(desc: String, request: String, terminator: Rune, onRaw: (String) -> Unit): Unit {
    println("-- " + desc)
    println("   请按回车开始查询...")
    // 等待用户按回车（回显开启，读取一行并忽略内容）
    try {
        env.getStdIn().readln()
    } catch(_) {
        // 非交互环境：readln 立即返回或抛异常，不阻塞
    }

    // 关闭终端回显，避免查询序列与终端回复显示在屏幕上
    let echoOff = try {
        execute("stty", ["-echo"])
        true
    } catch(_) {
        false  // 非终端环境或 stty 不可用
    }
    try {
        env.getStdOut().write(request)
        env.getStdOut().flush()
        let raw = readTerminalResponse(terminator)
        println("回复: " + raw.replace("\u{1b}", "ESC"))
        onRaw(raw)
    } catch(_) {
        println("  当前环境无交互终端，跳过查询（请在真实终端中查看效果）")
    } finally {
        // 恢复终端回显
        if (echoOff) {
            try { execute("stty", ["echo"]) } catch(_) {}
        }
    }
}

func demoInteraction(): Unit {
    println("\n===== 9. 交互式查询（需真实终端） =====")
    println("（请在真实终端中运行，以下查询需要终端回复）")
    println("每项查询前请按回车确认开始。")

    // 1. 查询光标位置：Query.cursorPosition() → 终端回复 \033[row;colR
    interactiveQuery(
        "查询光标位置：Query.cursorPosition()  →  终端回复 \\033[row;colR",
        Query.cursorPosition(),
        r'R',
        { raw =>
            if (let Some(pos) <- Response.parseCpr(raw)) {
                println("  解析结果: 行 " + pos.row.toString() + ", 列 " + pos.col.toString())
            } else {
                println("  无有效回复（非交互环境或无终端响应）")
            }
        }
    )

    // 2. 查询窗口字符大小：XTerm.reportWindowSize() → 终端回复 \033[8;rows;colst
    interactiveQuery(
        "查询窗口字符大小：XTerm.reportWindowSize()  →  终端回复 \\033[8;rows;colst",
        XTerm.reportWindowSize(),
        r't',
        { raw =>
            if (let Some(size) <- parseWindowSize(raw)) {
                println("  解析结果: " + size.rows.toString() + " 行 x " + size.cols.toString() + " 列")
            } else {
                println("  无有效回复（非交互环境或无终端响应）")
            }
        }
    )

    // 3. 查询前景色：Query.foregroundColor() → 终端回复 OSC 10 ; rgb:... ST
    interactiveQuery(
        "查询前景色：Query.foregroundColor()  →  终端回复 OSC 10 ; rgb:... ST",
        Query.foregroundColor(),
        r'\\',
        { raw =>
            if (let Some(c) <- Response.parseOscColor(raw)) {
                println("  解析结果: r=" + c.r.toString() + ", g=" + c.g.toString() + ", b=" + c.b.toString())
            } else {
                println("  无有效回复（非交互环境或无终端响应）")
            }
        }
    )
}

// ====================== 10. OSC 终端窗口配置（Window） ======================

func demoOscSetting(): Unit {
    println("\n===== 10. OSC 终端窗口配置（api/Window） =====")
    println("（窗口标题/默认颜色/调色板/剪贴板，xterm/kitty/WezTerm/foot 等支持）")

    showSeq(Window.setWindowTitle("ansies 演示"), "设置窗口标题")
    showSeq(Window.setTitleAndIcon("ansies 演示"), "设置窗口标题+图标标签")
    showSeq(Window.setDefaultForeground(255u8, 0u8, 0u8), "设置默认前景色为红色")
    showSeq(Window.setDefaultBackground(0u8, 0u8, 255u8), "设置默认背景色为蓝色")
    showSeq(Window.setCursorColor(0u8, 255u8, 0u8), "设置光标颜色为绿色")
    showSeq(Window.setPaletteColor(9u8, 255u8, 0u8, 0u8), "设置调色板索引9为红色")
    showSeq(Window.resetPaletteColor(9u8), "重置调色板索引9")
    showSeq(Window.copyToClipboard("aGVsbG8="), "复制到剪贴板（base64）")
}

main() {
    println("╔══════════════════════════════════════════╗")
    println("║   ansies 包功能演示 v1.3.105（按终端分组）  ║")
    println("╚══════════════════════════════════════════╝")
    println("说明：通用功能任何终端可用；终端特有功能仅在该终端上有效，")
    println("      其它终端通常忽略或降级。")

    demoStandard()
    demoXterm()
    demoKitty()
    demoIterm2()
    demoWinTerm()
    demoFoot()
    demoHyperlink()
    demoQueryResponse()
    demoOscSetting()
    demoInteraction()

    println("\n演示结束。")
}
