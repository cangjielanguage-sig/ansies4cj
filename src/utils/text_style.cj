package ansies.utils

/**@file text_style.cj
 * @brief 样式聚合 — 基于 PartitionedBitArray 的 TextStyle 实现
 * @package ansies.utils
 */

import std.collection.ArrayList
import bitarray.{BitArray, PartitionedBitArray, BitSegment}
import ansies.core.{SGR, AnsiColor, AnsiStyle, Codable}

/*
 * 位域布局（64 bits）：
 *
 * 分区名         位偏移   宽度    类型示意
 * ─────────────────────────────────────────────
 * italic          0       1      Bool
 * bold            1       1      Bool
 * deletedline     2       1      Bool
 * underline       3       1      Bool
 * blink           4       1      Bool
 * reverse         5       1      Bool
 * dim             6       1      Bool
 * strikethrough   7       1      Bool
 * conceal         8       1      Bool
 * double_underline 9      1      Bool
 * framed         10       1      Bool
 * encircled      11       1      Bool
 * overline       12       1      Bool
 * superscript    13       1      Bool
 * subscript      14       1      Bool
 * fg_type        15       2      UInt8  (0=None 1=named 2=8bit 3=24bit)
 * fg_value       17      24      UInt32 (named→低5位  8bit→低8位  24bit→RGB)
 * bg_type        41       2      UInt8  (同上)
 * bg_value       43      21      UInt32 (named→低5位  8bit→低8位  24bit→低21位)
 */

// 分区字段定义
private let STYLE_NAMES: Array<String> = [
    "italic", "bold", "deletedline", "underline", "blink",
    "reverse", "dim", "strikethrough", "conceal", "double_underline",
    "framed", "encircled", "overline", "superscript", "subscript"
]

private let FG_TYPE = "fg_type"
private let FG_VAL  = "fg_value"
private let BG_TYPE = "bg_type"
private let BG_VAL  = "bg_value"

/** 用分区字段名反查 AnsiStyle */
private func fieldToStyle(name: String): AnsiStyle {
    match(name) {
        case "italic"           => AnsiStyle.ITALIC
        case "bold"             => AnsiStyle.BOLD
        case "deletedline"      => AnsiStyle.DELETEDLINE
        case "underline"        => AnsiStyle.UNDERLINE
        case "blink"            => AnsiStyle.BLINK
        case "reverse"          => AnsiStyle.REVERSE
        case "dim"              => AnsiStyle.DIM
        case "strikethrough"    => AnsiStyle.STRIKETHROUGH
        case "conceal"          => AnsiStyle.CONCEAL
        case "double_underline" => AnsiStyle.DOUBLE_UNDERLINE
        case "framed"           => AnsiStyle.FRAMED
        case "encircled"        => AnsiStyle.ENCIRCLED
        case "overline"         => AnsiStyle.OVERLINE
        case "superscript"      => AnsiStyle.SUPERSCRIPT
        case "subscript"        => AnsiStyle.SUBSCRIPT
        case _  => throw IllegalArgumentException("未知样式分区名：${name}")
    }
}

/** 将 AnsiStyle 映射为分区字段名（小写） */
private func styleToFieldName(s: AnsiStyle): String {
    match(s) {
        case ITALIC           => "italic"
        case BOLD             => "bold"
        case DELETEDLINE      => "deletedline"
        case UNDERLINE        => "underline"
        case BLINK            => "blink"
        case REVERSE          => "reverse"
        case DIM              => "dim"
        case STRIKETHROUGH    => "strikethrough"
        case CONCEAL          => "conceal"
        case DOUBLE_UNDERLINE => "double_underline"
        case FRAMED           => "framed"
        case ENCIRCLED        => "encircled"
        case OVERLINE         => "overline"
        case SUPERSCRIPT      => "superscript"
        case SUBSCRIPT        => "subscript"
    }
}

// 颜色编码: AnsiColor ↔ 整数索引 0–16
private func namedColorToIndex(c: AnsiColor): Option<UInt8> {
    match(c) {
        case Black        => Some(0u8)
        case Red          => Some(1u8)
        case Green        => Some(2u8)
        case Yellow       => Some(3u8)
        case Blue         => Some(4u8)
        case Magenta      => Some(5u8)
        case Cyan         => Some(6u8)
        case White        => Some(7u8)
        case BrightBlack  => Some(8u8)
        case BrightRed    => Some(9u8)
        case BrightGreen  => Some(10u8)
        case BrightYellow => Some(11u8)
        case BrightBlue   => Some(12u8)
        case BrightMagenta=> Some(13u8)
        case BrightCyan   => Some(14u8)
        case BrightWhite  => Some(15u8)
        case Default      => Some(16u8)
        case _            => None
    }
}

