package ansies.core

import std.convert.Parsable
import std.collection.HashMap

public enum AnsiColor <: Equatable<AnsiColor> & Parsable<AnsiColor> & ToString {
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
        let (r, g, b)= palette[name]
        let rgb = UInt32(r) << 16 | UInt32(g) << 8 | UInt32(b)
        AnsiColor.Color24b(rgb)
    }

    public static func createFrom(name: String, palette: HashMap<String, UInt32>): AnsiColor {
        AnsiColor.Color24b(palette[name])
    }

}