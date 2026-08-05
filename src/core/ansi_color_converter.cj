package ansies.core

//cjlint-ignore -start !G.VAR.02 description
private const __PALETTE__: VArray<(UInt8, UInt8, UInt8), $256> = [
    //基础色
    (0, 0, 0),       //  0: Black
    (128, 0, 0),     //  1: Maroon
    (0, 128, 0),     //  2: Green
    (128, 128, 0),   //  3: Olive
    (0, 0, 128),     //  4: Navy
    (128, 0, 128),   //  5: Purple
    (0, 128, 128),   //  6: Teal
    (192, 192, 192), //  7: Silver
    (128, 128, 128), //  8: Grey
    (255, 0, 0),     //  9: Red
    (0, 255, 0),     // 10: Lime
    (255, 255, 0),   // 11: Yellow
    (0, 0, 255),     // 12: Blue
    (255, 0, 255),   // 13: Magenta
    (0, 255, 255),   // 14: Cyan
    (255, 255, 255), // 15: White
    (0, 0, 0),       (0, 0, 95),      (0, 0, 135),     (0, 0, 175),     (0, 0, 215),     (0, 0, 255),
    (0, 95, 0),      (0, 95, 95),     (0, 95, 135),    (0, 95, 175),    (0, 95, 215),    (0, 95, 255),
    (0, 135, 0),     (0, 135, 95),    (0, 135, 135),   (0, 135, 175),   (0, 135, 215),   (0, 135, 255),
    (0, 175, 0),     (0, 175, 95),    (0, 175, 135),   (0, 175, 175),   (0, 175, 215),   (0, 175, 255),
    (0, 215, 0),     (0, 215, 95),    (0, 215, 135),   (0, 215, 175),   (0, 215, 215),   (0, 215, 255),
    (0, 255, 0),     (0, 255, 95),    (0, 255, 135),   (0, 255, 175),   (0, 255, 215),   (0, 255, 255),
    (95, 0, 0),      (95, 0, 95),     (95, 0, 135),    (95, 0, 175),    (95, 0, 215),    (95, 0, 255),
    (95, 95, 0),     (95, 95, 95),    (95, 95, 135),   (95, 95, 175),   (95, 95, 215),   (95, 95, 255),
    (95, 135, 0),    (95, 135, 95),   (95, 135, 135),  (95, 135, 175),  (95, 135, 215),  (95, 135, 255),
    (95, 175, 0),    (95, 175, 95),   (95, 175, 135),  (95, 175, 175),  (95, 175, 215),  (95, 175, 255),
    (95, 215, 0),    (95, 215, 95),   (95, 215, 135),  (95, 215, 175),  (95, 215, 215),  (95, 215, 255),
    (95, 255, 0),    (95, 255, 95),   (95, 255, 135),  (95, 255, 175),  (95, 255, 215),  (95, 255, 255),
    (135, 0, 0),     (135, 0, 95),    (135, 0, 135),   (135, 0, 175),   (135, 0, 215),   (135, 0, 255),
    (135, 95, 0),    (135, 95, 95),   (135, 95, 135),  (135, 95, 175),  (135, 95, 215),  (135, 95, 255),
    (135, 135, 0),   (135, 135, 95),  (135, 135, 135), (135, 135, 175), (135, 135, 215), (135, 135, 255),
    (135, 175, 0),   (135, 175, 95),  (135, 175, 135), (135, 175, 175), (135, 175, 215), (135, 175, 255),
    (135, 215, 0),   (135, 215, 95),  (135, 215, 135), (135, 215, 175), (135, 215, 215), (135, 215, 255),
    (135, 255, 0),   (135, 255, 95),  (135, 255, 135), (135, 255, 175), (135, 255, 215), (135, 255, 255),
    (175, 0, 0),     (175, 0, 95),    (175, 0, 135),   (175, 0, 175),   (175, 0, 215),   (175, 0, 255),
    (175, 95, 0),    (175, 95, 95),   (175, 95, 135),  (175, 95, 175),  (175, 95, 215),  (175, 95, 255),
    (175, 135, 0),   (175, 135, 95),  (175, 135, 135), (175, 135, 175), (175, 135, 215), (175, 135, 255),
    (175, 175, 0),   (175, 175, 95),  (175, 175, 135), (175, 175, 175), (175, 175, 215), (175, 175, 255),
    (175, 215, 0),   (175, 215, 95),  (175, 215, 135), (175, 215, 175), (175, 215, 215), (175, 215, 255),
    (175, 255, 0),   (175, 255, 95),  (175, 255, 135), (175, 255, 175), (175, 255, 215), (175, 255, 255),
    (215, 0, 0),     (215, 0, 95),    (215, 0, 135),   (215, 0, 175),   (215, 0, 215),   (215, 0, 255),
    (215, 95, 0),    (215, 95, 95),   (215, 95, 135),  (215, 95, 175),  (215, 95, 215),  (215, 95, 255),
    (215, 135, 0),   (215, 135, 95),  (215, 135, 135), (215, 135, 175), (215, 135, 215), (215, 135, 255),
    (215, 175, 0),   (215, 175, 95),  (215, 175, 135), (215, 175, 175), (215, 175, 215), (215, 175, 255),
    (215, 215, 0),   (215, 215, 95),  (215, 215, 135), (215, 215, 175), (215, 215, 215), (215, 215, 255),
    (215, 255, 0),   (215, 255, 95),  (215, 255, 135), (215, 255, 175), (215, 255, 215), (215, 255, 255),
    (255, 0, 0),     (255, 0, 95),    (255, 0, 135),   (255, 0, 175),   (255, 0, 215),   (255, 0, 255),
    (255, 95, 0),    (255, 95, 95),   (255, 95, 135),  (255, 95, 175),  (255, 95, 215),  (255, 95, 255),
    (255, 135, 0),   (255, 135, 95),  (255, 135, 135), (255, 135, 175), (255, 135, 215), (255, 135, 255),
    (255, 175, 0),   (255, 175, 95),  (255, 175, 135), (255, 175, 175), (255, 175, 215), (255, 175, 255),
    (255, 215, 0),   (255, 215, 95),  (255, 215, 135), (255, 215, 175), (255, 215, 215), (255, 215, 255),
    (255, 255, 0),   (255, 255, 95),  (255, 255, 135), (255, 255, 175), (255, 255, 215), (255, 255, 255),
    //灰度
    (8, 8, 8),       (18, 18, 18),    (28, 28, 28),    (38, 38, 38),    (48, 48, 48),    (58, 58, 58),
    (68, 68, 68),    (78, 78, 78),    (88, 88, 88),    (98, 98, 98),    (108, 108, 108), (118, 118, 118),
    (128, 128, 128), (138, 138, 138), (148, 148, 148), (158, 158, 158), (168, 168, 168), (178, 178, 178),
    (188, 188, 188), (198, 198, 198), (208, 208, 208), (218, 218, 218), (228, 228, 228), (238, 238, 238)
]
//cjlint-ignore -end description

