/* 
Copyright (c) 2024 vchuoshen6
ansies4cj is licensed under Mulan PSL v2.
You can use this software according to the terms and conditions of the Mulan PSL v2.
THIS SOFTWARE IS PROVIDED ON AN "AS IS" BASIS, WITHOUT WARRANTIES OF ANY KIND, EITHER EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO NON-INFRINGEMENT, MERCHANTABILITY OR FIT FOR A PARTICULAR PURPOSE.
See the Mulan PSL v2 for more details.
*/

//cjlint-ignore -start !G.OTH.03 description
/**@file winterm.cj
 * @brief Windows Terminal / ConEmu 扩展控制序列封装
 * @package ansies.extensions
 * @details 封装 Windows Terminal (ConPTY) 和 ConEmu 扩展的控制序列，
 *          如任务栏进度指示器、通知等。
 *          参考：https://learn.microsoft.com/en-us/windows/terminal/tutorials/progress-bar-sequences
 * @author vchuoshen6
 * @version 0.1.0
 * @date 2024.11.24
 * @copyright Copyright (C) 2024 by vchuoshen6.
 * @since 0.55.3
 */
//cjlint-ignore -end description

package ansies.extensions

import ansies.core.{OSC, ST, SM, RM}

/**@class WinTerm
 * @brief Windows Terminal / ConEmu 扩展控制序列
 */
public class WinTerm {
    //=== 任务栏进度条 (Taskbar Progress — OSC 9 ; 4) ===//

    ///< 设置任务栏进度 (OSC 9 ; 4 ; type ; progress)
    ///< @param state   进度状态: Hide=0, Default=1, Error=2, Warning=3, Paused=4
    ///< @param percent 进度百分比 (0-100)，仅 state=1 时有效
    public static func setProgress(state: ProgressState, percent: UInt8): String {
        "${OSC}9;4;${state.toEscapedCode().toString()};${percent.toString()}${ST}"
    }

    ///< 隐藏任务栏进度 (OSC 9 ; 4 ; 0)
    public static func hideProgress(): String { "${OSC}9;4;0;0${ST}" }
    ///< 设置为不确定进度（循环动画）
    public static func indeterminateProgress(): String { "${OSC}9;4;1;0${ST}" }
    ///< 设置为错误进度
    public static func errorProgress(): String { "${OSC}9;4;2;0${ST}" }
    ///< 设置为警告进度
    public static func warningProgress(): String { "${OSC}9;4;3;0${ST}" }
    ///< 设置为暂停进度
    public static func pausedProgress(): String { "${OSC}9;4;4;0${ST}" }

    //=== 通知 (Toast Notification — OSC 9 ; 9) ===//

    ///< 发送系统通知 (OSC 9 ; 9 ; message)
    public static func notify(message: String): String {
        "${OSC}9;9;${message}${ST}"
    }

    //=== 工作目录 (OSC 9 ; 10) ===//

    ///< 设置工作目录提示 (OSC 9 ; 10 ; path)
    ///< 该功能更通用的版本为 OSC 7，此处仅为 Windows 终端兼容
    public static func setCurrentDir(path: String): String {
        "${OSC}9;10;${path}${ST}"
    }

    //=== Win32 输入模式 (Win32 Input Mode — CSI ? 9001 h/l) ===//

    ///< 启用 Win32 输入模式 (ConPTY 扩展，提供增强的鼠标/输入事件)
    public static func enableWin32Input(): String { SM(["?9001"]) }
    ///< 禁用 Win32 输入模式
    public static func disableWin32Input(): String { RM(["?9001"]) }
}

/**@enum ProgressState
 * @brief 任务栏进度状态枚举
 */
public enum ProgressState <: ToString {
    | Hide         ///< 0: 隐藏进度条
    | Default      ///< 1: 默认进度
    | Error        ///< 2: 错误（红色）
    | Warning      ///< 3: 警告（黄色）
    | Paused       ///< 4: 暂停（黄色/动画）

    public func toEscapedCode(): UInt8 {
        match(this) {
            case Hide    => 0
            case Default => 1
            case Error   => 2
            case Warning => 3
            case Paused  => 4
        }
    }

    public func toString(): String {
        match(this) {
            case Hide    => "Hide"
            case Default => "Default"
            case Error   => "Error"
            case Warning => "Warning"
            case Paused  => "Paused"
        }
    }
}
