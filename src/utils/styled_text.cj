package ansies.utils

/**@file styled_text.cj
 * @brief 多段样式化文本 — 支持链式设置颜色/样式/多段落
 * @package ansies.utils
 */

import std.collection.ArrayList
import std.env

import ansies.core.{SGR, AnsiColor, AnsiStyle}
import ansies.helpers.Cursor

/// 样式化文本片段
private class Segment {
    var style: TextStyle
    var text: String

    init(text: String) {
        this.style = TextStyle()
        this.text = text
    }

    init(text: String, style: TextStyle) {
        this.style = style
        this.text = text
    }
}

/// 多段样式化文本，支持链式调用。
/// 每个文本段可独立设置颜色和样式，最终通过 toString() 输出含 ANSI 转义序列的完整字符串。
///
/// 示例：
/// ```cangjie
/// StyledText("Hello ")
///     .foreground("red")
///     .bold()
///     .then("World")
///     .foreground("blue")
///     .printAt(10, 5)
/// ```
public class StyledText <: ToString {
    private var segments: ArrayList<Segment> = ArrayList<Segment>()

    /// 构造初始文本段
    public init(v: String) {
        segments.add(Segment(v))
    }

    /// 构造一个空的 StyledText
    public init() {
    }

    /// 添加或追加文本到当前段
    /// 如果当前段已有文本则续接，否则创建新段
    public func text(v: String): StyledText {
        if (segments.size == 0) {
            segments.add(Segment(v))
        } else {
            let last = segments[segments.size - 1]
            last.text = last.text + v
        }
        this
    }

    /// 开始一个新的文本段（后续样式设置仅影响此段）
    public func then(v: String): StyledText {
        segments.add(Segment(v))
        this
    }

    /// 清除所有段
    public func clear(): StyledText {
        segments.clear()
        this
    }

    public func toString(): String {
        if (segments.size == 0) { return "" }
        let result = ArrayList<String>()
        for (seg in segments) {
            let esc = seg.style.toEscapedString()  //cjlint-ignore !G.VAR.02 description
            if (!esc.isEmpty()) {
                result.add(esc)
            }
            result.add(seg.text)
        }
        // 全部重置
        result.add(SGR("0"))
        String.join(result.toArray(), delimiter: "")
    }

    /// 在指定位置打印文本
    public func printAt(row: UInt16, col: UInt16): Unit {
        env.getStdOut().write(Cursor.to(row, col) + toString())
    }

    // ================ 颜色设置（作用于当前段） ================

    public func color(f: AnsiColor, b: AnsiColor): StyledText {
        currentStyle().setForeground(Some(f))
        currentStyle().setBackground(Some(b))
        this
    }

    public func color(f: String, b: String): StyledText {
        currentStyle().setForeground(Some(AnsiColor.parse(f)))
        currentStyle().setBackground(Some(AnsiColor.parse(b)))
        this
    }

    public func color(f: Byte, b: Byte): StyledText {
        currentStyle().setForeground(Some(AnsiColor.Color8b(f)))
        currentStyle().setBackground(Some(AnsiColor.Color8b(b)))
        this
    }

    public func color(f: (Byte, Byte, Byte), b: (Byte, Byte, Byte)): StyledText {
        let fg = AnsiColor.Color24b(UInt32(f[0]) << 16 | UInt32(f[1]) << 8 | UInt32(f[2]))
        let bg = AnsiColor.Color24b(UInt32(b[0]) << 16 | UInt32(b[1]) << 8 | UInt32(b[2]))
        currentStyle().setForeground(Some(fg))
        currentStyle().setBackground(Some(bg))
        this
    }

    public func foreground(c: AnsiColor): StyledText {
        currentStyle().setForeground(Some(c))
        this
    }

    public func foreground(c: String): StyledText {
        currentStyle().setForeground(Some(AnsiColor.parse(c)))
        this
    }

    public func foreground(c: Byte): StyledText {
        currentStyle().setForeground(Some(AnsiColor.Color8b(c)))
        this
    }

    public func foreground(r: Byte, g: Byte, b: Byte): StyledText {
        let c = AnsiColor.Color24b(UInt32(r) << 16 | UInt32(g) << 8 | UInt32(b))
        currentStyle().setForeground(Some(c))
        this
    }

    public func background(c: AnsiColor): StyledText {
        currentStyle().setBackground(Some(c))
        this
    }

    public func background(c: String): StyledText {
        currentStyle().setBackground(Some(AnsiColor.parse(c)))
        this
    }

    public func background(c: Byte): StyledText {
        currentStyle().setBackground(Some(AnsiColor.Color8b(c)))
        this
    }

    public func background(r: Byte, g: Byte, b: Byte): StyledText {
        let c = AnsiColor.Color24b(UInt32(r) << 16 | UInt32(g) << 8 | UInt32(b))
        currentStyle().setBackground(Some(c))
        this
    }

    // ================ 样式设置（作用于当前段） ================

    public func styles(styleList: Array<AnsiStyle>): StyledText {
        currentStyle().addStyle(styleList)
        this
    }

    public func resetStyles(styleList: Array<AnsiStyle>): StyledText {
        currentStyle().removeStyle(styleList)
        this
    }

    // ================ 样式快捷方法 ================

    public func bold(): StyledText { styles([AnsiStyle.BOLD]); this }
    public func italic(): StyledText { styles([AnsiStyle.ITALIC]); this }
    public func underline(): StyledText { styles([AnsiStyle.UNDERLINE]); this }
    public func dim(): StyledText { styles([AnsiStyle.DIM]); this }
    public func blink(): StyledText { styles([AnsiStyle.BLINK]); this }
    public func reverse(): StyledText { styles([AnsiStyle.REVERSE]); this }
    public func strikethrough(): StyledText { styles([AnsiStyle.STRIKETHROUGH]); this }

    // ================ 内部辅助 ================

    private func currentStyle(): TextStyle {
        if (segments.size == 0) {
            segments.add(Segment(""))
        }
        segments[segments.size - 1].style
    }
}
