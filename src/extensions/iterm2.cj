/* 
Copyright (c) 2024 vchuoshen6. Licensed under Mulan PSL v2.
*/

//cjlint-ignore -start !G.OTH.03 description
/**@file iterm2.cj
 * @brief iTerm2 终端响应解析器 (纯函数，无副作用)
 * @package ansies.extensions
 * @details 解析 iTerm2 OSC 1337 查询回复。
 *          参考：https://iterm2.com/documentation-escape-codes.html
 */
//cjlint-ignore -end description

package ansies.extensions

import std.convert.Parsable
import ansies.core.{OSC, ST, CSI, parseOSCParams}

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
            if (parts.size < 2) { return None }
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

/**@class Iterm2
 * @brief iTerm2 扩展控制序列
 * @note 涉及 Base64 编码的参数由调用方传入已编码字符串，
 *       本库仅负责序列格式生成。
 */
public class Iterm2 {

    //=== Shell Integration (OSC 133) ===//

    ///< 标记提示开始 (OSC 133 ; A)
    public static func markPromptStart(): String { "${OSC}133;A${ST}" }
    ///< 标记提示结束 (OSC 133 ; B)
    public static func markPromptEnd(): String { "${OSC}133;B${ST}" }
    ///< 标记命令输出开始 (OSC 133 ; C)
    public static func markOutputStart(): String { "${OSC}133;C${ST}" }
    ///< 标记命令输出结束 (OSC 133 ; D)
    public static func markOutputEnd(): String { "${OSC}133;D${ST}" }
    ///< 设置高亮标记 (OSC 133 ; F ; id)
    public static func setMark(id: String): String { "${OSC}133;F;${id}${ST}" }

    //=== 内联图片 (Inline Image — OSC 1337) ===//

    ///< 内联显示图片 (OSC 1337 ; File = ...)
    ///< @param b64Data 图片文件的 Base64 编码数据
    ///< @param width   显示宽度 (auto / 100px / 50%)
    ///< @param height  显示高度 (auto / 100px / 50%)
    public static func inlineImage(b64Data: String, width!: String = "auto", height!: String = "auto"): String {
        "${OSC}1337;File=inline=1;width=${width};height=${height}:${b64Data}${ST}"
    }

    //=== 剪切板 (OSC 1337) ===//

    ///< 复制文本到剪贴板 (OSC 1337 ; CopyToClipboard = b64)
    ///< @param b64Text 已编码的 Base64 文本
    public static func copyToClipboard(b64Text: String): String {
        "${OSC}1337;CopyToClipboard=${b64Text}${ST}"
    }

    //=== 标记与徽章 (OSC 1337) ===//

    ///< 在当前行设置跳转标记 (OSC 1337 ; SetMark)
    public static func setJumpMark(): String { "${OSC}1337;SetMark${ST}" }
    ///< 设置徽章文本 (OSC 1337 ; Badge = b64)
    ///< @param b64Text 已编码的 Base64 文本
    public static func setBadge(b64Text: String): String {
        "${OSC}1337;Badge=${b64Text}${ST}"
    }
    ///< 设置未读数 (OSC 1337 ; UnreadCount = n) — 显示在标签页徽章上
    public static func setUnreadCount(count: UInt32): String {
        "${OSC}1337;UnreadCount=${count.toString()}${ST}"
    }

    //=== 工作目录与通知 (OSC 1337) ===//

    ///< 设置工作目录提示 (OSC 1337 ; CurrentDir = path)
    public static func setCurrentDir(path: String): String {
        "${OSC}1337;CurrentDir=${path}${ST}"
    }

    //=== 清除与焦点 (OSC 1337) ===//

    ///< 清除回滚缓冲且不丢失历史 (OSC 1337 ; ClearScrollback)
    public static func clearScrollback(): String { "${OSC}1337;ClearScrollback${ST}" }
    ///< 抢夺键盘焦点 (OSC 1337 ; StealFocus)
    public static func stealFocus(): String { "${OSC}1337;StealFocus${ST}" }

    //=== 颜色 (OSC 1337) ===//

    ///< 报告单元格尺寸 (OSC 1337 ; ReportCellSize)
    public static func reportCellSize(): String { "${OSC}1337;ReportCellSize${ST}" }
    ///< 查询指定索引的调色板颜色 (OSC 1337 ; ReportColor = index)
    ///< @param index 调色板索引 (0-255)
    public static func reportColor(index: UInt16): String {
        "${OSC}1337;ReportColor=${index.toString()}${ST}"
    }

    //=== 用户变量 (OSC 1337) ===//

    ///< 设置用户变量 (OSC 1337 ; SetUserVar = name b64Value)
    ///< @param b64Value 变量值的 Base64 编码
    public static func setUserVar(name: String, b64Value: String): String {
        "${OSC}1337;SetUserVar=${name}=${b64Value}${ST}"
    }
}
