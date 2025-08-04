package ansies.csi

import ansies.core.*

public func decorateHttpAddress(addr: String, dispText!: String = ""): String {
    return "${ESC}]8;;" + addr + "{$BEL}" + if(dispText == ""){addr}else{dispText} + "${ESC}]8;;${BEL}"
}