private func indexToNamedColor(idx: UInt8): AnsiColor {
    match(idx) {
        case 0  => AnsiColor.Black
        case 1  => AnsiColor.Red
        case 2  => AnsiColor.Green
        case 3  => AnsiColor.Yellow
        case 4  => AnsiColor.Blue
        case 5  => AnsiColor.Magenta
        case 6  => AnsiColor.Cyan
        case 7  => AnsiColor.White
        case 8  => AnsiColor.BrightBlack
        case 9  => AnsiColor.BrightRed
        case 10 => AnsiColor.BrightGreen
        case 11 => AnsiColor.BrightYellow
        case 12 => AnsiColor.BrightBlue
        case 13 => AnsiColor.BrightMagenta
        case 14 => AnsiColor.BrightCyan
        case 15 => AnsiColor.BrightWhite
        case 16 => AnsiColor.Default
        case _  => throw IllegalArgumentException("无效的颜色索引：${idx}")
    }
}

/** 从分区字段解码 AnsiColor */
private func decodeColor(typ: UInt64, val: UInt64): ?AnsiColor {
    if (typ == 0u64) { return None }
    if (typ == 1u64) { return Some(indexToNamedColor(UInt8(val & 0x1Fu64))) }
    if (typ == 2u64) { return Some(AnsiColor.Color8b(UInt8(val & 0xFFu64))) }
    if (typ == 3u64) { return Some(AnsiColor.Color24b(UInt32(val & 0xFFFFFFu64))) }
    None
}

/** 将 AnsiColor 编码为 (type, value) */
private func encodeColor(c: ?AnsiColor): (UInt64, UInt64) {
    if (let Some(color) <- c) {
        if (let Some(idx) <- namedColorToIndex(color)) {
            (1u64, UInt64(idx))
        } else {
            match(color) {
                case Color8b(x)   => (2u64, UInt64(x))
                case Color24b(rgb)=> (3u64, UInt64(rgb & 0x00FFFFFFu32))
                case _            => (0u64, 0u64)
            }
        }
    } else {
        (0u64, 0u64)
    }
}

public class TextStyle <: Equatable<TextStyle> & Codable<TextStyle> {
    private var pba: PartitionedBitArray

    // ======================== 构造 ========================

    public init(fg!: ?AnsiColor = None, bg!: ?AnsiColor = None, styles!: Array<AnsiStyle> = []) {
        let ba = BitArray(64)
        pba = PartitionedBitArray(ba)

        // 注册所有分区字段
        pba.addField(BitSegment("italic",           0,  1))
        pba.addField(BitSegment("bold",             1,  1))
        pba.addField(BitSegment("deletedline",      2,  1))
        pba.addField(BitSegment("underline",        3,  1))
        pba.addField(BitSegment("blink",            4,  1))
        pba.addField(BitSegment("reverse",          5,  1))
        pba.addField(BitSegment("dim",              6,  1))
        pba.addField(BitSegment("strikethrough",    7,  1))
        pba.addField(BitSegment("conceal",          8,  1))
        pba.addField(BitSegment("double_underline", 9,  1))
        pba.addField(BitSegment("framed",          10,  1))
        pba.addField(BitSegment("encircled",       11,  1))
        pba.addField(BitSegment("overline",        12,  1))
        pba.addField(BitSegment("superscript",     13,  1))
        pba.addField(BitSegment("subscript",       14,  1))
        pba.addField(BitSegment(FG_TYPE,           15,  2))
        pba.addField(BitSegment(FG_VAL,            17, 24))
        pba.addField(BitSegment(BG_TYPE,           41,  2))
        pba.addField(BitSegment(BG_VAL,            43, 21))

        // 初始化颜色
        setForeground(fg)
        setBackground(bg)
        // 初始化样式
        for (s in styles) {
            setStyleBit(s, true)
        }
    }

    // ======================== 样式属性 ========================
    // 每个样式对应一个读/写方法对，底层由分区位数组支持

