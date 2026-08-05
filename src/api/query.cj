/* 
Copyright (c) 2024 vchuoshen6. Licensed under Mulan PSL v2.
*/

/**@file query.cj
 * @brief 标准族终端查询请求生成器 (纯函数，无副作用)
 * @package ansies.api
 * @details 与 Response 对偶：Query 生成查询请求序列（写 stdout 由调用方完成），
 *          Response 解析对应的终端回复。仅封装"查询类"（有响应）序列；
 *          控制类序列（光标移动/清屏/样式）见 Cursor/Screen/Style。
 */
package ansies.api

import std.collection.ArrayList
import ansies.core.{DA, DSR, DECRQSS, DECRQM, SPALETTE, SFGCOLOR, SBGCOLOR, SCURCOL}

/**@class Query
 * @brief 标准族终端查询请求封装（ECMA-48 + DEC）
 * @details 纯函数静态方法，仅生成请求序列字符串，不写入 stdout。
 *          每个方法与 Response 的解析方法一一对偶。
 *          - ECMA-48: CPR/DA/DSR 请求
 *          - DEC: Secondary DA / DEC mode / DECRQSS 请求
 */
public class Query {
    //=== CPR: Cursor Position Report ========================
    // 请求: DSR(["6"]) → "\033[6n"     回复: "\033[row;colR"

    /// 查询光标位置报告
    /// @return 请求序列（对应 Response.parseCpr）
    public static func cursorPosition(): String { DSR(["6"]) }

    //=== DA: Device Attributes (Primary) =====================
    // 请求: DA([""]) → "\033[c"        回复: "\033[?attrs;...c"

    /// 查询设备属性（主设备属性）
    /// @return 请求序列（对应 Response.parseDA）
    public static func deviceAttributes(): String { DA([""]) }

    //=== DSR: Device Status Report ==========================
    // 请求: DSR(["5"]) → "\033[5n"     回复: "\033[0n"/"\033[3n"

    /// 查询设备状态
    /// @return 请求序列（对应 Response.parseDSR）
    public static func deviceStatus(): String { DSR(["5"]) }

    //=== Secondary DA: Device Attributes (Secondary) =========
    // 请求: DA([">0"]) → "\033[>0c"    回复: "\033[>Pp;Pv;Pc" (VT220+)

    /// 查询次生设备属性
    /// @return 请求序列（对应 Response.parseSecondaryDA）
    public static func secondaryDeviceAttributes(): String { DA([">0"]) }

    //=== DEC Private Mode 查询 ==============================
    // 请求: DECRQM → "\033[?Ps;...$p"  回复: "\033[?Ps;...$y"

    /// 查询一个或多个 DEC 私用模式
    /// @param modes 模式号列表（如 ["1", "3"]，无需带 "?" 前缀）
    /// @return 请求序列（对应 Response.parseDECMode）
    public static func decMode(modes: Array<String>): String {
        let params = ArrayList<String>() //cjlint-ignore !G.VAR.02 description
        for (m in modes) {
            params.add("?" + m)
        }
        DECRQM(params.toArray())
    }

    //=== DECRQSS: Request Selection or Setting ==============
    // 请求: DECRQSS(command) → "\033P$q<command>\033\"   回复: DCS 1 $ r 设置值 ST

    /// 查询终端当前设置（DECRQSS）
    /// @param command 要查询的控制功能字符串（如 "r" 查询滚动区域）
    /// @return 请求序列（对应 Response.parseDECRQSS）
    public static func decRqss(command: String): String { DECRQSS(command) }

    //=== OSC 颜色查询 ======================================
    // 请求: OSC 4 ; idx ; ? ST      回复: OSC 4 ; idx ; rgb:rrrr/gggg/bbbb ST
    // 请求: OSC 10 ; ? ST          回复: OSC 10 ; rgb:rrrr/gggg/bbbb ST
    // 请求: OSC 11 ; ? ST          回复: OSC 11 ; rgb:rrrr/gggg/bbbb ST
    // 请求: OSC 12 ; ? ST          回复: OSC 12 ; rgb:rrrr/gggg/bbbb ST

    /// 查询调色板指定索引的颜色
    /// @param idx 调色板索引（0-255）
    /// @return 请求序列（对应 Response.parsePaletteColor）
    public static func paletteColor(idx: UInt16): String {
        SPALETTE([idx.toString(), "?"])
    }

    /// 查询默认前景色
    /// @return 请求序列（对应 Response.parseOscColor）
    public static func foregroundColor(): String { SFGCOLOR(["?"]) }

    /// 查询默认背景色
    /// @return 请求序列（对应 Response.parseOscColor）
    public static func backgroundColor(): String { SBGCOLOR(["?"]) }

    /// 查询光标颜色
    /// @return 请求序列（对应 Response.parseOscColor）
    public static func cursorColor(): String { SCURCOL(["?"]) }
}
