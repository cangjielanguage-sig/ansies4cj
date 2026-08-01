/* 
Copyright (c) 2024 vchuoshen6. Licensed under Mulan PSL v2.
*/

/**@file response.cj
 * @brief DEC 终端响应解析器 (纯函数，无副作用)
 * @package ansies.dec
 * @details 解析 DEC VTxxx 私用响应。
 *          包括：Secondary DA（次生设备属性）、DEC private mode 查询等。
 */
package ansies.dec

import std.collection.ArrayList
import std.convert.Parsable
import ansies.core.{DCS, ST, BEL}
import ansies.terminal.parseCSIParams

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

/// DECRQSS 响应解析结果
public class DECRQSSResult {
    public var valid: Bool     ///< 是否有效（1=有效, 0=无效）
    public var value: String   ///< 查询到的设置值（有效时）

    public init(valid: Bool, value: String) {
        this.valid = valid
        this.value = value
    }
}

//=== DECRQSS: Request Selection or Setting ==============
// 查询: DCS $ q <功能> ST
// 回复: DCS 1 $ r <设置值> ST  (有效)
//        DCS 0 $ r ST           (无效)

/// 解析 DECRQSS 响应 — DCS 状态 $ r 设置值 ST
/// @param raw 终端原始回复字符串
/// @return DECRQSSResult 或 None
public func parseDECRQSS(raw: String): ?DECRQSSResult {
    try {
        // 剥离 DCS 前缀 (\033P)
        if (raw.startsWith(DCS)) {
            var body = raw[2 .. raw.size]
            // 剥离 ST 终止符 (\033\\) 或 BEL (\a)
            if (body.endsWith(ST)) {
                body = body[0 .. body.size - 2]
            } else if (body.endsWith(BEL.toString())) {
                body = body[0 .. body.size - 1]
            }
            // 期望格式: 状态 $ r 设置值（无空格，如 "1$r5;20r"）
            if (body.size < 3) { return None }
            let status = Rune(body[0])
            let valid = status == r'1'
            let value = if (body.size > 3) { body[3 .. body.size] } else { "" }
            Some(DECRQSSResult(valid, value))
        } else {
            None
        }
    } catch(_) { None }
}
