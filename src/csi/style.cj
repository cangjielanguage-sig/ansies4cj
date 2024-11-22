package ansies.csi
let FUNCTIONNAME: String = "m"
public class Style {
    public static func styles(ss: Array<TStyle>): String {
        builder(FUNCTIONNAME, Array<String>(ss.size, {i => ss[i].toSetCode()}))
    }

    public static func unstyles(ss: Array<TStyle>): String {
        builder(FUNCTIONNAME, Array<String>(ss.size, {i => ss[i].toUnsetCode()}))
    }
}