package ansies.core

/**@file ansi_color.cj
 * @brief 颜色类型与 SGR 颜色序列生成，支持颜色升降级
 * @package ansies.core
 */

import std.convert.{Parsable, Formattable}
import std.collection.HashMap

//cjlint-ignore -start !G.VAR.02 description
private const COLORSTEPS: VArray<UInt8, $6> = [
    0, 95, 135, 175, 215, 255
]

private let PALETTE: Array<(UInt8, UInt8, UInt8)> = Array<(UInt8, UInt8, UInt8)>(256, { i =>
    match(i) {
        case 0   => (0, 0, 0)       // 0: Black
        case 1   => (128, 0, 0)     // 1: Maroon
        case 2   => (0, 128, 0)     // 2: Green
        case 3   => (128, 128, 0)   // 3: Olive
        case 4   => (0, 0, 128)     // 4: Navy
        case 5   => (128, 0, 128)   // 5: Purple
        case 6   => (0, 128, 128)   // 6: Teal
        case 7   => (192, 192, 192) // 7: Silver
        case 8   => (128, 128, 128) // 8: Grey
        case 9   => (255, 0, 0)     // 9: Red
        case 10  => (0, 255, 0)     // 10: Lime
        case 11  => (255, 255, 0)   // 11: Yellow
        case 12  => (0, 0, 255)     // 12: Blue
        case 13  => (255, 0, 255)   // 13: Magenta
        case 14  => (0, 255, 255)   // 14: Cyan
        case 15  => (255, 255, 255)  // 15: White
        case _   => 
            if (i < 232) {
                let offset = Int64(i - 16)
                (COLORSTEPS[offset / 36], COLORSTEPS[(offset % 36) / 6], COLORSTEPS[offset % 6])
            } else {
                let gray = UInt8((i - 232) * 10 + 8)
                let v = UInt8(min(255, max(0, gray)))
                (v, v, v)
            }
    }
})
//cjlint-ignore -end description

// In class IllegalArgumentException
private func toBaseColor(x: UInt8): AnsiColor {
    match(x) {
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
        case _  => throw IllegalArgumentException("无效的参数，必须在区间0..=15内。")
    }
}

private func getNearestColor(r:UInt8, g: UInt8, b: UInt8): AnsiColor {
    var best = -1
    var minDist = Float32.Max //cjlint-ignore !G.VAR.02 description
    for (i in 0 .. 16) {
        let (ir, ig, ib) = PALETTE[i]
        let dist = 
            (0.299 * (Float32(r) - Float32(ir)) * (Float32(r) - Float32(ir))) + 
            (0.587 * (Float32(g) - Float32(ig)) * (Float32(g) - Float32(ig))) +
            (0.114 * (Float32(b) - Float32(ib)) * (Float32(b) - Float32(ib)))
        if (minDist > dist) {
            minDist = dist
            best = i
        }
    }
    toBaseColor(UInt8(best))
}

public enum AnsiColor <: Equatable<AnsiColor> & Parsable<AnsiColor> & ToString {
    | Black             //Black
    | Red               //Maroon
    | Green             //Green
    | Yellow            //Olive
    | Blue              //Navy
    | Magenta           //Purple
    | Cyan              //Teal
    | White             //Silver
    | BrightBlack       //Gray
    | BrightRed         //Red
    | BrightGreen       //Lime
    | BrightYellow      //Yellow
    | BrightBlue        //Blue
    | BrightMagenta     //Magenta
    | BrightCyan        //Cyan
    | BrightWhite       //White
    | IndexedColor(/*idx*/UInt8)     //8位索引色
    | TrueColor(/*R*/UInt8, /*G*/UInt8, /*B*/UInt8)  //24位真彩色

    public operator func ==(ot: AnsiColor): Bool {
        this.toString() == ot.toString()
    }

