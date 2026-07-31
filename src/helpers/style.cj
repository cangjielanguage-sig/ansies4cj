package ansies.helpers

import ansies.core.{SGR, AnsiStyle}

public class Style {
    // 生成样式设置命令
    public static func set(style: AnsiStyle): String {
        SGR(style.toEscapedCode().toString())
    }

    // 生成取消样式设置命令
    public static func reset(style: AnsiStyle): String {
        SGR(style.toEscapedCode(isSet: false).toString())
    }
}