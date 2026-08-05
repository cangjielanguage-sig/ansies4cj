/* 
Copyright (c) 2024 vchuoshen6. Licensed under Mulan PSL v2.
*/

/**@file response.cj
 * @brief 标准族终端响应解析器 (纯函数，无副作用)
 * @package ansies.api
 * @details 解析 ECMA-48 与 DEC 标准族终端回复。
 *          包括：CPR/DA/DSR（ECMA-48）、Secondary DA/DEC private mode/DECRQSS（DEC）。
 *          结果类型（CprResult/SecondaryDAInfo/DECRQSSResult）定义于 core。
 *          单一终端专有的解析（xterm 窗口、iTerm2 单元格等）见 extensions 包。
 */
package ansies.api

import std.collection.ArrayList
import std.convert.Parsable
import ansies.core.{DCS, ST, BEL, parseCSIParams, stripOSC, CprResult, SecondaryDAInfo, DECRQSSResult, OscColor, PaletteColor}

/**@class Response
 * @brief 标准族终端响应解析器封装（ECMA-48 + DEC）
 * @details 纯函数静态方法，解析调用方提供的原始回复字符串，不读写 stdin。
 *          - ECMA-48: CPR/DA/DSR
 *          - DEC: Secondary DA / DEC private mode / DECRQSS
 */
public class Response {
    //=== CPR: Cursor Position Report ========================
    // 发送: DSR(["6"])   →   "\033[6n"
    // 回复: "\033[row;colR"

    /// 解析光标位置报告 — CSI row ; col R
    /// @return CprResult 或 None
    public static func parseCpr(raw: String): ?CprResult {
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
    public static func parseDA(raw: String): ?Array<UInt16> {
        try {
            if (let Some(parts) <- parseCSIParams(raw, terms: "c")) {
                let result = ArrayList<UInt16>()
                for (s in parts) {
                    if (s.startsWith("?")) {
                        let trimmed = s[1 .. s.size] //cjlint-ignore !G.VAR.02 description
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
    public static func parseDSR(raw: String): ?UInt8 {
        try {
            if (let Some(parts) <- parseCSIParams(raw, terms: "n")) {
                if (parts.size == 0) { return None }
                Some(UInt8.parse(parts[0]))
            } else { None }
        } catch(_) { None }
    }

    //=== Secondary DA: Device Attributes (Secondary) =========
    // 发送: DA([">0"])   →   "\033[>0c"
    // 回复: "\033[>Pp;Pv;Pc" (VT220+)

    /// 解析次生设备属性报告 — CSI > Pp ; Pv ; Pc c
    /// @return SecondaryDAInfo 或 None
    public static func parseSecondaryDA(raw: String): ?SecondaryDAInfo {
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
    public static func parseDECMode(raw: String): ?Array<UInt16> {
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

    //=== DECRQSS: Request Selection or Setting ==============
    // 查询: DCS $ q <功能> ST
    // 回复: DCS 1 $ r <设置值> ST  (有效)
    //        DCS 0 $ r ST           (无效)

    /// 解析 DECRQSS 响应 — DCS 状态 $ r 设置值 ST
    /// @param raw 终端原始回复字符串
    /// @return DECRQSSResult 或 None
    public static func parseDECRQSS(raw: String): ?DECRQSSResult {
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

    //=== OSC 颜色查询响应 ======================================
    // 请求: OSC 10 ; ? ST    回复: OSC 10 ; rgb:rrrr/gggg/bbbb ST
    // 请求: OSC 4 ; idx ; ? ST  回复: OSC 4 ; idx ; rgb:rrrr/gggg/bbbb ST

    /// 解析 OSC 颜色查询响应 — OSC Ps ; rgb:rrrr/gggg/bbbb
    /// @param raw 终端原始回复字符串
    /// @return OscColor 或 None
    /// @note 仅接受标准 16 位 rgb:RRRR/GGGG/BBBB（每通道 4 位 hex）；
    ///       短格式（8/12 位）与 #rrggbb 属终端特有变体，由 extensions 各终端处理。
    public static func parseOscColor(raw: String): ?OscColor {
        try {
            if (let Some(body) <- stripOSC(raw)) {
                for (s in body.split(";")) {
                    if (s.startsWith("rgb:")) {
                        let channels = s[4 .. s.size].split("/")
                        if (channels.size < 3) { return None }
                        // 标准 16 位格式：每通道恰好 4 位 hex
                        if (channels[0].size != 4 || channels[1].size != 4 || channels[2].size != 4) {
                            return None
                        }
                        let r = UInt16.parse("0x" + channels[0])
                        let g = UInt16.parse("0x" + channels[1])
                        let b = UInt16.parse("0x" + channels[2])
                        return Some(OscColor(r, g, b))
                    }
                }
                None
            } else { None }
        } catch(_) { None }
    }

    /// 解析 OSC 调色板颜色查询响应 — OSC 4 ; idx ; rgb:rrrr/gggg/bbbb
    /// @param raw 终端原始回复字符串
    /// @return PaletteColor 或 None
    public static func parsePaletteColor(raw: String): ?PaletteColor {
        try {
            if (let Some(body) <- stripOSC(raw)) {
                let parts = body.split(";")
                if (parts.size < 3) { return None }
                if (parts[0] != "4") { return None }
                let idx = UInt16.parse(parts[1])
                if (let Some(c) <- parseOscColor(raw)) {
                    Some(PaletteColor(idx, c))
                } else { None }
            } else { None }
        } catch(_) { None }
    }
}
