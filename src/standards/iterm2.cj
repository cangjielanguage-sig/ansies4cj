/* 
Copyright (c) 2024 vchuoshen6
ansies4cj is licensed under Mulan PSL v2.
You can use this software according to the terms and conditions of the Mulan PSL v2.
THIS SOFTWARE IS PROVIDED ON AN "AS IS" BASIS, WITHOUT WARRANTIES OF ANY KIND, EITHER EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO NON-INFRINGEMENT, MERCHANTABILITY OR FIT FOR A PARTICULAR PURPOSE.
See the Mulan PSL v2 for more details.
*/

/**@file iterm2.cj
 * @brief iTerm2 扩展控制序列封装
 * @package ansies.standards
 * @details 封装 iTerm2 扩展的控制序列，主要是 OSC 1337 和 OSC 133 系列。
 *          参考：https://iterm2.com/documentation-escape-codes.html
 * @author vchuoshen6
 * @version 0.1.0
 * @date 2024.11.24
 * @copyright Copyright (C) 2024 by vchuoshen6.
 * @since 0.55.3
 */

package ansies.standards

import ansies.core.{OSC, ST, CSI}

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