    public func toString(): String {
        match (this) {
            case Black          => "Black"
            case Red            => "Red"
            case Green          => "Green"
            case Yellow         => "Yellow"
            case Blue           => "Blue"
            case Magenta        => "Magenta"
            case Cyan           => "Cyan"
            case White          => "White"
            case BrightBlack    => "BrightBlack"
            case BrightRed      => "BrightRed"
            case BrightGreen    => "BrightGreen"
            case BrightYellow   => "BrightYellow"
            case BrightBlue     => "BrightBlue"
            case BrightMagenta  => "BrightMagenta"
            case BrightCyan     => "BrightCyan"
            case BrightWhite    => "BrightWhite"
            case IndexedColor(x)     => "#" + x.format("02x")
            case TrueColor(r, g, b)  => "#" + r.format("02x") + g.format("02x") + b.format("02x")
        }
    }

    public static func tryParse(value: String): ?AnsiColor {
        try {
            parse(value)
        } catch(_) {
            None
        }
    }

    // in class IllegalFormatException
    public static func parse(value: String): AnsiColor {
        match (value.trimAscii().toAsciiLower()) {
            case "black"          =>  Black        
            case "red"            =>  Red          
            case "green"          =>  Green        
            case "yellow"         =>  Yellow       
            case "blue"           =>  Blue         
            case "magenta"        =>  Magenta      
            case "cyan"           =>  Cyan         
            case "white"          =>  White        
            case "brightblack"    =>  BrightBlack  
            case "brightred"      =>  BrightRed    
            case "brightgreen"    =>  BrightGreen  
            case "brightyellow"   =>  BrightYellow 
            case "brightblue"     =>  BrightBlue   
            case "brightmagenta"  =>  BrightMagenta
            case "brightcyan"     =>  BrightCyan   
            case "brightwhite"    =>  BrightWhite  
            case _                => 
                if (value.startsWith("#")) {
                    if (value.size == 3) {
                        IndexedColor(UInt8.parse("0x" + value[1 .. 3]))
                    } else if (value.size == 7) {
                        TrueColor(
                            UInt8.parse("0x" + value[1 .. 3]),
                            UInt8.parse("0x" + value[3 .. 5]),
                            UInt8.parse("0x" + value[5 .. 7])
                        )
                    } else {
                        throw IllegalFormatException("无效的颜色字符串格式！")
                    }
                } else {
                    throw IllegalFormatException("无效的颜色字符串格式！")
                }
        }
    }

    //生成转义序列代码，以备多种控制时混合
    public func toEscapedCode(background!: Bool = false): Array<Byte> {
        let code: Array<Byte> = match (this) {
            case Black          => [30]
            case Red            => [31]
            case Green          => [32]
            case Yellow         => [33]
            case Blue           => [34]
            case Magenta        => [35]
            case Cyan           => [36]
            case White          => [37]
            case BrightBlack    => [90]
            case BrightRed      => [91]
            case BrightGreen    => [92]
            case BrightYellow   => [93]
            case BrightBlue     => [94]
            case BrightMagenta  => [95]
            case BrightCyan     => [96]
            case BrightWhite    => [97]
            case IndexedColor(idx)   => [38, 5, idx]
            case TrueColor(r, g, b)  => [38, 2, r, g, b]
        }
        if (background) {
            code[0] += 10
        } 
            
        code
    }

    public func getRGB(): (UInt8, UInt8, UInt8) {
        match(this) {
            case TrueColor(r, g, b) => (r, g, b)
            case _ => toTrueColor().getRGB()
        }
    }