private func getNearestColor(r:UInt8, g: UInt8, b: UInt8, table: VArray<(UInt8, UInt8, UInt8), $256>, size!: Int64 = 256): UInt8 {
    let isGrayScale = max(r, g, b) - min(r, g, b) <= 8  //cjlint-ignore !G.VAR.02 description
    // 灰度颜色使用亮度计算: Y = 0.2126R + 0.7152G + 0.0722B
    let luminance = Int32(0.2126 * Float32(r) + 0.7152 * Float32(g) + 0.0722 * Float32(b)) //cjlint-ignore !G.VAR.02 description
    var best = 0
    var minDist = UInt32.Max //cjlint-ignore !G.VAR.02 description
    var i = 0
    while (i < size) {
        let (ir, ig, ib) = table[i]
        let dist = if (isGrayScale) {
            let x = luminance - Int32(0.2126 * Float32(ir) + 0.7152 * Float32(ig) + 0.0722 * Float32(ib))
            UInt32(x * x)
        } else {
            let dr = Int32(r) - Int32(ir)
            let dg = Int32(g) - Int32(ig)
            let db = Int32(b) - Int32(ib)
            UInt32(dr * dr + dg * dg + db * db)
        }
        best = i
        if (dist == 0) { //最佳匹配，及时退出
            break
        } else if (minDist > dist) {
            minDist = dist
        }
        i++
    }
    UInt8(best)
}

//cjlint-ignore -start !G.ITF.02 description
/*
 * colorTable, 16 + 216 + 24，满足Ansi 256色的分布模式
 */
public class AnsiColorConverter {
    public static var colorTable: VArray<(UInt8, UInt8, UInt8), $256> = __PALETTE__

    // In class IllegalArgumentException
    func toBaseColor(value: UInt8): AnsiColor {
        match(value) {
            case 0  => Black
            case 1  => Red
            case 2  => Green
            case 3  => Yellow
            case 4  => Blue
            case 5  => Magenta
            case 6  => Cyan
            case 7  => White
            case 8  => BrightBlack
            case 9  => BrightRed
            case 10 => BrightGreen
            case 11 => BrightYellow
            case 12 => BrightBlue
            case 13 => BrightMagenta
            case 14 => BrightCyan
            case 15 => BrightWhite
            case _  => throw IllegalArgumentException("无效的参数，必须在区间0..=15内")
        }        
    }

