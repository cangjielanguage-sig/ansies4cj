package ansies.core

/**@file dcs.cj
 * @brief DCS 控制函数 — 通用设备控制字符串序列生成
 * @package ansies.core
 * @details DCS 结构：ESC P 前缀参数 载荷数据 ST
 *          前缀部分（参数 + 中间/最终字节）区分协议用途，
 *          终端特有的 DCS 协议应定义在 standards/ 对应终端文件中。
 */

///< DCS 通用构建器：ESC P + 前缀 + 载荷 + ST
///< @param prefix  协议前缀（含参数区与最终字节，如 "=1s"）
///< @param payload 载荷数据
public let DCS_SEQ: (prefix: String, payload: String)-> String = { p, d => "${DCS}${p}${d}${ST}" }

///< DCS 载荷为空时的便捷版本：ESC P + 前缀 + ST
public let DCS_PREFIX: (prefix: String)-> String = { p => "${DCS}${p}${ST}" }

///< DECRQSS: 请求终端当前设置（DCS $ q ... ST）
///< @param command 要查询的控制功能字符串（如 "r" 查询滚动区域）
public let DECRQSS: (command: String)-> String = { c => "${DCS}\$q${c}${ST}" }
