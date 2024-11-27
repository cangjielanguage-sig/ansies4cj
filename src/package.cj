package ansies

/**
 * ANSI转义序列（ECMA-48/ISO 6429）
 *
 * The phrase "ANSI escape sequences" is often used synonymously with "ANSI control sequences." 
 * Technically, control sequences are a subset of escape sequences. For clarity, here are the definitions from the ECMA-48 standard:
 * _Control character_: A control function the coded representation of which consists of a single bit combination
 * _Control function_: An element of a character set that effects the recording, processing, transmission, or interpretation of data, and that has a coded representation consisting of one or more bit combinations
 * _Control sequence_: A string of bit combinations starting with the control function CONTROL SEQUENCE INTRODUCER (CSI), and used for the coded representation of control functions with or without parameters
 * _Escape sequence_: A string of bit combinations that is used for control purposes in code extension procedures. The first of these bit combinations represents the control function ESCAPE
 * _Private use_: The means of representing a non-standardized control function or mode in a manner compatible with this Standard
 */