    public func toTrueColor(color: AnsiColor): AnsiColor {
        match(color) {
            case Black          => AnsiColor.TrueColor(colorTable[ 0][0], colorTable[ 0][1], colorTable[ 0][2])
            case Red            => AnsiColor.TrueColor(colorTable[ 1][0], colorTable[ 1][1], colorTable[ 1][2])
            case Green          => AnsiColor.TrueColor(colorTable[ 2][0], colorTable[ 2][1], colorTable[ 2][2])
            case Yellow         => AnsiColor.TrueColor(colorTable[ 3][0], colorTable[ 3][1], colorTable[ 3][2])
            case Blue           => AnsiColor.TrueColor(colorTable[ 4][0], colorTable[ 4][1], colorTable[ 4][2])
            case Magenta        => AnsiColor.TrueColor(colorTable[ 5][0], colorTable[ 5][1], colorTable[ 5][2])
            case Cyan           => AnsiColor.TrueColor(colorTable[ 6][0], colorTable[ 6][1], colorTable[ 6][2])
            case White          => AnsiColor.TrueColor(colorTable[ 7][0], colorTable[ 7][1], colorTable[ 7][2])
            case BrightBlack    => AnsiColor.TrueColor(colorTable[ 8][0], colorTable[ 8][1], colorTable[ 8][2])
            case BrightRed      => AnsiColor.TrueColor(colorTable[ 9][0], colorTable[ 9][1], colorTable[ 9][2])
            case BrightGreen    => AnsiColor.TrueColor(colorTable[10][0], colorTable[10][1], colorTable[10][2])
            case BrightYellow   => AnsiColor.TrueColor(colorTable[11][0], colorTable[11][1], colorTable[11][2])
            case BrightBlue     => AnsiColor.TrueColor(colorTable[12][0], colorTable[12][1], colorTable[12][2])
            case BrightMagenta  => AnsiColor.TrueColor(colorTable[13][0], colorTable[13][1], colorTable[13][2])
            case BrightCyan     => AnsiColor.TrueColor(colorTable[14][0], colorTable[14][1], colorTable[14][2])
            case BrightWhite    => AnsiColor.TrueColor(colorTable[15][0], colorTable[15][1], colorTable[15][2])
            case IndexedColor(x)    => AnsiColor.TrueColor(colorTable[Int64(x)][0], colorTable[Int64(x)][1], colorTable[Int64(x)][2])
            case _ => color
        }
    }

    public func toIndexedColor(color: AnsiColor): AnsiColor {
        match(color) {
            case Black          => AnsiColor.IndexedColor(0)
            case Red            => AnsiColor.IndexedColor(1)
            case Green          => AnsiColor.IndexedColor(2)
            case Yellow         => AnsiColor.IndexedColor(3)
            case Blue           => AnsiColor.IndexedColor(4)
            case Magenta        => AnsiColor.IndexedColor(5)
            case Cyan           => AnsiColor.IndexedColor(6)
            case White          => AnsiColor.IndexedColor(7)
            case BrightBlack    => AnsiColor.IndexedColor(8)
            case BrightRed      => AnsiColor.IndexedColor(9)
            case BrightGreen    => AnsiColor.IndexedColor(10)
            case BrightYellow   => AnsiColor.IndexedColor(11)
            case BrightBlue     => AnsiColor.IndexedColor(12)
            case BrightMagenta  => AnsiColor.IndexedColor(13)
            case BrightCyan     => AnsiColor.IndexedColor(14)
            case BrightWhite    => AnsiColor.IndexedColor(15)
            case TrueColor(r, g, b) => AnsiColor.IndexedColor(getNearestColor(r, g, b, colorTable))
            case _ => color
        }
    }

    public func toBaseColor(color: AnsiColor): AnsiColor {
        match(color) {
            case TrueColor(r, g, b) => toBaseColor(getNearestColor(r, g, b, colorTable, size: 16))
            case IndexedColor(x) =>
                let cv = if (x < 16) {
                    x
                } else {
                    let (r, g, b) = colorTable[Int64(x)]
                    getNearestColor(r, g, b,colorTable, size: 16)
                }
                toBaseColor(cv)
            case _ => color
        }
    }

    func toTrueColor(value: UInt32): AnsiColor {
        AnsiColor.TrueColor(UInt8(value >> 16 & 0xFF), UInt8(value >> 8 & 0xFF), UInt8(value & 0xFF))
    }
}
//cjlint-ignore -end description