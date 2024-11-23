macro package ansies.macros

import std.ast.Tokens
import std.ast.*
import std.convert.Parsable
import std.unicode.UnicodeExtension

import ansies.csi.Color
import ansies.csi.TColor
import ansies.csi.TStyle
import ansies.csi.Style
import ansies.csi.Cursor
import ansies.csi.Screen
import ansies.csi.CleanModel

func tryParse(v: String): ?(Byte, Byte, Byte) {
    let v1 = v[1 .. (v.size - 1)].split(",")
    if (v1.size != 3) {
        throw IllegalArgumentException("参数个数不匹配！")
    }
    if (let Some(r) <- Byte.tryParse(v1[0].trim())) {
        if (let Some(g) <- Byte.tryParse(v1[1].trim())) {
            if (let Some(b) <- Byte.tryParse(v1[2].trim())) {
                return (r, g, b)
            }
        }
    }
    throw IllegalArgumentException("参数类型不匹配！")
}

public macro color(input: Tokens): Tokens {
    let inputStr = input.toString().trim()
    var colors: Array<String>
    if (inputStr.startsWith("(")) {
        colors = Array<String>(2, repeat: "")
        var idx = 0
        while (idx < inputStr.size) {
            if (Rune(inputStr[idx]) == r')') {
                colors[0] = inputStr[0 .. (idx + 1)]
                break;
            }
            idx ++
        }
        while (idx < inputStr.size) {
            if (Rune(inputStr[idx]) == r'(') {
                colors[1] = inputStr[idx .. inputStr.size]
                break;
            }
            idx ++
        }
    } else {
        colors = inputStr.split(",", removeEmpty: true)
    }

    if (colors.size != 2) {
        throw IllegalArgumentException("需要两个参数！")
    }

    if (let Some(fg) <- TColor.tryParse(colors[0].trim())) {
        if (let Some(bg) <- TColor.tryParse(colors[1].trim())) {
            return quote(
                print( $(Color.fbColor(fg, bg)) )
            )
        }
    }

    if (let Some(fg) <- Byte.tryParse(colors[0].trim())) {
        if (let Some(bg) <- Byte.tryParse(colors[1].trim())) {           
            return quote(
                print( $(Color.foreground(fg) + Color.background(bg)) )
            )
        }
    }

    if (let Some(fg) <- tryParse(colors[0].trim())) {
        if (let Some(bg) <- tryParse(colors[1].trim())) {           
            return quote(
                print( $(Color.foreground(fg[0], fg[1], fg[2]) + Color.background(bg[0], bg[1], bg[2])) )
            )
        }
    }

    throw IllegalArgumentException("参数不匹配！")
}

public macro foreground(input: Tokens): Tokens {
    let v = input.toString().trim()
    if (let Some(color) <- TColor.tryParse(v)) {
        return quote(
            print( $(Color.foreground(color)) )
        )
    }

    if (let Some(color) <- Byte.tryParse(v)) {
        return quote(
            print( $(Color.foreground(color)) )
        )
    }

    if (let Some(color) <- tryParse(v)) {
        return quote(
            print( $(Color.foreground(color[0], color[1], color[2])) )
        )
    }

    throw IllegalArgumentException("参数数量或参数类型不匹配")
}

public macro background(input: Tokens): Tokens {
    let v = input.toString().trim()
    if (let Some(color) <- TColor.tryParse(v)) {
        return quote(
            print( $(Color.background(color)) )
        )
    }

    if (let Some(color) <- Byte.tryParse(v)) {
        return quote(
            print( $(Color.background(color)) )
        )
    }

    if (let Some(color) <- tryParse(v)) {
        return quote(
            print( $(Color.background(color[0], color[1], color[2])) )
        )
    }

    throw IllegalArgumentException("参数数量或参数类型不匹配")
}

public macro styles(input: Tokens): Tokens {
    let inputs = input.toString().split(",")
    let ss = Array<TStyle>(inputs.size, {i => TStyle.parse(inputs[i].trim())})
    return quote(
        print( $(Style.styles(ss)) )
    )
}

public macro unstyles(input: Tokens): Tokens {
    let inputs = input.toString().split(",")
    let ss = Array<TStyle>(inputs.size, {i => TStyle.parse(inputs[i].trim())})
    return quote(
        print( $(Style.unstyles(ss)) )
    )
}

public macro gotoxy(input: Tokens): Tokens {
    let pos = Array<UInt16>(2, {i => UInt16.parse(input[i].value.trim())})
    return quote(
        print( $(Cursor.position(pos[0], pos[1])) )
    )
}

public macro scroll(input: Tokens): Tokens {
    return quote(
        print( $(Screen.scrollDown(UInt16.parse(input[0].value.trim()))) )
    )
}

public macro resetALL(input: Tokens): Tokens {
    if (input.size > 0) {
        throw IllegalArgumentException("重置输出不需要参数！")
    }
    return quote(
        print( $(Color.reset() + Cursor.reset()) )
    )
}

public macro clearScreen(input: Tokens): Tokens {
    if (input.size > 0) {
        throw IllegalArgumentException("清除屏幕不需要参数！")
    }
    return quote(
        print( $(Screen.clear(CleanModel.ENTIRE)) )
    )
}