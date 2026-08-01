package ansies.utils

/**@file text_style.cj
 * @brief 样式聚合 — 基于 PartitionedBitArray 的 TextStyle 实现
 * @package ansies.utils
 */

import std.collection.ArrayList
import bitarray.{BitArray, PartitionedBitArray, BitSegment}
import ansies.core.{SGR, AnsiColor, AnsiStyle}

/*
 * 位域布局（64 bits）：
 *
 * 分区名         位偏移   宽度    类型示意
 * ─────────────────────────────────────────────
 * italic           0       1      Bool
 * bold             1       1      Bool
 * underline        2       1      Bool
 * blink            3       1      Bool
 * reverse          4       1      Bool
 * dim              5       1      Bool
 * strikethrough    6       1      Bool
 * conceal          7       1      Bool
 * double_underline 8       1      Bool
 * framed           9       1      Bool
 * encircled       10       1      Bool
 * overline        11       1      Bool
 * superscript     12       1      Bool
 * subscript       13       1      Bool
 * fgFlag          14       1      Bool //是否包含前景色
 * bgFlag          15       1      Bool //是否包含背景色
 * foreground      16      24      UInt32 (24bit→RGB)
 * background      40      24      UInt32 (24bit→RGB)
 * ─────────────────────────────────────────────
 * deleteLine 没有被分配位，使用strikethrough
 */

private func encodeColor(color: AnsiColor): UInt64 {
    let (r, g, b) = color.getRGB()
    (UInt64(r) << 16) | (UInt64(g) << 8) | UInt64(b)
}

private func decodeColor(value: UInt64): AnsiColor {
    AnsiColor.TrueColor(UInt8((value >> 16) & 0xFF), UInt8((value >> 8) & 0xFF), UInt8(value & 0xFF))
}

private let STYLE_NAMES: Array<String> = [ //cjlint-ignore !G.VAR.02 description
    AnsiStyle.ITALIC.toString(),           
    AnsiStyle.BOLD.toString(),             
    AnsiStyle.UNDERLINE.toString(),        
    AnsiStyle.BLINK.toString(),            
    AnsiStyle.REVERSE.toString(),          
    AnsiStyle.DIM.toString(),              
    AnsiStyle.STRIKETHROUGH.toString(),    
    AnsiStyle.CONCEAL.toString(),          
    AnsiStyle.DOUBLE_UNDERLINE.toString(), 
    AnsiStyle.FRAMED.toString(),           
    AnsiStyle.ENCIRCLED.toString(),        
    AnsiStyle.OVERLINE.toString(),         
    AnsiStyle.SUPERSCRIPT.toString(),      
    AnsiStyle.SUBSCRIPT.toString(),        
]

public class TextStyle <: Equatable<TextStyle> {
    private var pba: PartitionedBitArray

    // ======================== 构造 ========================
    internal init(x: UInt64) {
        pba = PartitionedBitArray(BitArray(x))
        // 注册所有分区字段
        for (i in 0 .. STYLE_NAMES.size) {
            pba.addField(BitSegment(STYLE_NAMES[i],  i,  1))
        }
        pba.addField(BitSegment("fgFlag",     14, 1))
        pba.addField(BitSegment("bgFlag",     15, 1))
        pba.addField(BitSegment("foreground", 16, 24))
        pba.addField(BitSegment("background", 40, 24))        
    }

    public init(fg!: ?AnsiColor = None, bg!: ?AnsiColor = None, styles!: Array<AnsiStyle> = []) {
        pba = PartitionedBitArray(BitArray(64))

        // 注册所有分区字段
        for (i in 0 .. STYLE_NAMES.size) {
            pba.addField(BitSegment(STYLE_NAMES[i],  i,  1))
        }
        pba.addField(BitSegment("fgFlag",     14, 1))
        pba.addField(BitSegment("bgFlag",     15, 1))
        pba.addField(BitSegment("foreground", 16, 24))
        pba.addField(BitSegment("background", 40, 24))

        // 初始化颜色
        if (let Some(c) <- fg) {
            pba.setField("fgFlag", 1)
            pba.setField("foreground", encodeColor(c))
        }
        if (let Some(c) <- bg) {
            pba.setField("bgFlag", 1)
            pba.setField("background", encodeColor(c))
        }
        // 初始化样式
        for (s in styles) {
            pba.setField(s.toString(), 1)
        }
    }

    // ======================== 样式属性 ========================
    // 每个样式对应一个读/写方法对，底层由分区位数组支持
    public mut prop italic: Bool {
        get() { pba.getField(AnsiStyle.ITALIC.toString()) == 1}
        set(value) { pba.setField(AnsiStyle.ITALIC.toString(), if (value) { 1 } else { 0 }) }
    }

    public mut prop bold: Bool {
        get() { pba.getField(AnsiStyle.BOLD.toString()) == 1}
        set(value) { pba.setField(AnsiStyle.BOLD.toString(), if (value) { 1 } else { 0 }) }
    }

    public mut prop deletedline: Bool {
        get() { pba.getField(AnsiStyle.STRIKETHROUGH.toString()) == 1}
        set(value) { pba.setField(AnsiStyle.STRIKETHROUGH.toString(), if (value) { 1 } else { 0 }) }
    }


    public mut prop underLine: Bool {
        get() { pba.getField(AnsiStyle.UNDERLINE.toString()) == 1}
        set(value) { pba.setField(AnsiStyle.UNDERLINE.toString(), if (value) { 1 } else { 0 }) }
    }

