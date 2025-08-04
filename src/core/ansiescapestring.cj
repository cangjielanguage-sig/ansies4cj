package ansies.core

import std.env
import std.io.OutputStream

public class AnsiEscapeString {
    public static let Executor: OutputStream = env.getStdOut()

    public var _estring: String = ""

    public init(es: String) {
        _estring = es
    }

    public func apply(): Unit {
        Executor.write(_estring.toArray())
    }
}