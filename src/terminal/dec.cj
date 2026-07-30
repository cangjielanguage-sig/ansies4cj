/* 
Copyright (c) 2024 vchuoshen6. Licensed under Mulan PSL v2.
*/

/**@file dec.cj
 * @brief DEC 终端响应解析器 (纯函数，无副作用)
 * @package ansies.terminal
 */
package ansies.terminal

import std.collection.ArrayList
import std.convert.Parsable

/// Secondary DA (次生设备属性) 解析结果
public class SecondaryDAInfo {
    public var termType: UInt16  ///< 终端类型 (1=VT220, 2=VT240, …)
    public var version: UInt16   ///< 固件版本
    public var options: UInt16   ///< 选件数量

    public init(termType: UInt16, version: UInt16, options: UInt16) {
        this.termType = termType
        this.version = version
        this.options = options
    }
}

//=== Secondary DA: Device Attributes (Secondary) =========
// 发送: DA([">0"])   →   "\033[>0c"
// 回复: "\033[>Pp;Pv;Pc" (VT220+)

/// 解析次生设备属性报告 — CSI > Pp ; Pv ; Pc c
/// @return SecondaryDAInfo 或 None
public func parseSecondaryDA(raw: String): ?SecondaryDAInfo {
    try {
        if (let Some(parts) <- parseCSIParams(raw, terms: "c")) {
            if (parts.size < 1) { return None }
            var pp = parts[0]
            if (pp.startsWith(">")) { pp = pp[1 .. pp.size] }
            let termType = UInt16.parse(pp)
            let ver = if (parts.size >= 2) { UInt16.parse(parts[1]) } else { 0u16 }
            let opt = if (parts.size >= 3) { UInt16.parse(parts[2]) } else { 0u16 }
            Some(SecondaryDAInfo(termType, ver, opt))
        } else { None }
    } catch(_) { None }
}

//=== DEC Private Mode 响应 ==============================
// 查询: CSI ? Ps ; ... $ p   →   回复: CSI ? Ps ; ... $ y

/// 解析 DEC 模式查询响应 — CSI ? Ps ; ... $ y
/// @return Some(模式号列表) 或 None
public func parseDECMode(raw: String): ?Array<UInt16> {
    try {
        if (let Some(parts) <- parseCSIParams(raw, terms: "y")) {
            let result = ArrayList<UInt16>()
            for (s in parts) {
                if (s.startsWith("?")) {
                    result.add(UInt16.parse(s[1 .. s.size]))
                } else if (!s.isEmpty()) {
                    result.add(UInt16.parse(s))
                }
            }
            Some(result.toArray())
        } else { None }
    } catch(_) { None }
}