    public mut prop blink: Bool {
        get() { pba.getField(AnsiStyle.BLINK.toString()) == 1}
        set(value) { pba.setField(AnsiStyle.BLINK.toString(), if (value) { 1 } else { 0 }) }
    }

    public mut prop reverse: Bool {
        get() { pba.getField(AnsiStyle.REVERSE.toString()) == 1}
        set(value) { pba.setField(AnsiStyle.REVERSE.toString(), if (value) { 1 } else { 0 }) }
    }

    public mut prop dim: Bool {
        get() { pba.getField(AnsiStyle.DIM.toString()) == 1}
        set(value) { pba.setField(AnsiStyle.DIM.toString(), if (value) { 1 } else { 0 }) }
    }

    public mut prop strikeThrough: Bool {
        get() { pba.getField(AnsiStyle.STRIKETHROUGH.toString()) == 1}
        set(value) { pba.setField(AnsiStyle.STRIKETHROUGH.toString(), if (value) { 1 } else { 0 }) }
    }

    public mut prop conceal: Bool {
        get() { pba.getField(AnsiStyle.CONCEAL.toString()) == 1}
        set(value) { pba.setField(AnsiStyle.CONCEAL.toString(), if (value) { 1 } else { 0 }) }
    }

    public mut prop DoubleUnderLine: Bool {
        get() { pba.getField(AnsiStyle.DOUBLE_UNDERLINE.toString()) == 1}
        set(value) { pba.setField(AnsiStyle.DOUBLE_UNDERLINE.toString(), if (value) { 1 } else { 0 }) }
    }

    public mut prop framed: Bool {
        get() { pba.getField(AnsiStyle.FRAMED.toString()) == 1}
        set(value) { pba.setField(AnsiStyle.FRAMED.toString(), if (value) { 1 } else { 0 }) }
    }

    public mut prop encircled: Bool {
        get() { pba.getField(AnsiStyle.ENCIRCLED.toString()) == 1}
        set(value) { pba.setField(AnsiStyle.ENCIRCLED.toString(), if (value) { 1 } else { 0 }) }
    }

    public mut prop overLine: Bool {
        get() { pba.getField(AnsiStyle.OVERLINE.toString()) == 1}
        set(value) { pba.setField(AnsiStyle.OVERLINE.toString(), if (value) { 1 } else { 0 }) }
    }

    public mut prop superScript: Bool {
        get() { pba.getField(AnsiStyle.SUPERSCRIPT.toString()) == 1}
        set(value) { pba.setField(AnsiStyle.SUPERSCRIPT.toString(), if (value) { 1 } else { 0 }) }
    }

    public mut prop subScript: Bool {
        get() { pba.getField(AnsiStyle.SUBSCRIPT.toString()) == 1}
        set(value) { pba.setField(AnsiStyle.SUBSCRIPT.toString(), if (value) { 1 } else { 0 }) }
    }

    // ======================== 颜色属性 ========================
    // 颜色存储于分区字段 Flag/Value

    public mut prop foreground: Option<AnsiColor> {
        get() { 
            if (pba.getField("fgFlag") == 0) {
                return None
            }
            decodeColor(pba.getField("foreground"))
        }
        set(value) {
            match(value) {
                case Some(c) =>
                    pba.setField("fgFlag", 1)
                    pba.setField("foreground", encodeColor(c))
                case None =>
                    pba.setField("fgFlag", 0)
            }
        }
    }

    public mut prop background: Option<AnsiColor> {
        get() { 
            if (pba.getField("bgFlag") == 0) {
                return None
            }
            decodeColor(pba.getField("background"))
        }
        set(value) {
            match(value) {
                case Some(c) =>
                    pba.setField("bgFlag", 1)
                    pba.setField("background", encodeColor(c))
                case None =>
                    pba.setField("bgFlag", 0)
            }
        }
    }
    // ======================== 批量样式操作 ========================

    public func reset(): Unit {
        pba.underlying.fill(false)
    }

    public func isNone(): Bool {
        pba.underlying.none()
    }

    public func getStyles(): Array<AnsiStyle> {
        let result = ArrayList<AnsiStyle>()
        for (name in STYLE_NAMES) {
            if (pba.getField(name) != 0u64) {
                result.add(AnsiStyle.parse(name))
            }
        }
        result.toArray()
    }

    public func addStyle(styles: Array<AnsiStyle>): Unit {
        for (s in styles) {
            pba.setField(s.toString(), 1)
        }
    }

    public func removeStyle(styles: Array<AnsiStyle>): Unit {
        for (s in styles) {
            pba.setField(s.toString() , 0)
        }
    }

    public func clearStyles(): Unit {
        for (name in STYLE_NAMES) {
            pba.setField(name, 0)
        }
    }

    public operator func ==(ot: TextStyle): Bool {
        pba.underlying == ot.pba.underlying
    }

    // ======================== 序列化 ========================

    public func toInteger(): UInt64 {
        pba.underlying.toUInt64()
    }

    public static func fromInteger(v: UInt64): TextStyle {
        TextStyle(v)
    }

    // ======================== Escape 序列生成 ========================
    public func toEscapedString(): String {
        let args = ArrayList<String>()
        if (pba.getField("fgFlag") == 1) {
            args.add(all: decodeColor(pba.getField("foreground")).toEscapedCode(background: false).map({x => x.toString()}))
        }
        if (pba.getField("bgFlag") == 1) {
            args.add(all: decodeColor(pba.getField("background")).toEscapedCode(background: true).map({x => x.toString()}))
        }
        for (s in getStyles()) {
            args.add(s.toEscapedCode(isSet: true).toString())
        }
        if (args.isEmpty()) { "" }
        else { SGR(args.toArray()) }
    }
}
