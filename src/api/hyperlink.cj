/* 
Copyright (c) 2024 vchuoshen6. Licensed under Mulan PSL v2.
*/

//cjlint-ignore -start !G.OTH.03 !G.OTH.02 description
/**@file hyperlink.cj
 * @brief 终端超链接 (OSC 8) 文本装饰
 * @package ansies.api
 * @details OSC 8 超链接为跨终端标准协议（kitty/iTerm2/WezTerm/Windows Terminal/foot 等支持，
 *          xterm 默认不支持需编译选项）。对显示文本进行超链接装饰，非单一终端特有，
 *          故归 api 标准族语义层。
 *          参考：https://gist.github.com/egmontkob/eb114294efbcd5adb1944c9f3cb5feda
 */
//cjlint-ignore -end description

package ansies.api

import ansies.core.SHYPER

/**@class Hyperlink
 * @brief 终端超链接文本装饰（OSC 8）
 * @details 纯函数静态方法，仅生成转义序列字符串，不写入 stdout。
 *          将显示文本装饰为可点击超链接。
 */
public class Hyperlink {
    /// 生成终端超链接序列 (OSC 8)，装饰显示文本
    /// @param addr     目标 URL
    /// @param dispText 显示文本，默认为 addr 本身
    public static func decorate(addr: String, dispText!: String = ""): String {
        let text = if (dispText == "") { addr } else { dispText }
        SHYPER(["", addr]) + text + SHYPER(["", ""])
    }
}