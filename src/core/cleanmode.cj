package ansies.core

import std.convert.Parsable

/**@enum ClenaModel
 * @brief 清除模式
 * @details 定义文本屏幕的清除模式
 * - TOEND: 向后/右擦除
 * - TOBEGIN：向前/左擦除
 * - ENTIRE：全部擦除
 * - ALL：全部擦除并删除先前保存的信息
 * 
 * 实现接口：ToString、Parsable、Equatable
 */
public enum CleanModel <: ToString & Parsable<CleanModel> & Equatable<CleanModel> {
    TOEND   |   ///< 到尾部
    TOBEGIN |   ///< 到头部
    ENTIRE  |   ///< 完整
    ALL         ///< 所有

    public func toString(): String {
        return match(this) {
            case TOEND      => "0"
            case TOBEGIN    => "1"
            case ENTIRE     => "2"
            case ALL        => "3"
        }
    }

    public operator func == (other: CleanModel): Bool {
        return this.toString() == other.toString()
    }

    public static func parse(v: String): CleanModel {
        return match(v) {
            case "0" => TOEND
            case "1" => TOBEGIN
            case "2" => ENTIRE
            case "3" => ALL
            case _   => throw IllegalArgumentException("名称不支持！")
        }
    }

    public static func tryParse(v: String): Option<CleanModel> {
        try {
            return parse(v)
        } catch(_) {
            return None
        }
    }
}
