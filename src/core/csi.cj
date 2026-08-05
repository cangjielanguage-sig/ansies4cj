package ansies.core

/**@file csi.cj
 * @brief CSI 控制函数全集 — 94 个符合 ECMA-48 标准的 CSI 序列生成函数
 * @package ansies.core
 */

public let CBT : (args: Array<String>)-> String = { args => "${CSI}${String.join(args, delimiter: ";")}\u{5A}" }             ///<Z: Cursor Backward Tabulation 
public let CHA : (args: Array<String>)-> String = { args => "${CSI}${String.join(args, delimiter: ";")}\u{47}" }             ///<G: Cursor Character Absolute 
public let CHT : (args: Array<String>)-> String = { args => "${CSI}${String.join(args, delimiter: ";")}\u{49}" }             ///<I: Cursor Forward Tabulation
public let CNL : (args: Array<String>)-> String = { args => "${CSI}${String.join(args, delimiter: ";")}\u{45}" }             ///<E: Cursor Next Line
public let CPL : (args: Array<String>)-> String = { args => "${CSI}${String.join(args, delimiter: ";")}\u{46}" }             ///<F: Cursor Preceding Line 
public let CPR : (args: Array<String>)-> String = { args => "${CSI}${String.join(args, delimiter: ";")}\u{52}" }             ///<R: Active Position Report 
public let CTC : (args: Array<String>)-> String = { args => "${CSI}${String.join(args, delimiter: ";")}\u{57}" }             ///<W: Cursor Tabulation Control
public let CUB : (args: Array<String>)-> String = { args => "${CSI}${String.join(args, delimiter: ";")}\u{44}" }             ///<D: Cursor Left
public let CUD : (args: Array<String>)-> String = { args => "${CSI}${String.join(args, delimiter: ";")}\u{42}" }             ///<B: Cursor Down 
public let CUF : (args: Array<String>)-> String = { args => "${CSI}${String.join(args, delimiter: ";")}\u{43}" }             ///<C: Cursor Right
public let CUP : (args: Array<String>)-> String = { args => "${CSI}${String.join(args, delimiter: ";")}\u{48}" }             ///<H: Cursor Position
public let CUU : (args: Array<String>)-> String = { args => "${CSI}${String.join(args, delimiter: ";")}\u{41}" }             ///<A: Cursor Up 
public let CVT : (args: Array<String>)-> String = { args => "${CSI}${String.join(args, delimiter: ";")}\u{59}" }             ///<Y: Cursor Line Tabulation 
public let DA  : (args: Array<String>)-> String = { args => "${CSI}${String.join(args, delimiter: ";")}\u{63}" }             ///<c: Device Attributes 
public let DAQ : (args: Array<String>)-> String = { args => "${CSI}${String.join(args, delimiter: ";")}\u{6F}" }             ///<o: Define Area Qualification 
public let DCH : (args: Array<String>)-> String = { args => "${CSI}${String.join(args, delimiter: ";")}\u{50}" }             ///<P: Delete Character
public let DL  : (args: Array<String>)-> String = { args => "${CSI}${String.join(args, delimiter: ";")}\u{4D}" }             ///<M: Delete Line 
public let DSR : (args: Array<String>)-> String = { args => "${CSI}${String.join(args, delimiter: ";")}\u{6E}" }             ///<n: Device Status Report
public let DTA : (args: Array<String>)-> String = { args => "${CSI}${String.join(args, delimiter: ";")}\u{20}\u{54}" }       ///< T: Dimension Text Area 
public let EA  : (args: Array<String>)-> String = { args => "${CSI}${String.join(args, delimiter: ";")}\u{4F}" }             ///<O: Erase In Area 
public let ECH : (args: Array<String>)-> String = { args => "${CSI}${String.join(args, delimiter: ";")}\u{58}" }             ///<X: Erase Character 
public let ED  : (args: Array<String>)-> String = { args => "${CSI}${String.join(args, delimiter: ";")}\u{4A}" }             ///<J: Erase In Page
public let EF  : (args: Array<String>)-> String = { args => "${CSI}${String.join(args, delimiter: ";")}\u{4E}" }             ///<N: Erase In Field 
public let EL  : (args: Array<String>)-> String = { args => "${CSI}${String.join(args, delimiter: ";")}\u{4B}" }             ///<K: Erase In Line 
public let FNK : (args: Array<String>)-> String = { args => "${CSI}${String.join(args, delimiter: ";")}\u{57}" }             ///<W: Function Key 
public let FNT : (args: Array<String>)-> String = { args => "${CSI}${String.join(args, delimiter: ";")}\u{20}\u{44}" }       ///< D: Font Selection
public let GCC : (args: Array<String>)-> String = { args => "${CSI}${String.join(args, delimiter: ";")}\u{5F}" }             ///<_: Graphic Character Combination 
public let GSM : (args: Array<String>)-> String = { args => "${CSI}${String.join(args, delimiter: ";")}\u{20}\u{42}" }       ///< B: Graphic Size Modification
public let GSS : (args: Array<String>)-> String = { args => "${CSI}${String.join(args, delimiter: ";")}\u{20}\u{43}" }       ///< C: Graphic Size Selection 
public let HPA : (args: Array<String>)-> String = { args => "${CSI}${String.join(args, delimiter: ";")}\u{60}" }             ///<`: Character Position Absolute 
public let HPB : (args: Array<String>)-> String = { args => "${CSI}${String.join(args, delimiter: ";")}\u{6A}" }             ///<j: Character Position Backward 
public let HPR : (args: Array<String>)-> String = { args => "${CSI}${String.join(args, delimiter: ";")}\u{61}" }             ///<a: Character Position Forward
public let HVP : (args: Array<String>)-> String = { args => "${CSI}${String.join(args, delimiter: ";")}\u{66}" }             ///<f: Character And Line Position 
public let ICH : (args: Array<String>)-> String = { args => "${CSI}${String.join(args, delimiter: ";")}\u{40}" }             ///<@: Insert Character
public let IDCS: (args: Array<String>)-> String = { args => "${CSI}${String.join(args, delimiter: ";")}\u{20}\u{4F}" }       ///< O: Identify Device Control String 
public let IGS : (args: Array<String>)-> String = { args => "${CSI}${String.join(args, delimiter: ";")}\u{20}\u{4D}" }       ///< M: Identify Graphic Subrepertoire
public let IL  : (args: Array<String>)-> String = { args => "${CSI}${String.join(args, delimiter: ";")}\u{4C}" }             ///<L: Insert Line 
public let JFY : (args: Array<String>)-> String = { args => "${CSI}${String.join(args, delimiter: ";")}\u{20}\u{46}" }       ///< F: Justify 
public let MC  : (args: Array<String>)-> String = { args => "${CSI}${String.join(args, delimiter: ";")}\u{69}" }             ///<i: Media Copy 
public let MW  : (args: Array<String>)-> String = { args => "${CSI}${String.join(args, delimiter: ";")}\u{55}" }             ///<U: Message Waiting 
public let PEC : (args: Array<String>)-> String = { args => "${CSI}${String.join(args, delimiter: ";")}\u{20}\u{5A}" }       ///< Z: Presentation Expand Or Contract
public let PFS : (args: Array<String>)-> String = { args => "${CSI}${String.join(args, delimiter: ";")}\u{20}\u{4A}" }       ///< J: Page Format Selection
public let PP  : (args: Array<String>)-> String = { args => "${CSI}${String.join(args, delimiter: ";")}\u{56}" }             ///<V: Preceding Page
public let PPA : (args: Array<String>)-> String = { args => "${CSI}${String.join(args, delimiter: ";")}\u{20}\u{50}" }       ///< P: Page Position Absolute 
public let PPB : (args: Array<String>)-> String = { args => "${CSI}${String.join(args, delimiter: ";")}\u{20}\u{52}" }       ///< R: Page Position Backward
public let PPR : (args: Array<String>)-> String = { args => "${CSI}${String.join(args, delimiter: ";")}\u{20}\u{51}" }       ///< Q: Page Position Forward
public let PTX : (args: Array<String>)-> String = { args => "${CSI}${String.join(args, delimiter: ";")}\u{5C}" }             ///<\: Parallel Texts 
public let QUAD: (args: Array<String>)-> String = { args => "${CSI}${String.join(args, delimiter: ";")}\u{20}\u{48}" }       ///< H: Quad
public let REP : (args: Array<String>)-> String = { args => "${CSI}${String.join(args, delimiter: ";")}\u{62}" }             ///<b: Repeat
public let RM  : (args: Array<String>)-> String = { args => "${CSI}${String.join(args, delimiter: ";")}\u{6C}" }             ///<l: Reset Mode 
public let SACS: (args: Array<String>)-> String = { args => "${CSI}${String.join(args, delimiter: ";")}\u{20}\u{5C}" }       ///< \: Set Additional Character Separation
public let SAPV: (args: Array<String>)-> String = { args => "${CSI}${String.join(args, delimiter: ";")}\u{20}\u{5D}" }       ///< ]: Select Alternative Presentation Variants
///< e: Thin Space Specification (see TSS below)
public let SCP : (args: Array<String>)-> String = { args => "${CSI}${String.join(args, delimiter: ";")}\u{20}\u{6B}" }       ///< k: Select Character Path 
public let SCS : (args: Array<String>)-> String = { args => "${CSI}${String.join(args, delimiter: ";")}\u{20}\u{67}" }       ///< g: Set Character Spacing 
public let SD  : (args: Array<String>)-> String = { args => "${CSI}${String.join(args, delimiter: ";")}\u{54}" }             ///<T: Scroll Down 
public let SDS : (args: Array<String>)-> String = { args => "${CSI}${String.join(args, delimiter: ";")}\u{5D}" }             ///<]: Start Directed String 
public let SEE : (args: Array<String>)-> String = { args => "${CSI}${String.join(args, delimiter: ";")}\u{51}" }             ///<Q: Select Editing Extent
public let SEF : (args: Array<String>)-> String = { args => "${CSI}${String.join(args, delimiter: ";")}\u{20}\u{59}" }       ///< Y: Sheet Eject And Feed
public let SGR : (args: Array<String>)-> String = { args => "${CSI}${String.join(args, delimiter: ";")}\u{6D}" }             ///<m: Select Graphic Rendition 
public let SHS : (args: Array<String>)-> String = { args => "${CSI}${String.join(args, delimiter: ";")}\u{20}\u{4B}" }       ///< K: Select Character Spacing 
public let SIMD: (args: Array<String>)-> String = { args => "${CSI}${String.join(args, delimiter: ";")}\u{5E}" }             ///<^: Select Implicit Movement Direction
public let SL  : (args: Array<String>)-> String = { args => "${CSI}${String.join(args, delimiter: ";")}\u{20}\u{40}" }       ///< @: Scroll Left 
public let SLH : (args: Array<String>)-> String = { args => "${CSI}${String.join(args, delimiter: ";")}\u{20}\u{55}" }       ///< U: Set Line Home 
public let SLL : (args: Array<String>)-> String = { args => "${CSI}${String.join(args, delimiter: ";")}\u{20}\u{56}" }       ///< V: Set Line Limit 
public let SLS : (args: Array<String>)-> String = { args => "${CSI}${String.join(args, delimiter: ";")}\u{20}\u{68}" }       ///< h: Set Line Spacing 
public let SM  : (args: Array<String>)-> String = { args => "${CSI}${String.join(args, delimiter: ";")}\u{68}" }             ///<h: Set Mode
public let DECRQM: (args: Array<String>)-> String = { args => "${CSI}${String.join(args, delimiter: ";")}\u{24}\u{70}" }      ///<$ p: Request Mode
public let SPD : (args: Array<String>)-> String = { args => "${CSI}${String.join(args, delimiter: ";")}\u{20}\u{53}" }       ///< S: Select Presentation Directions
public let SPH : (args: Array<String>)-> String = { args => "${CSI}${String.join(args, delimiter: ";")}\u{20}\u{69}" }       ///< i: Set Page Home 
public let SPI : (args: Array<String>)-> String = { args => "${CSI}${String.join(args, delimiter: ";")}\u{20}\u{47}" }       ///< G: Spacing Increment
public let SPL : (args: Array<String>)-> String = { args => "${CSI}${String.join(args, delimiter: ";")}\u{20}\u{6A}" }       ///< j: Set Page Limit
public let SPQR: (args: Array<String>)-> String = { args => "${CSI}${String.join(args, delimiter: ";")}\u{20}\u{58}" }       ///< X: Select Print Quality And Rapidity 
public let SR  : (args: Array<String>)-> String = { args => "${CSI}${String.join(args, delimiter: ";")}\u{20}\u{41}" }       ///< A: Scroll Right
public let SRCS: (args: Array<String>)-> String = { args => "${CSI}${String.join(args, delimiter: ";")}\u{20}\u{66}" }       ///< f: Set Reduced Character Separation
public let SRS : (args: Array<String>)-> String = { args => "${CSI}${String.join(args, delimiter: ";")}\u{5B}" }             ///<[: Start Reversed String 
public let SSU : (args: Array<String>)-> String = { args => "${CSI}${String.join(args, delimiter: ";")}\u{20}\u{49}" }       ///< I: Select Size Unit 
public let SSW : (args: Array<String>)-> String = { args => "${CSI}${String.join(args, delimiter: ";")}\u{20}\u{5B}" }       ///< [: Set Space Width 
public let STAB: (args: Array<String>)-> String = { args => "${CSI}${String.join(args, delimiter: ";")}\u{20}\u{5E}" }       ///< ^: Selective Tabulation 
public let SU  : (args: Array<String>)-> String = { args => "${CSI}${String.join(args, delimiter: ";")}\u{53}" }             ///<S: Scroll Up 
public let SVS : (args: Array<String>)-> String = { args => "${CSI}${String.join(args, delimiter: ";")}\u{20}\u{4C}" }       ///< L: Select Line Spacing 
public let TAC : (args: Array<String>)-> String = { args => "${CSI}${String.join(args, delimiter: ";")}\u{20}\u{62}" }       ///< b: Tabulation Aligned Centred 
public let TALE: (args: Array<String>)-> String = { args => "${CSI}${String.join(args, delimiter: ";")}\u{20}\u{61}" }       ///< a: Tabulation Aligned Leading Edge 
public let TATE: (args: Array<String>)-> String = { args => "${CSI}${String.join(args, delimiter: ";")}\u{20}\u{60}" }       ///< `: Tabulation Aligned Trailing Edge 
public let TBC : (args: Array<String>)-> String = { args => "${CSI}${String.join(args, delimiter: ";")}\u{67}" }             ///<g: Tabulation Clear
public let TCC : (args: Array<String>)-> String = { args => "${CSI}${String.join(args, delimiter: ";")}\u{20}\u{63}" }       ///< c: Tabulation Centred On Character
public let TSR : (args: Array<String>)-> String = { args => "${CSI}${String.join(args, delimiter: ";")}\u{20}\u{64}" }       ///< d: Tabulation Stop Remove 
public let TSS : (args: Array<String>)-> String = { args => "${CSI}${String.join(args, delimiter: ";")}\u{20}\u{65}" }       ///< e: Thin Space Specification
public let VPA : (args: Array<String>)-> String = { args => "${CSI}${String.join(args, delimiter: ";")}\u{64}" }             ///<d: Line Position Absolute
public let VPB : (args: Array<String>)-> String = { args => "${CSI}${String.join(args, delimiter: ";")}\u{6B}" }             ///<k: Line Position Backward
public let VPR : (args: Array<String>)-> String = { args => "${CSI}${String.join(args, delimiter: ";")}\u{65}" }             ///<e: Line Position Forward
public let DECSTBM: (args: Array<String>)-> String = { args => "${CSI}${String.join(args, delimiter: ";")}\u{72}" }          ///<r: Set Top And Bottom Margins
public let XTWINOPTS: (args: Array<String>)-> String = { args => "${CSI}${String.join(args, delimiter: ";")}\u{74}" }        ///<t: Window Manipulation
public let SAVCURS: (args: Array<String>)-> String = { args => "${CSI}${String.join(args, delimiter: ";")}\u{73}" }          ///<s: Save Cursor Position
public let RSTCURS: (args: Array<String>)-> String = { args => "${CSI}${String.join(args, delimiter: ";")}\u{75}" }          ///<u: Restore Cursor Position
public let DECSCUSR: (args: Array<String>)-> String = { args => "${CSI}${String.join(args, delimiter: ";")}\u{20}\u{71}" }   ///< q: Set Cursor Style
