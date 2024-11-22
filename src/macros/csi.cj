macro package ansies.macros

import std.ast.Tokens

public macro cursorShow(input: Tokens): Tokens {
    return quote(
        println()
    )
}