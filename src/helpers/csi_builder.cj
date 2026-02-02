/* 
Copyright (c) 2024 vchuoshen6
ansies4cj is licensed under Mulan PSL v2.
You can use this software according to the terms and conditions of the Mulan PSL v2.
THIS SOFTWARE IS PROVIDED ON AN "AS IS" BASIS, WITHOUT WARRANTIES OF ANY KIND, EITHER EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO NON-INFRINGEMENT, MERCHANTABILITY OR FIT FOR A PARTICULAR PURPOSE.
See the Mulan PSL v2 for more details.
*/
/**@file csi_bulider
 * @brief 构造CSI控制序列的函数
 * @details 
 * @author vchuoshen6
 * @version 0.1.0
 * @date 2024.11.24
 * @copyright Copyright (C) 2024 by vchuoshen6.
 * @since 0.55.3
 */

package ansies.helpers

import ansies.core.CSI

/**
 * @fn builder
 * @brief CSI控制序列构造器
 *
 * @details 遵循ECMA-48/ISO 6429，以给定的功能名称和参数构造CSI控制序列
 *
 * @param fname 控制功能名称
 * @param args 与控制功能相对应的参数数组/序列，标准有定义时，应按标准规定给定参数序列
 *
 * @return 转义序列字符串
 *
 */
public func csiBuilder(funcName: String, args: Array<String>): String {
    return CSI + String.join(args, delimiter: ";") + funcName
}
