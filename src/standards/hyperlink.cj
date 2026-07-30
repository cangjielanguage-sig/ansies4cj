/* 
Copyright (c) 2024 vchuoshen6. Licensed under Mulan PSL v2.
*/

/**@file hyperlink.cj
 * @brief 终端超链接 (OSC 8) 封装
 * @package ansies.standards
 * @details OSC 8 超链接，被 kitty/iTerm2/WezTerm/Windows Terminal/foot 等支持。
 *          xterm 和旧版 GNOME Terminal 不支持。
 *          参考：https://gist.github.com/egmontkob/eb114294efbcd5adb1944c9f3cb5feda
 */
package ansies.standards

import ansies.core.SHYPER

/// 生成终端超链接序列 (OSC 8)
/// @param addr     目标 URL
/// @param dispText 显示文本，默认为 addr 本身
public func decorateHttpAddress(addr: String, dispText!: String = ""): String {
    let text = if (dispText == "") { addr } else { dispText }
    SHYPER(["", addr]) + text + SHYPER(["", ""])
}
