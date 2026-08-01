package ansies.core

/**@file c1.cj
 * @brief C1 控制字符常量定义（CSI / OSC / DCS / ST 等）
 * @package ansies.core
 */

///< C1控制序列
public let APC: String = "${ESC}_"    // Application Program Command
public let BPH: String = "${ESC}B"    // Break Permitted Here 
public let CCH: String = "${ESC}T"    // Cancel Character
public let CMD: String = "${ESC}d"    // Coding Method Delimiter
public let CSI: String = "${ESC}["    // Control Sequence Introducer
public let DCS: String = "${ESC}P"    // Device Control String
public let DMI: String = "${ESC}`"    // Disable Manual Input 
public let EMI: String = "${ESC}b"    // Enable Manual Input
public let EPA: String = "${ESC}W"    // End of Protected Area
public let ESA: String = "${ESC}G"    // End Of Selected Area 
public let HTJ: String = "${ESC}I"    // End Of Selected Area 
public let HTS: String = "${ESC}H"    // Horizontal Tab Set
public let INT: String = "${ESC}a"    // Interrupt 
public let IND: String = "${ESC}D"    // Index

///< 锁定移位 (Locking Shifts)
public let LS1R: String = "${ESC}~";   // G1 到 GR
public let LS2 : String = "${ESC}n";   // G2 到 GL
public let LS2R: String = "${ESC}}";   // G2 到 GR
public let LS3 : String = "${ESC}o";   // G3 到 GL
public let LS3R: String = "${ESC}|";   // G3 到 GR

public let NBH: String = "${ESC}C"   // No Break Here
public let NEL: String = "${ESC}E"   // Next Line
public let OSC: String = "${ESC}]"   // Operating System Command
public let PLD: String = "${ESC}K"   // Partial Line Forward 
public let PLU: String = "${ESC}L"   // Partial Line Backward 
public let PM : String = "${ESC}^"   // Privacy Message
public let PU1: String = "${ESC}Q"   // Private Use One
public let PU2: String = "${ESC}R"   // Private Use Two 
public let RI : String = "${ESC}M"   // Reverse Index
public let RIS: String = "${ESC}c"   // Reset to Initial State
public let SCI: String = "${ESC}Z"   // Single Character Introducer
public let SOS: String = "${ESC}X"   // Start of String
public let SPA: String = "${ESC}V"   // Start of Protected Area
public let SSA: String = "${ESC}F"   // Start Of Selected Area 

///< 单次移位 (Single Shifts)
public let SS2: String = "${ESC}N"   // Single Shift 2，单次 G2
public let SS3: String = "${ESC}O"   // Single Shift 3，单次 G3

public let ST : String = "${ESC}\\"  // String Terminator
public let STS: String = "${ESC}S"   // Set Transmit State 

///< DEC 私用 ESC 单字符序列
public let DECSC  : String = "${ESC}7"   // Save Cursor（保存光标位置）
public let DECRC  : String = "${ESC}8"   // Restore Cursor（恢复光标位置）
public let DECKPAM: String = "${ESC}="   // Keypad Application Mode（应用键盘模式）
public let DECKPNM: String = "${ESC}>"   // Keypad Numeric Mode（数字键盘模式）
