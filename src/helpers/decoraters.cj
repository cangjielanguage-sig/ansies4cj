package ansies.helpers

import ansies.core.{ESC, BEL}

public func decorateHttpAddress(addr: String, dispText!: String = ""): String {
    return "${ESC}]8;;" + addr + "{$BEL}" + if(dispText == ""){addr}else{dispText} + "${ESC}]8;;${BEL}"
}