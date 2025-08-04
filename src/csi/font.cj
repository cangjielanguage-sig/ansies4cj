package ansies.csi

import ansies.core.ESC
import ansies.core.CSI
import ansies.core.SGR
import ansies.core.FNT
import ansies.core.GSM
import ansies.core.CharsetCode

public class Font {
    public static let resize = GSM
    public static let selectFont = FNT
    ///< 字符集选择
    public static func selectCharset(code: CharsetCode): String { "${ESC}(${code}" }
    public static func default(): String { "${CSI}1:2\u{6D}" }
    //10：Primary(default) font 11~20: Alternative Font
    public static func setAlternateFont(v: Byte): String { if (v >= 10 && v <=20) { SGR(v.toString()) } else { "" } }
}