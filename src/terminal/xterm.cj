/* 
Copyright (c) 2024 vchuoshen6. Licensed under Mulan PSL v2.
*/

/**@file xterm.cj
 * @brief xterm 终端响应解析器 (纯函数，无副作用)
 * @package ansies.terminal
 */
package ansies.terminal

import std.convert.Parsable

/// 窗口字符大小报告
public class WindowSize {
    public var rows: UInt16
    public var cols: UInt16

    public init(rows: UInt16, cols: UInt16) {
        this.rows = rows
        this.cols = cols
    }
}

/// 窗口像素大小报告
public class WindowPixels {
    public var width: UInt32
    public var height: UInt32

    public init(width: UInt32, height: UInt32) {
        this.width = width
        this.height = height
    }
}

/// 窗口位置报告
public class WindowPosition {
    public var x: UInt32
    public var y: UInt32

    public init(x: UInt32, y: UInt32) {
        this.x = x
        this.y = y
    }
}

//=== 窗口大小（字符数）======================================
// 发送: XTWINOPTS(["18"])   →   "\033[18t"
// 回复: "\033[8;rows;colst"

/// 解析窗口字符大小 — CSI 8 ; rows ; cols t
/// @return WindowSize 或 None
public func parseWindowSize(raw: String): ?WindowSize {
    try {
        if (let Some(parts) <- parseCSIParams(raw, terms: "t")) {
            if (parts.size < 3 || parts[0] != "8") { return None }
            let rows = UInt16.parse(parts[1])
            let cols = UInt16.parse(parts[2])
            Some(WindowSize(rows, cols))
        } else { None }
    } catch(_) { None }
}

//=== 窗口像素大小 ===========================================
// 发送: XTWINOPTS(["14"])   →   "\033[14t"
// 回复: "\033[4;w;ht"

/// 解析窗口像素大小 — CSI 4 ; w ; h t
/// @return WindowPixels 或 None
public func parseWindowPixels(raw: String): ?WindowPixels {
    try {
        if (let Some(parts) <- parseCSIParams(raw, terms: "t")) {
            if (parts.size < 3 || parts[0] != "4") { return None }
            let w = UInt32.parse(parts[1])
            let h = UInt32.parse(parts[2])
            Some(WindowPixels(w, h))
        } else { None }
    } catch(_) { None }
}

//=== 窗口位置 ================================================
// 发送: XTWINOPTS(["13"])   →   "\033[13t"
// 回复: "\033[3;x;yt"

/// 解析窗口位置 — CSI 3 ; x ; y t
/// @return WindowPosition 或 None
public func parseWindowPosition(raw: String): ?WindowPosition {
    try {
        if (let Some(parts) <- parseCSIParams(raw, terms: "t")) {
            if (parts.size < 3 || parts[0] != "3") { return None }
            let x = UInt32.parse(parts[1])
            let y = UInt32.parse(parts[2])
            Some(WindowPosition(x, y))
        } else { None }
    } catch(_) { None }
}

//=== 窗口状态 ================================================
// 发送: XTWINOPTS(["11"])   →   "\033[11t"
// 回复: "\033[1;statet"  (1=正常, 2=最小化)

/// 解析窗口状态 — CSI 1 ; state t
/// @return state: 1=正常, 2=最小化; None=不匹配
public func parseWindowState(raw: String): ?UInt8 {
    try {
        if (let Some(parts) <- parseCSIParams(raw, terms: "t")) {
            if (parts.size < 2 || parts[0] != "1") { return None }
            Some(UInt8.parse(parts[1]))
        } else { None }
    } catch(_) { None }
}
