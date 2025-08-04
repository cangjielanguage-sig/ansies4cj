package ansies.core

public func CBT  (args: Array<String>): String { "${CSI}${String.join(args, delimiter: ";")}\u{5A}" }             ///<Z: Cursor Backward Tabulation 
public func CHA  (args: Array<String>): String { "${CSI}${String.join(args, delimiter: ";")}\u{47}" }             ///<G: Cursor Character Absolute 
public func CHT  (args: Array<String>): String { "${CSI}${String.join(args, delimiter: ";")}\u{49}" }             ///<I: Cursor Forward Tabulation
public func CNL  (args: Array<String>): String { "${CSI}${String.join(args, delimiter: ";")}\u{45}" }             ///<E: Cursor Next Line
public func CPL  (args: Array<String>): String { "${CSI}${String.join(args, delimiter: ";")}\u{46}" }             ///<F: Cursor Preceding Line 
public func CPR  (args: Array<String>): String { "${CSI}${String.join(args, delimiter: ";")}\u{52}" }             ///<R: Active Position Report 
public func CTC  (args: Array<String>): String { "${CSI}${String.join(args, delimiter: ";")}\u{57}" }             ///<W: Cursor Tabulation Control
public func CUB  (args: Array<String>): String { "${CSI}${String.join(args, delimiter: ";")}\u{44}" }             ///<D: Cursor Left
public func CUD  (args: Array<String>): String { "${CSI}${String.join(args, delimiter: ";")}\u{42}" }             ///<B: Cursor Down 
public func CUF  (args: Array<String>): String { "${CSI}${String.join(args, delimiter: ";")}\u{43}" }             ///<C: Cursor Right
public func CUP  (args: Array<String>): String { "${CSI}${String.join(args, delimiter: ";")}\u{48}" }             ///<H: Cursor Position
public func CUU  (args: Array<String>): String { "${CSI}${String.join(args, delimiter: ";")}\u{41}" }             ///<A: Cursor Up 
public func CVT  (args: Array<String>): String { "${CSI}${String.join(args, delimiter: ";")}\u{59}" }             ///<Y: Cursor Line Tabulation 
public func DA   (args: Array<String>): String { "${CSI}${String.join(args, delimiter: ";")}\u{63}" }             ///<c: Device Attributes 
public func DAQ  (args: Array<String>): String { "${CSI}${String.join(args, delimiter: ";")}\u{6F}" }             ///<o: Define Area Qualification 
public func DCH  (args: Array<String>): String { "${CSI}${String.join(args, delimiter: ";")}\u{50}" }             ///<P: Delete Character
public func DL   (args: Array<String>): String { "${CSI}${String.join(args, delimiter: ";")}\u{4D}" }             ///<M: Delete Line 
public func DSR  (args: Array<String>): String { "${CSI}${String.join(args, delimiter: ";")}\u{6E}" }             ///<n: Device Status Report
public func DTA  (args: Array<String>): String { "${CSI}${String.join(args, delimiter: ";")}\u{20}\u{54}" }       ///< T: Dimension Text Area 
public func EA   (args: Array<String>): String { "${CSI}${String.join(args, delimiter: ";")}\u{4F}" }             ///<O: Erase In Area 
public func ECH  (args: Array<String>): String { "${CSI}${String.join(args, delimiter: ";")}\u{58}" }             ///<X: Erase Character 
public func ED   (args: Array<String>): String { "${CSI}${String.join(args, delimiter: ";")}\u{4A}" }             ///<J: Erase In Page
public func EF   (args: Array<String>): String { "${CSI}${String.join(args, delimiter: ";")}\u{4E}" }             ///<N: Erase In Field 
public func EL   (args: Array<String>): String { "${CSI}${String.join(args, delimiter: ";")}\u{4B}" }             ///<K: Erase In Line 
public func FNK  (args: Array<String>): String { "${CSI}${String.join(args, delimiter: ";")}\u{57}" }             ///<W: Function Key 
public func FNT  (args: Array<String>): String { "${CSI}${String.join(args, delimiter: ";")}\u{20}\u{44}" }       ///< D: Font Selection
public func GCC  (args: Array<String>): String { "${CSI}${String.join(args, delimiter: ";")}\u{5F}" }             ///<_: Graphic Character Combination 
public func GSM  (args: Array<String>): String { "${CSI}${String.join(args, delimiter: ";")}\u{20}\u{42}" }       ///< B: Graphic Size Modification
public func GSS  (args: Array<String>): String { "${CSI}${String.join(args, delimiter: ";")}\u{20}\u{43}" }       ///< C: Graphic Size Selection 
public func HPA  (args: Array<String>): String { "${CSI}${String.join(args, delimiter: ";")}\u{60}" }             ///<`: Character Position Absolute 
public func HPB  (args: Array<String>): String { "${CSI}${String.join(args, delimiter: ";")}\u{6A}" }             ///<j: Character Position Backward 
public func HPR  (args: Array<String>): String { "${CSI}${String.join(args, delimiter: ";")}\u{61}" }             ///<a: Character Position Forward
public func HVP  (args: Array<String>): String { "${CSI}${String.join(args, delimiter: ";")}\u{66}" }             ///<f: Character And Line Position 
public func ICH  (args: Array<String>): String { "${CSI}${String.join(args, delimiter: ";")}\u{40}" }             ///<@: Insert Character
public func IDCS (args: Array<String>): String { "${CSI}${String.join(args, delimiter: ";")}\u{20}\u{4F}" }       ///< O: Identify Device Control String 
public func IGS  (args: Array<String>): String { "${CSI}${String.join(args, delimiter: ";")}\u{20}\u{4D}" }       ///< M: Identify Graphic Subrepertoire
public func IL   (args: Array<String>): String { "${CSI}${String.join(args, delimiter: ";")}\u{4C}" }             ///<L: Insert Line 
public func JFY  (args: Array<String>): String { "${CSI}${String.join(args, delimiter: ";")}\u{20}\u{46}" }       ///< F: Justify 
public func MC   (args: Array<String>): String { "${CSI}${String.join(args, delimiter: ";")}\u{69}" }             ///<i: Media Copy 
public func MW   (args: Array<String>): String { "${CSI}${String.join(args, delimiter: ";")}\u{55}" }             ///<U: Message Waiting 
public func NP   (args: Array<String>): String { "${CSI}${String.join(args, delimiter: ";")}\u{55}" }             ///<U: Next Page 
public func PEC  (args: Array<String>): String { "${CSI}${String.join(args, delimiter: ";")}\u{20}\u{5A}" }       ///< Z: Presentation Expand Or Contract
public func PFS  (args: Array<String>): String { "${CSI}${String.join(args, delimiter: ";")}\u{20}\u{4A}" }       ///< J: Page Format Selection
public func PP   (args: Array<String>): String { "${CSI}${String.join(args, delimiter: ";")}\u{56}" }             ///<V: Preceding Page
public func PPA  (args: Array<String>): String { "${CSI}${String.join(args, delimiter: ";")}\u{20}\u{50}" }       ///< P: Page Position Absolute 
public func PPB  (args: Array<String>): String { "${CSI}${String.join(args, delimiter: ";")}\u{20}\u{52}" }       ///< R: Page Position Backward
public func PPR  (args: Array<String>): String { "${CSI}${String.join(args, delimiter: ";")}\u{20}\u{51}" }       ///< Q: Page Position Forward
public func PTX  (args: Array<String>): String { "${CSI}${String.join(args, delimiter: ";")}\u{5C}" }             ///<\: Parallel Texts 
public func QUAD (args: Array<String>): String { "${CSI}${String.join(args, delimiter: ";")}\u{20}\u{48}" }       ///< H: Quad
public func REP  (args: Array<String>): String { "${CSI}${String.join(args, delimiter: ";")}\u{62}" }             ///<b: Repeat
public func RM   (args: Array<String>): String { "${CSI}${String.join(args, delimiter: ";")}\u{6C}" }             ///<l: Reset Mode 
public func SACS (args: Array<String>): String { "${CSI}${String.join(args, delimiter: ";")}\u{20}\u{5C}" }       ///< \: Set Additional Character Separation
public func SAPV (args: Array<String>): String { "${CSI}${String.join(args, delimiter: ";")}\u{20}\u{5D}" }       ///< ]: Select Alternative Presentation Variants
public func SCO  (args: Array<String>): String { "${CSI}${String.join(args, delimiter: ";")}\u{20}\u{65}" }       ///< e: Select Character Orientation 
public func SCP  (args: Array<String>): String { "${CSI}${String.join(args, delimiter: ";")}\u{20}\u{6B}" }       ///< k: Select Character Path 
public func SCS  (args: Array<String>): String { "${CSI}${String.join(args, delimiter: ";")}\u{20}\u{67}" }       ///< g: Set Character Spacing 
public func SD   (args: Array<String>): String { "${CSI}${String.join(args, delimiter: ";")}\u{54}" }             ///<T: Scroll Down 
public func SDS  (args: Array<String>): String { "${CSI}${String.join(args, delimiter: ";")}\u{5D}" }             ///<]: Start Directed String 
public func SEE  (args: Array<String>): String { "${CSI}${String.join(args, delimiter: ";")}\u{51}" }             ///<Q: Select Editing Extent
public func SEF  (args: Array<String>): String { "${CSI}${String.join(args, delimiter: ";")}\u{20}\u{59}" }       ///< Y: Sheet Eject And Feed
public func SGR  (args: Array<String>): String { "${CSI}${String.join(args, delimiter: ";")}\u{6D}" }             ///<m: Select Graphic Rendition 
public func SHS  (args: Array<String>): String { "${CSI}${String.join(args, delimiter: ";")}\u{20}\u{4B}" }       ///< K: Select Character Spacing 
public func SIMD (args: Array<String>): String { "${CSI}${String.join(args, delimiter: ";")}\u{5E}" }             ///<^: Select Implicit Movement Direction
public func SL   (args: Array<String>): String { "${CSI}${String.join(args, delimiter: ";")}\u{20}\u{40}" }       ///< @: Scroll Left 
public func SLH  (args: Array<String>): String { "${CSI}${String.join(args, delimiter: ";")}\u{20}\u{55}" }       ///< U: Set Line Home 
public func SLL  (args: Array<String>): String { "${CSI}${String.join(args, delimiter: ";")}\u{20}\u{56}" }       ///< V: Set Line Limit 
public func SLS  (args: Array<String>): String { "${CSI}${String.join(args, delimiter: ";")}\u{20}\u{68}" }       ///< h: Set Line Spacing 
public func SM   (args: Array<String>): String { "${CSI}${String.join(args, delimiter: ";")}\u{68}" }             ///<h: Set Mode
public func SPD  (args: Array<String>): String { "${CSI}${String.join(args, delimiter: ";")}\u{20}\u{53}" }       ///< S: Select Presentation Directions
public func SPH  (args: Array<String>): String { "${CSI}${String.join(args, delimiter: ";")}\u{20}\u{69}" }       ///< i: Set Page Home 
public func SPI  (args: Array<String>): String { "${CSI}${String.join(args, delimiter: ";")}\u{20}\u{47}" }       ///< G: Spacing Increment
public func SPL  (args: Array<String>): String { "${CSI}${String.join(args, delimiter: ";")}\u{20}\u{6A}" }       ///< j: Set Page Limit
public func SPQR (args: Array<String>): String { "${CSI}${String.join(args, delimiter: ";")}\u{20}\u{58}" }       ///< X: Select Print Quality And Rapidity 
public func SR   (args: Array<String>): String { "${CSI}${String.join(args, delimiter: ";")}\u{20}\u{41}" }       ///< A: Scroll Right
public func SRCS (args: Array<String>): String { "${CSI}${String.join(args, delimiter: ";")}\u{20}\u{66}" }       ///< f: Set Reduced Character Separation
public func SRS  (args: Array<String>): String { "${CSI}${String.join(args, delimiter: ";")}\u{5B}" }             ///<[: Start Reversed String 
public func SSU  (args: Array<String>): String { "${CSI}${String.join(args, delimiter: ";")}\u{20}\u{49}" }       ///< I: Select Size Unit 
public func SSW  (args: Array<String>): String { "${CSI}${String.join(args, delimiter: ";")}\u{20}\u{5B}" }       ///< [: Set Space Width 
public func STAB (args: Array<String>): String { "${CSI}${String.join(args, delimiter: ";")}\u{20}\u{5E}" }       ///< ^: Selective Tabulation 
public func SU   (args: Array<String>): String { "${CSI}${String.join(args, delimiter: ";")}\u{53}" }             ///<S: Scroll Up 
public func SVS  (args: Array<String>): String { "${CSI}${String.join(args, delimiter: ";")}\u{20}\u{4C}" }       ///< L: Select Line Spacing 
public func TAC  (args: Array<String>): String { "${CSI}${String.join(args, delimiter: ";")}\u{20}\u{62}" }       ///< b: Tabulation Aligned Centred 
public func TALE (args: Array<String>): String { "${CSI}${String.join(args, delimiter: ";")}\u{20}\u{61}" }       ///< a: Tabulation Aligned Leading Edge 
public func TATE (args: Array<String>): String { "${CSI}${String.join(args, delimiter: ";")}\u{20}\u{60}" }       ///< `: Tabulation Aligned Trailing Edge 
public func TBC  (args: Array<String>): String { "${CSI}${String.join(args, delimiter: ";")}\u{67}" }             ///<g: Tabulation Clear
public func TCC  (args: Array<String>): String { "${CSI}${String.join(args, delimiter: ";")}\u{20}\u{63}" }       ///< c: Tabulation Centred On Character
public func TSR  (args: Array<String>): String { "${CSI}${String.join(args, delimiter: ";")}\u{20}\u{64}" }       ///< d: Tabulation Stop Remove 
public func TSS  (args: Array<String>): String { "${CSI}${String.join(args, delimiter: ";")}\u{20}\u{65}" }       ///< e: Thin Space Specification
public func VPA  (args: Array<String>): String { "${CSI}${String.join(args, delimiter: ";")}\u{64}" }             ///<d: Line Position Absolute
public func VPB  (args: Array<String>): String { "${CSI}${String.join(args, delimiter: ";")}\u{6B}" }             ///<k: Line Position Backward
public func VPR  (args: Array<String>): String { "${CSI}${String.join(args, delimiter: ";")}\u{65}" }             ///<e: Line Position Forward
public func VTS  (args: Array<String>): String { "${CSI}${String.join(args, delimiter: ";")}\u{4A}" }             ///<J: Line Tabulation Set