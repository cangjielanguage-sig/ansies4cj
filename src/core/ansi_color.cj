package ansies.core

/**@file ansi_color.cj
 * @brief 颜色类型与 SGR 颜色序列生成
 * @package ansies.core
 */

import std.convert.Parsable
import std.collection.HashMap

public enum AnsiColor <: Equatable<AnsiColor> & Parsable<AnsiColor> & ToString & Codable<AnsiColor> {
    | Black             //
    | Red               //
    | Green             //
    | Yellow            //
    | Blue              //
    | Magenta           //
    | Cyan              //
    | White             //
    | BrightBlack       //
    | BrightRed         //
    | BrightGreen       //
    | BrightYellow      //
    | BrightBlue        //
    | BrightMagenta     //
    | BrightCyan        //
    | BrightWhite       //
    | Color8b(Byte)     //
    | Color24b(UInt32)  //
    | Default           //

    public static func reset(): String {
        SGR("0")
    }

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
            case Default        => "Default"
            case Color8b(x)     => "#" + x.toString()
            case Color24b(x)    => 
                "(" + 
                String.join([(x >> 16 & 0xff).toString(), (x >> 8 & 0xff).toString(), (x & 0xff).toString()], delimiter: ";") + 
                ")"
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
            case "default"        =>  Default
            case _                => 
                if (value.startsWith("#")) {
                    Color8b(UInt8.parse(value[1 .. value.size]))
                } else if (value.startsWith("(") && value.endsWith(")")) {
                    let x = value[1 .. value.size - 1].split(",").map({s => UInt32.parse(s)})
                    Color24b(x[0] << 16 | x[1] << 8 | x[2])
                } else {
                    throw IllegalFormatException("无效的颜色字符串格式！")
                }
        }
    }

    // Codable<AnsiColor>
    // 编码方案: 0-16=命名色, 0x100+index=8bit色, 0x2000000+rgb=24bit色
    public func toInteger(): UInt64 {
        match(this) {
            case Black        => 0u64
            case Red          => 1u64
            case Green        => 2u64
            case Yellow       => 3u64
            case Blue         => 4u64
            case Magenta      => 5u64
            case Cyan         => 6u64
            case White        => 7u64
            case BrightBlack  => 8u64
            case BrightRed    => 9u64
            case BrightGreen  => 10u64
            case BrightYellow => 11u64
            case BrightBlue   => 12u64
            case BrightMagenta=> 13u64
            case BrightCyan   => 14u64
            case BrightWhite  => 15u64
            case Default      => 16u64
            case Color8b(x)   => 0x100u64 | UInt64(x)
            case Color24b(rgb)=> 0x2000000u64 | UInt64(rgb & 0x00FFFFFFu32)
        }
    }

    public static func fromInteger(v: UInt64): AnsiColor {
        if (v <= 16u64) {
            match(v) {
                case 0u64  => Black
                case 1u64  => Red
                case 2u64  => Green
                case 3u64  => Yellow
                case 4u64  => Blue
                case 5u64  => Magenta
                case 6u64  => Cyan
                case 7u64  => White
                case 8u64  => BrightBlack
                case 9u64  => BrightRed
                case 10u64 => BrightGreen
                case 11u64 => BrightYellow
                case 12u64 => BrightBlue
                case 13u64 => BrightMagenta
                case 14u64 => BrightCyan
                case 15u64 => BrightWhite
                case 16u64 => Default
                case _     => throw IllegalArgumentException("无效的颜色编码：${v}")
            }
        } else if ((v & 0x100u64) != 0u64) {
            Color8b(UInt8(v & 0xFFu64))
        } else if ((v & 0x2000000u64) != 0u64) {
            Color24b(UInt32(v & 0xFFFFFFu64))
        } else {
            throw IllegalArgumentException("无效的颜色编码：${v}")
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
            case Default        => [39]
            case Color8b(x)     => [38, 5, x]
            case Color24b(x)    => [38, 2, UInt8(x >> 16 & 0xff), UInt8(x >> 8 & 0xff), UInt8(x & 0xff)]
        }
        if (background) {
            code[0] += 10
        } 
            
        code
    }

    public static func background(color: AnsiColor): String {
        SGR(color.toEscapedCode(background: true).map({x => x.toString()}))
    }

    public static func foreground(color: AnsiColor): String {
        SGR(color.toEscapedCode(background: false).map({x => x.toString()}))
    }

    public static func createFrom(name: String, palette: HashMap<String, (R:Byte, G:Byte, B:Byte)>): AnsiColor {
        if (!palette.contains(name)) {
            throw IllegalArgumentException("调色板中不存在颜色名称: ${name}")
        }
        let (r, g, b)= palette[name]
        let rgb = UInt32(r) << 16 | UInt32(g) << 8 | UInt32(b)
        AnsiColor.Color24b(rgb)
    }

    public static func createFrom(name: String, palette: HashMap<String, UInt32>): AnsiColor {
        if (!palette.contains(name)) {
            throw IllegalArgumentException("调色板中不存在颜色名称: ${name}")
        }
        AnsiColor.Color24b(palette[name])
    }

}