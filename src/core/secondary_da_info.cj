package ansies.core

/**@file secondary_da_info.cj
 * @brief Secondary DA（次生设备属性）响应结果类型
 * @package ansies.core
 */

/// Secondary DA (次生设备属性) 解析结果
/// 对应协议格式：CSI > Pp ; Pv ; Pc c（DEC/VT 标准，VT100 系终端通用）
public class SecondaryDAInfo {
    public var termType: UInt16  ///< 终端类型 (1=VT220, 2=VT240, …)
    public var version: UInt16   ///< 固件版本
    public var options: UInt16   ///< 选件数量

    public init(termType: UInt16, version: UInt16, options: UInt16) {
        this.termType = termType
        this.version = version
        this.options = options
    }
}
