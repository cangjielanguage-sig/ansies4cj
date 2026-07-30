/* 
Copyright (c) 2024 vchuoshen6. Licensed under Mulan PSL v2.
*/

/**@file ecma48.cj
 * @brief ECMA-48 终端响应解析器 (纯函数，无副作用)
 * @package ansies.terminal
 */
package ansies.terminal

import std.collection.ArrayList
import std.convert.Parsable

/// CPR (Cursor Position Report) 解析结果
public class CprResult {
    public var row: UInt8
    public var col: UInt8

    public init(row: UInt8, col: UInt8) {
        this.row = row
        this.col = col
    }
}

//=== CPR: Cursor Position Report ========================
// 发送: DSR(["6"])   →   "\033[6n"
// 回复: "\033[row;colR"

/// 解析光标位置报告 — CSI row ; col R
/// @return CprResult 或 None
public func parseCpr(raw: String): ?CprResult {
    try {
        if (let Some(parts) <- parseCSIParams(raw, terms: "R")) {
            if (parts.size < 2) { return None }
            let row = UInt8.parse(parts[0])
            let col = UInt8.parse(parts[1])
            Some(CprResult(row, col))
        } else { None }
    } catch(_) { None }
}

//=== DA: Device Attributes (Primary) =====================
// 发送: DA([""]) / DA(["0"])   →   "\033[c" / "\033[0c"
// 回复: "\033[?attrs;...c"

/// 解析设备属性报告 — CSI ? attrs ; ... c
/// @return Some(属性值列表) 或 None
public func parseDA(raw: String): ?Array<UInt16> {
    try {
        if (let Some(parts) <- parseCSIParams(raw, terms: "c")) {
            let result = ArrayList<UInt16>()
            for (s in parts) {
                if (s.startsWith("?")) {
                    let trimmed = s[1 .. s.size]
                    if (!trimmed.isEmpty()) { result.add(UInt16.parse(trimmed)) }
                } else if (!s.isEmpty()) {
                    result.add(UInt16.parse(s))
                }
            }
            Some(result.toArray())
        } else { None }
    } catch(_) { None }
}

//=== DSR: Device Status Report ==========================
// 发送: DSR(["5"])   →   "\033[5n"
// 回复: "\033[0n" (正常) 或 "\033[3n" (故障)

/// 解析设备状态报告 — CSI Ps n
/// @return Some(status) 0=正常, 3=故障; None=不匹配
public func parseDSR(raw: String): ?UInt8 {
    try {
        if (let Some(parts) <- parseCSIParams(raw, terms: "n")) {
            if (parts.size == 0) { return None }
            Some(UInt8.parse(parts[0]))
        } else { None }
    } catch(_) { None }
}
