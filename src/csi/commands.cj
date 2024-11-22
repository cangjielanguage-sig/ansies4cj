package ansies.csi

public func resetCorlor(): Unit {
    print(Color.reset())
}

public func setDefaultColor(): Unit {
    print(Color.default())
}

public func setColor(f: TColor, b: TColor): Unit {
    print(Color.fbColor(f, b))
}
public func setColor(f: Byte, b: Byte): Unit {
    print(Color.foreground(f) + Color.background(b))
}
public func setColor(f: (Byte, Byte, Byte), b: (Byte, Byte, Byte)): Unit {
    print(Color.foreground(f[0], f[1], f[2]) + Color.background(b[0], b[1], b[2]))
}
public func setForeground(c: TColor): Unit {
    print(Color.foreground(c))
}
public func setForeground(c: Byte): Unit {
    print(Color.foreground(c))
}
public func setForeground(R: Byte, G: Byte, B: Byte): Unit {
    print(Color.foreground(R, G, B))
}
public func setBackground(c: TColor): Unit {
    print(Color.background(c))
}
public func setBackground(c: Byte): Unit {
    print(Color.background(c))
}
public func setBackground(R: Byte, G: Byte, B: Byte): Unit {
    print(Color.background(R, G, B))
}
public func setStyles(ss: Array<TStyle>): Unit {
    print(Style.styles(ss))
}

public func unsetStyles(ss: Array<TStyle>): Unit {
    print(Style.unstyles(ss))
}

public func resetCursor(): Unit {
    print(Cursor.reset())
}
public func showCursor(): Unit {
    print(Cursor.show())
}

public func hideCursor(): Unit {
    print(Cursor.hide())
}

public func moveUp(lines: UInt16): Unit {
    print(Cursor.up(lines))
}

public func moveDown(lines: UInt16): Unit {
    print(Cursor.up(lines))
}

public func moveForward(lines: UInt16): Unit {
    print(Cursor.up(lines))
}

public func moveBack(lines: UInt16): Unit {
    print(Cursor.up(lines))
}

public func gotoNextLines(count: UInt16): Unit {
    print(Cursor.nextLines(count))
}

public func gotoPrevLines(count: UInt16): Unit {
    print(Cursor.previousLines(count))
}

public func gotoColumen(col: UInt16): Unit {
    print(Cursor.horizontalAbsolute(col))
}

public func gotoXY(row: UInt16, col: UInt16): Unit {
    print(Cursor.position(row, col))
}

public func gotoPosition(row: UInt16, col: UInt16): Unit {
    print(Cursor.horizontalVerticalPosition(row, col))
}

public func clear(delSaved!: Bool = false): Unit {
    if (delSaved) {
        print(Screen.clear(CleanModel.ALL))
    } else {
        print(Screen.clear(CleanModel.ENTIRE))
    }
}

public func clearAfter(): Unit {
    print(Screen.clear(CleanModel.TOEND))
}

public func clearBefore(): Unit {
    print(Screen.clear(CleanModel.TOBEGIN))
}

public func clearLine(): Unit {
    print(Screen.clearLine(CleanModel.ENTIRE))
}

public func clearLeft(): Unit {
    print(Screen.clearLine(CleanModel.TOBEGIN))
}

public func clearRight(): Unit {
    print(Screen.clearLine(CleanModel.TOEND))
}