/* 
Copyright (c) 2024 vchuoshen6
ansies4cj is licensed under Mulan PSL v2.
You can use this software according to the terms and conditions of the Mulan PSL v2.
THIS SOFTWARE IS PROVIDED ON AN "AS IS" BASIS, WITHOUT WARRANTIES OF ANY KIND, EITHER EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO NON-INFRINGEMENT, MERCHANTABILITY OR FIT FOR A PARTICULAR PURPOSE.
See the Mulan PSL v2 for more details.
*/

//cjlint-ignore -start !G.OTH.03 description
/**@file foot.cj
 * @brief foot 终端 (Wayland) 扩展控制序列封装
 * @package ansies.extensions
 * @details 封装 foot 终端 (Wayland) 特有的控制序列。
 *          foot 整体遵循 ECMA-48 + DEC + xterm 标准，
 *          此文件仅包含 foot 特有的扩展。
 *          参考：https://codeberg.org/dnkl/foot/src/branch/master/doc/foot-ctlseqs.7.scd
 * @author vchuoshen6
 * @version 0.1.0
 * @date 2024.11.24
 * @copyright Copyright (C) 2024 by vchuoshen6.
 * @since 0.55.3
 */
//cjlint-ignore -end description

package ansies.extensions

import ansies.core.{OSC, ST, CSI}

/**@class Foot
 * @brief foot 终端 (Wayland) 扩展控制序列
 */
public class Foot {
    //=== 光标推入/弹出 ===//

    ///< 将当前光标位置推入堆栈 (CSI 22 t)
    ///< 返回原光标位置后，可做任意操作，再用 popCursor 恢复
    public static func pushCursor(): String { "${CSI}22t" }
    ///< 从堆栈弹出光标位置 (CSI 23 t)
    public static func popCursor(): String { "${CSI}23t" }

    //=== 工作目录 (OSC 7) ===//

    ///< 设置工作目录 (OSC 7 ; scheme : path)
    ///< @param url 文件 URL，格式: file://hostname/path
    public static func setWorkingDir(url: String): String {
        "${OSC}7;${url}${ST}"
    }

    ///< 设置工作目录 (OSC 7 ; file:// + 路径)
    ///< @param path 绝对路径，如 /home/user/project
    public static func setWorkingDirPath(path: String): String {
        "${OSC}7;file://${path}${ST}"
    }

    //=== 通知 (OSC 777) ===//

    ///< 发送通知 (OSC 777 ; notify ; title ; body)
    ///< @param title 通知标题
    ///< @param body  通知正文
    public static func notify(title: String, body: String): String {
        "${OSC}777;notify;${title};${body}${ST}"
    }
}