    public func isItalic(): Bool            { getStyleBit("italic")          }
    public func setItalic(v: Bool): Unit    { setStyleBit("italic", v)          }
    public func isBold(): Bool              { getStyleBit("bold")            }
    public func setBold(v: Bool): Unit      { setStyleBit("bold", v)            }
    public func isDeletedLine(): Bool       { getStyleBit("deletedline")     }
    public func setDeletedLine(v: Bool): Unit { setStyleBit("deletedline", v)   }
    public func isUnderline(): Bool         { getStyleBit("underline")       }
    public func setUnderline(v: Bool): Unit { setStyleBit("underline", v)      }
    public func isBlink(): Bool             { getStyleBit("blink")           }
    public func setBlink(v: Bool): Unit     { setStyleBit("blink", v)          }
    public func isReverse(): Bool           { getStyleBit("reverse")         }
    public func setReverse(v: Bool): Unit   { setStyleBit("reverse", v)        }
    public func isDim(): Bool               { getStyleBit("dim")             }
    public func setDim(v: Bool): Unit       { setStyleBit("dim", v)            }
    public func isStrikethrough(): Bool     { getStyleBit("strikethrough")   }
    public func setStrikethrough(v: Bool): Unit { setStyleBit("strikethrough", v) }
    public func isConceal(): Bool           { getStyleBit("conceal")         }
    public func setConceal(v: Bool): Unit   { setStyleBit("conceal", v)        }
    public func isDoubleUnderline(): Bool   { getStyleBit("double_underline")}
    public func setDoubleUnderline(v: Bool): Unit { setStyleBit("double_underline", v) }
    public func isFramed(): Bool            { getStyleBit("framed")          }
    public func setFramed(v: Bool): Unit    { setStyleBit("framed", v)         }
    public func isEncircled(): Bool         { getStyleBit("encircled")       }
    public func setEncircled(v: Bool): Unit { setStyleBit("encircled", v)      }
    public func isOverline(): Bool          { getStyleBit("overline")        }
    public func setOverline(v: Bool): Unit  { setStyleBit("overline", v)       }
    public func isSuperscript(): Bool       { getStyleBit("superscript")     }
    public func setSuperscript(v: Bool): Unit { setStyleBit("superscript", v)  }
    public func isSubscript(): Bool         { getStyleBit("subscript")       }
    public func setSubscript(v: Bool): Unit { setStyleBit("subscript", v)      }

    // ======================== 颜色属性 ========================
    // 颜色存储于分区字段 fg_type/fg_value 和 bg_type/bg_value

    public func foreground(): ?AnsiColor {
        let typ = pba.getField(FG_TYPE)
        let val = pba.getField(FG_VAL)
        decodeColor(typ, val)
    }
    public func setForeground(c: ?AnsiColor): Unit {
        let (typ, val) = encodeColor(c)
        pba.setField(FG_TYPE, typ)
        pba.setField(FG_VAL, val)
    }

    public func background(): ?AnsiColor {
        let typ = pba.getField(BG_TYPE)
        let val = pba.getField(BG_VAL)
        decodeColor(typ, val)
    }
    public func setBackground(c: ?AnsiColor): Unit {
        let (typ, val) = encodeColor(c)
        pba.setField(BG_TYPE, typ)
        pba.setField(BG_VAL, val)
    }

    // ======================== 批量样式操作 ========================

    public func reset(): Unit {
        pba = PartitionedBitArray(BitArray(64))
        pba.addField(BitSegment("italic",           0,  1))
        pba.addField(BitSegment("bold",             1,  1))
        pba.addField(BitSegment("deletedline",      2,  1))
        pba.addField(BitSegment("underline",        3,  1))
        pba.addField(BitSegment("blink",            4,  1))
        pba.addField(BitSegment("reverse",          5,  1))
        pba.addField(BitSegment("dim",              6,  1))
        pba.addField(BitSegment("strikethrough",    7,  1))
        pba.addField(BitSegment("conceal",          8,  1))
        pba.addField(BitSegment("double_underline", 9,  1))
        pba.addField(BitSegment("framed",          10,  1))
        pba.addField(BitSegment("encircled",       11,  1))
        pba.addField(BitSegment("overline",        12,  1))
        pba.addField(BitSegment("superscript",     13,  1))
        pba.addField(BitSegment("subscript",       14,  1))
        pba.addField(BitSegment(FG_TYPE,           15,  2))
        pba.addField(BitSegment(FG_VAL,            17, 24))
        pba.addField(BitSegment(BG_TYPE,           41,  2))
        pba.addField(BitSegment(BG_VAL,            43, 21))
    }

