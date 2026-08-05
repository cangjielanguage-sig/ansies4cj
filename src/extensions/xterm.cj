/* 
Copyright (c) 2024 vchuoshen6. Licensed under Mulan PSL v2.
*/

/**@file xterm.cj
 * @brief xterm 终端响应解析器 (纯函数，无副作用)
 * @package ansies.extensions
 */
package ansies.extensions

import std.convert.Parsable
import ansies.core.{SM, RM, XTWINOPTS, parseCSIParams}

/**@class XTerm
 * @brief xterm 扩展控制序列
 */
public class XTerm {
    //=== 括号粘贴模式 (Bracketed Paste Mode) ===//


    ///< 启用括号粘贴模式 (CSI ? 2004 h)
    public static func enableBracketedPaste(): String { SM(["?2004"]) }
    ///< 禁用括号粘贴模式 (CSI ? 2004 l)
    public static func disableBracketedPaste(): String { RM(["?2004"]) }


    //=== 焦点事件 (Focus Events) ===//


    ///< 启用焦点进入/离开事件 (CSI ? 1004 h)
    public static func enableFocusEvents(): String { SM(["?1004"]) }
    ///< 禁用焦点进入/离开事件 (CSI ? 1004 l)
    public static func disableFocusEvents(): String { RM(["?1004"]) }


    //=== 同步输出 (Synchronized Output) ===//


    ///< 启用同步输出模式 (CSI ? 2026 h)
    public static func enableSyncOutput(): String { SM(["?2026"]) }
    ///< 禁用同步输出 (CSI ? 2026 l)
    public static func disableSyncOutput(): String { RM(["?2026"]) }


    //=== 鼠标追踪 (Mouse Tracking) ===//


    ///< 启用普通鼠标追踪 (仅按钮事件, CSI ? 1000 h)
    public static func enableMouseNormal(): String { SM(["?1000"]) }
    ///< 禁用鼠标追踪 (CSI ? 1000 l)
    public static func disableMouseNormal(): String { RM(["?1000"]) }
    ///< 启用鼠标悬停追踪 (按钮+移动, CSI ? 1002 h)
    public static func enableMouseHilite(): String { SM(["?1002"]) }
    ///< 禁用鼠标悬停追踪 (CSI ? 1002 l)
    public static func disableMouseHilite(): String { RM(["?1002"]) }
    ///< 启用鼠标任意移动追踪 (CSI ? 1003 h)
    public static func enableMouseCell(): String { SM(["?1003"]) }
    ///< 禁用鼠标任意移动追踪 (CSI ? 1003 l)
    public static func disableMouseCell(): String { RM(["?1003"]) }
    ///< 启用 SGR 鼠标模式 (CSI ? 1006 h) — 解决 223 行列限制
    public static func enableMouseSgr(): String { SM(["?1006"]) }
    ///< 禁用 SGR 鼠标模式 (CSI ? 1006 l)
    public static func disableMouseSgr(): String { RM(["?1006"]) }
    ///< 启用鼠标滚轮事件转发 (CSI ? 10062 h)
    public static func enableMouseAltScroll(): String { SM(["?10062"]) }
    ///< 禁用鼠标滚轮事件转发 (CSI ? 10062 l)
    public static func disableMouseAltScroll(): String { RM(["?10062"]) }


    //=== 窗口操作 (Window Manipulation) ===//


    ///< 报告窗口大小（字符数） (CSI 18 t)
    public static func reportWindowSize(): String { XTWINOPTS(["18"]) }
    ///< 报告窗口像素大小 (CSI 14 t)
    public static func reportWindowPixels(): String { XTWINOPTS(["14"]) }
    ///< 报告窗口位置 (CSI 13 t)
    public static func reportWindowPosition(): String { XTWINOPTS(["13"]) }
    ///< 报告窗口状态 (CSI 11 t) — 返回 1=正常 / 2=最小化
    public static func reportWindowState(): String { XTWINOPTS(["11"]) }
    ///< 最大化窗口 (CSI 9 ; 1 t)
    public static func maximizeWindow(): String { XTWINOPTS(["9", "1"]) }
    ///< 最小化窗口 (CSI 2 t)
    public static func minimizeWindow(): String { XTWINOPTS(["2"]) }
    ///< 恢复窗口 (CSI 9 ; 0 t)
    public static func restoreWindow(): String { XTWINOPTS(["9", "0"]) }
    ///< 移动窗口到指定坐标 (CSI 3 ; x ; y t)
    public static func moveWindow(x: UInt16, y: UInt16): String { XTWINOPTS(["3", x.toString(), y.toString()]) }
    ///< 调整窗口大小（像素） (CSI 4 ; w ; h t)
    public static func resizeWindowPixels(w: UInt16, h: UInt16): String { XTWINOPTS(["4", w.toString(), h.toString()]) }
    ///< 调整窗口大小（字符） (CSI 8 ; rows ; cols t)
    public static func resizeWindowChars(rows: UInt16, cols: UInt16): String { XTWINOPTS(["8", rows.toString(), cols.toString()]) }
    ///< 将窗口提升到堆栈顶部 (CSI 5 t)
    public static func raiseWindow(): String { XTWINOPTS(["5"]) }
    ///< 将窗口降低到堆栈底部 (CSI 6 t)
    public static func lowerWindow(): String { XTWINOPTS(["6"]) }
    ///< 刷新窗口 (CSI 7 t)
    public static func refreshWindow(): String { XTWINOPTS(["7"]) }


    //=== 应用模式 (Application Modes) ===//


    ///< 启用应用模式键盘 (CSI ? 1 h) — 方向键发送 OABCD
    public static func enableAppKeypad(): String { SM(["?1"]) }
    ///< 禁用应用模式键盘 (CSI ? 1 l)
    public static func disableAppKeypad(): String { RM(["?1"]) }
}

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
