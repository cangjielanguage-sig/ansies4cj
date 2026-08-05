package ansies.core

/**@file dec_rqss_result.cj
 * @brief DECRQSS 响应结果类型
 * @package ansies.core
 */

/// DECRQSS 响应解析结果
/// 对应协议格式：DCS 1 $ r 设置值 ST（有效）/ DCS 0 $ r ST（无效），DEC 标准跨终端通用
public class DECRQSSResult {
    public var valid: Bool     ///< 是否有效（1=有效, 0=无效）
    public var value: String   ///< 查询到的设置值（有效时）

    public init(valid: Bool, value: String) {
        this.valid = valid
        this.value = value
    }
}