    public func toTrueColor(): AnsiColor {
        match(this) {
            case Black          => AnsiColor.TrueColor(PALETTE[0][0], PALETTE[0][1], PALETTE[0][2])
            case Red            => AnsiColor.TrueColor(PALETTE[1][0], PALETTE[1][1], PALETTE[1][2])
            case Green          => AnsiColor.TrueColor(PALETTE[2][0], PALETTE[2][1], PALETTE[2][2])
            case Yellow         => AnsiColor.TrueColor(PALETTE[3][0], PALETTE[3][1], PALETTE[3][2])
            case Blue           => AnsiColor.TrueColor(PALETTE[4][0], PALETTE[4][1], PALETTE[4][2])
            case Magenta        => AnsiColor.TrueColor(PALETTE[5][0], PALETTE[5][1], PALETTE[5][2])
            case Cyan           => AnsiColor.TrueColor(PALETTE[6][0], PALETTE[6][1], PALETTE[6][2])
            case White          => AnsiColor.TrueColor(PALETTE[7][0], PALETTE[7][1], PALETTE[7][2])
            case BrightBlack    => AnsiColor.TrueColor(PALETTE[8][0], PALETTE[8][1], PALETTE[8][2])
            case BrightRed      => AnsiColor.TrueColor(PALETTE[9][0], PALETTE[9][1], PALETTE[9][2])
            case BrightGreen    => AnsiColor.TrueColor(PALETTE[10][0], PALETTE[10][1], PALETTE[10][2])
            case BrightYellow   => AnsiColor.TrueColor(PALETTE[11][0], PALETTE[11][1], PALETTE[11][2])
            case BrightBlue     => AnsiColor.TrueColor(PALETTE[12][0], PALETTE[12][1], PALETTE[12][2])
            case BrightMagenta  => AnsiColor.TrueColor(PALETTE[13][0], PALETTE[13][1], PALETTE[13][2])
            case BrightCyan     => AnsiColor.TrueColor(PALETTE[14][0], PALETTE[14][1], PALETTE[14][2])
            case BrightWhite    => AnsiColor.TrueColor(PALETTE[15][0], PALETTE[15][1], PALETTE[15][2])
            case IndexedColor(x)    => AnsiColor.TrueColor(PALETTE[Int64(x)][0], PALETTE[Int64(x)][1], PALETTE[Int64(x)][2])
            case _ => this
        }
    }

    public func toIndexedColor(): AnsiColor {
        match(this) {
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
            case TrueColor(r, g, b) =>
                //是否为纯灰度或极度接近灰色
                let isGrayScale = max(r, g, b) - min(r, g, b) < 8  //cjlint-ignore !G.VAR.02 description
                var best = -1
                var minDist = Float32.Max  //cjlint-ignore !G.VAR.02 description
                for (i in 0 .. 256) {
                    if (isGrayScale) {
                        // 232-255是纯灰度，0, 7, 8, 15 是基础色里的黑白灰
                        if (i < 232 || i != 0 || i != 7 || i != 8 || i != 15) { continue }
                    } else if (i > 232) { continue } // 232-255是纯灰度，0, 7, 8, 15 是基础色里的黑白灰
                    let (ir, ig, ib) = PALETTE[i]

                    // 使用人眼生理感官加权算法 (W3C 亮度公式)
                    let dist = 
                        (0.299 * (Float32(r) - Float32(ir)) * (Float32(r) - Float32(ir))) + 
                        (0.587 * (Float32(g) - Float32(ig)) * (Float32(g) - Float32(ig))) +
                        (0.114 * (Float32(b) - Float32(ib)) * (Float32(b) - Float32(ib)))
                    if (minDist > dist) {
                        minDist = dist
                        best = i
                    }
                }
                AnsiColor.IndexedColor(UInt8(best))
            case _ => this
        }
    }

    public func toBaseColor(): AnsiColor {
        match(this) {
            case TrueColor(r, g, b) => getNearestColor(r, g, b)
            case IndexedColor(x) =>
                if (x < 16) {
                    toBaseColor(x)
                } else {
                    let (r, g, b) = PALETTE[Int64(x)]
                    getNearestColor(r, g, b)
                }
            case _ => this
        }
    }

    // 允许用户从自定义的调色板中创建真彩色，支持RGB和32位整数两种类型的调色板。
    // In class IllegalArgumentException
    public static func createFrom(name: String, palette: HashMap<String, (R:Byte, G:Byte, B:Byte)>): AnsiColor {
        if (! palette.contains(name)) {
            throw IllegalArgumentException("调色板中不存在颜色名称: ${name}")
        }
        let (r, g, b) = palette[name]
        AnsiColor.TrueColor(r, g, b)
    }
    // In class IllegalArgumentException
    public static func createFrom(name: String, palette: HashMap<String, UInt32>): AnsiColor {
        if (! palette.contains(name)) {
            throw IllegalArgumentException("调色板中不存在颜色名称: ${name}")
        }
        let value = palette[name]
        AnsiColor.TrueColor(UInt8((value >> 16) & 0xFF), UInt8((value >> 8) & 0xFF), UInt8(value & 0xFF))
    }
}