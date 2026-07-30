/* 
Copyright (c) 2024 vchuoshen6. Licensed under Mulan PSL v2.
*/

/**@file codable.cj
 * @brief Codable 接口 — 类型与 UInt64 之间的可编码/解码契约
 * @package ansies.core
 * @details 实现此接口的类型可将其状态编码为 UInt64，以及从 UInt64 解码还原。
 * @author vchuoshen6
 * @version 0.1.0
 * @since 0.55.3
 */

package ansies.core

/// Codable — 可编解码接口
/// @param T 实现类型自身（自引用模式，如 `AnsiStyle <: Codable<AnsiStyle>`）
public interface Codable<T> {
    /// 将实例编码为 UInt64
    func toInteger(): UInt64
    /// 从 UInt64 解码生成实例
    static func fromInteger(v: UInt64): T
}
