/* 
Copyright (c) 2024 vchuoshen6. Licensed under Mulan PSL v2.
*/

//cjlint-ignore -start !G.OTH.03 description
/**@file iterm2.cj
 * @brief iTerm2 终端响应解析器 (纯函数，无副作用)
 * @package ansies.terminal
 * @details 解析 iTerm2 OSC 1337 查询回复。
 *          参考：https://iterm2.com/documentation-escape-codes.html
 */
//cjlint-ignore -end description

package ansies.terminal

import std.convert.Parsable

/// CellSize (单元格尺寸) 报告
public class CellSize {
    public var width: UInt32  ///< 宽度（像数）
    public var height: UInt32 ///< 高度（像数）

    public init(width: UInt32, height: UInt32) {
        this.width = width
        this.height = height
    }
}

/// ColorReport (调色板颜色) 报告
public class ColorReport {
    public var index: UInt16 ///< 调色板索引
    public var r: UInt16    ///< 红色分量
    public var g: UInt16    ///< 绿色分量
    public var b: UInt16    ///< 蓝色分量

    public init(index: UInt16, r: UInt16, g: UInt16, b: UInt16) {
        this.index = index
        this.r = r
        this.g = g
        this.b = b
    }
}

//=== ReportCellSize =======================================
// 发送: OSC 1337 ; ReportCellSize ST
// 回复: OSC 1337 ; CellSize = <width> <height> ST

/// 解析单元格尺寸报告 — OSC 1337 ; CellSize = w h
/// @return CellSize 或 None
public func parseCellSize(raw: String): ?CellSize {
    try {
        if (let Some(parts) <- parseOSCParams(raw)) {
            if (parts.size < 3) { return None }
            if (parts[0] != "1337") { return None }
            let kv = parts[1].split("=")
            if (kv.size < 2 || kv[0] != "CellSize") { return None }
            let sizes = kv[1].split(" ")
            if (sizes.size < 2) { return None }
            let w = UInt32.parse(sizes[0])
            let h = UInt32.parse(sizes[1])
            Some(CellSize(w, h))
        } else { None }
    } catch(_) { None }
}

//=== ReportColor =========================================
// 发送: OSC 1337 ; ReportColor = <index> ST
// 回复: OSC 1337 ; Color = <index> <r> <g> <b> ST

/// 解析调色板颜色报告 — OSC 1337 ; Color = index r g b
/// @return ColorReport 或 None
public func parseColor(raw: String): ?ColorReport {
    try {
        if (let Some(parts) <- parseOSCParams(raw)) {
            if (parts.size < 2) { return None }
            if (parts[0] != "1337") { return None }
            let kv = parts[1].split("=")
            if (kv.size < 2 || kv[0] != "Color") { return None }
            let vals = kv[1].split(" ")
            if (vals.size < 4) { return None }
            let idx = UInt16.parse(vals[0])
            let r = UInt16.parse(vals[1])
            let g = UInt16.parse(vals[2])
            let b = UInt16.parse(vals[3])
            Some(ColorReport(idx, r, g, b))
        } else { None }
    } catch(_) { None }
}