    public func isNone(): Bool {
        getStyles().size == 0 && foreground().isNone() && background().isNone()
    }

    public func getStyles(): Array<AnsiStyle> {
        let result = ArrayList<AnsiStyle>()
        for (name in STYLE_NAMES) {
            if (pba.getField(name) != 0u64) {
                result.add(fieldToStyle(name))
            }
        }
        result.toArray()
    }

    public func addStyle(styles: Array<AnsiStyle>): Unit {
        for (s in styles) {
            setStyleBit(s, true)
        }
    }

    public func removeStyle(styles: Array<AnsiStyle>): Unit {
        for (s in styles) {
            setStyleBit(s, false)
        }
    }

    public func clearStyles(): Unit {
        for (name in STYLE_NAMES) {
            pba.setField(name, 0u64)
        }
    }

    public operator func ==(ot: TextStyle): Bool {
        pba == ot.pba
    }

    // ======================== 内部辅助 ========================

    private func getStyleBit(field: String): Bool {
        pba.getField(field) != 0u64
    }

    private func setStyleBit(field: String, v: Bool): Unit {
        pba.setField(field, if (v) { 1u64 } else { 0u64 })
    }

    private func setStyleBit(s: AnsiStyle, v: Bool): Unit {
        setStyleBit(styleToFieldName(s), v)
    }

    // ======================== 序列化 ========================

    public func toInteger(): UInt64 {
        pba.underlying.toUInt64()
    }

    public static func fromInteger(v: UInt64): TextStyle {
        let ts = TextStyle()
        // 直接替换底层 BitArray
        let ba = BitArray([UInt64(v)])
        // 重新初始化分区
        ts.reset()
        ts.pba = PartitionedBitArray(ba)
        ts.pba.addField(BitSegment("italic",           0,  1))
        ts.pba.addField(BitSegment("bold",             1,  1))
        ts.pba.addField(BitSegment("deletedline",      2,  1))
        ts.pba.addField(BitSegment("underline",        3,  1))
        ts.pba.addField(BitSegment("blink",            4,  1))
        ts.pba.addField(BitSegment("reverse",          5,  1))
        ts.pba.addField(BitSegment("dim",              6,  1))
        ts.pba.addField(BitSegment("strikethrough",    7,  1))
        ts.pba.addField(BitSegment("conceal",          8,  1))
        ts.pba.addField(BitSegment("double_underline", 9,  1))
        ts.pba.addField(BitSegment("framed",          10,  1))
        ts.pba.addField(BitSegment("encircled",       11,  1))
        ts.pba.addField(BitSegment("overline",        12,  1))
        ts.pba.addField(BitSegment("superscript",     13,  1))
        ts.pba.addField(BitSegment("subscript",       14,  1))
        ts.pba.addField(BitSegment(FG_TYPE,           15,  2))
        ts.pba.addField(BitSegment(FG_VAL,            17, 24))
        ts.pba.addField(BitSegment(BG_TYPE,           41,  2))
        ts.pba.addField(BitSegment(BG_VAL,            43, 21))
        ts
    }

    // ======================== Escape 序列生成 ========================

    public func toEscapedString(): String {
        let args = ArrayList<String>()
        let fg = this.foreground()
        let bg = this.background()
        if (let Some(color) <- fg) {
            args.add(all: color.toEscapedCode(background: false).map({x => x.toString()}))
        }
        if (let Some(color) <- bg) {
            args.add(all: color.toEscapedCode(background: true).map({x => x.toString()}))
        }
        for (s in getStyles()) {
            args.add(s.toEscapedCode(isSet: true).toString())
        }
        if (args.isEmpty()) { "" }
        else { SGR(args.toArray()) }
    }

    public static func setDefaultBackground(): String {
        SGR(AnsiColor.Default.toEscapedCode(background: true).map({x => x.toString()}))
    }

    public static func setDefaultForeground(): String {
        SGR(AnsiColor.Default.toEscapedCode(background: false).map({x => x.toString()}))
    }

    public static func resetStyles(styles: Array<AnsiStyle>): String {
        let args = ArrayList<String>()
        for (s in styles) {
            args.add(s.toEscapedCode(isSet: false).toString())
        }
        if (args.isEmpty()) { "" }
        else { SGR(args.toArray()) }
    }
}
