package ansies.csi

let CSINTRODUCER: String = "\u{1b}[]"
internal func builder(fname: String, args: Array<String>): String {
    var argList: String = ""
    if (args.size > 0) {
        argList = args[0]
        for(idx in 1 .. args.size) {
            argList += ";" + args[idx]
        }
    }
    return CSINTRODUCER + argList + fname
}