package ansies.core

/**@file ansi_clean_mode.cj
 * @brief 擦除模式枚举 — 定义屏幕/行擦除的方向与范围
 * @package ansies.core
 */
import std.unicode.UnicodeStringExtension

import std.convert.Parsable

/**@enum CleanModel
 * @brief 清除模式
 * @details 定义文本屏幕的清除模式
 * - TOEND: 向后/右擦除
 * - TOBEGIN：向前/左擦除
 * - ENTIRE：全部擦除
 * - ALL：全部擦除并删除先前保存的信息
 * 
 * 实现接口：ToString、Parsable、Equatable
 */
public enum AnsiCleanModel <: ToString & Parsable<AnsiCleanModel> & Equatable<AnsiCleanModel> {
    | TOEND     ///< 到尾部
    | TOBEGIN   ///< 到头部
    | ENTIRE    ///< 完整
    | ALL       ///< 所有

    public func toString(): String {
        match(this) {
            case TOEND      => "ToEnd"
            case TOBEGIN    => "ToBegin"
            case ENTIRE     => "Entire"
            case ALL        => "All"
        }
    }

    public operator func == (other: AnsiCleanModel): Bool { //cjlint-ignore !G.OPR.01 description
        match((this, other)) {
            case (TOEND  , TOEND  ) => true
            case (TOBEGIN, TOBEGIN) => true
            case (ENTIRE , ENTIRE ) => true
            case (ALL    , ALL    ) => true
            case _ => false
        }
    }

    // in class IllegalArgumentException
    public static func parse(v: String): AnsiCleanModel {
        return match(v.trim().toAsciiUpper()) {
            case "TOEND" => TOEND
            case "TOBEGIN" => TOBEGIN
            case "ENTIRE" => ENTIRE
            case "ALL" => ALL
            case _   => throw IllegalArgumentException("名称不支持！")
        }
    }

    public static func tryParse(v: String): Option<AnsiCleanModel> {
        try {
            return parse(v)
        } catch(_) {
            return None
        }
    }
}
