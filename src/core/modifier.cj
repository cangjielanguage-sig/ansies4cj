package ansies.core

public enum Modifier <: Hashable & Equatable<Modifier> & ToString {
    | Bold
    | Shadow
    | Dim
    | Underline(Option<LineStyle>)
    | DoubleUnderLine
    | SlowBlink
    | RapidBlink
    | Conceal
    | OverStrike
    | StrikeThrough
    | Italic
    | Frame
    | Encircle
    | OverLine
    | SuperScript
    | SubScript
    | UnderlineOrRightSideLine          //60 ideogram underline or right side line
    | Double_UnderLineOrRightSideLine   //61 ideogram double underline or double line on the right side
    | OverLineOrLeftSideLinie           //62 ideogram overline or left side line
    | Double_OverLinieOrLeftSideLine    //63 ideogram double overline or double line on the left side
    | StreeMarking                      //64 ideogram stress marking
    | FgColor(ColorName)
    | FgColor4(Byte)
    | FgColor8(Byte)
    | FgColor24(Byte, Byte, Byte)
    | BgColor(ColorName)
    | BgColor4(Byte)
    | BrightBgColor3(Byte)
    | BgColor8(Byte)
    | BgColor24(Byte, Byte, Byte)
    | DefaultColor

    public func toSetCode(): String {
        match(this) {
            case Bold               => "1"
            case Shadow             => "1:2"
            case Dim                => "2"
            case Underline(style)   => if (let Some(s) <- style) {"4:" + s.toCode()} else {"4"}
            case DoubleUnderLine    => "21"
            case SlowBlink          => "5" 
            case RapidBlink         => "6"
            case Conceal            => "8"
            case OverStrike         => "8:7"
            case StrikeThrough      => "9"
            case Italic             => "3"
            case Frame              => "51"
            case Encircle           => "52"
            case OverLine           => "53"
            case SuperScript        => "73"
            case SubScript          => "74"
            case UnderlineOrRightSideLine          => "60"
            case Double_UnderLineOrRightSideLine   => "61"
            case OverLineOrLeftSideLinie           => "62"
            case Double_OverLinieOrLeftSideLine    => "63"
            case StreeMarking                      => "64"
            case DefaultColor           => "39"
            case FgColor(cName)         => cName.toForeground()
            case FgColor4(v)            => v.toString()
            case FgColor8(v)            => String.join("38", "5", v.toString(), delimiter: ";")
            case FgColor24(r, g, b)     => String.join("38", "2", r.toString(), g.toString(), b.toString(), delimiter: ";")
            case BgColor(cName)         => cName.toBackground()
            case BgColor4(v)            => v.toString()
            case BgColor8(v)            => String.join("48", "5", v.toString(), delimiter: ";")
            case BgColor24(r, g, b)     => String.join("48", "2", r.toString(), g.toString(), b.toString(), delimiter: ";")
            case _                      => ""
        }
    }

    public func toResetCode(): String {
        match(this) {
            case Bold | Dim         => "22"
            case Shadow             => "22"
            case Underline(style)   => "24"
            case DoubleUnderLine    => "24"
            case SlowBlink          => "25" 
            case RapidBlink         => "25"
            case Conceal            => "28"
            case OverStrike         => "28"
            case StrikeThrough      => "29"
            case Italic             => "23"
            case Frame              => "54"
            case Encircle           => "54"
            case OverLine           => "55"
            case SuperScript        => "75"
            case SubScript          => "75"
            case UnderlineOrRightSideLine          => "65"
            case Double_UnderLineOrRightSideLine   => "65"
            case OverLineOrLeftSideLinie           => "65"
            case Double_OverLinieOrLeftSideLine    => "65"
            case StreeMarking                      => "65"
            case _                  => ""
        }
    }

    public func hashCode(): Int64 {
        return this.toSetCode().hashCode()
    }

    public operator func == (that: Modifier): Bool {
        return this.toSetCode() == that.toSetCode()
    }

    public static func isColorModifier(m: Modifier): Bool {
        match(m) {
            case DefaultColor   => true
            case FgColor(_) | FgColor4(_) | FgColor8(_) | FgColor24(_, _, _)    => true
            case BgColor(_) | BgColor4(_) | BgColor8(_) | BgColor24(_, _, _)    => true
            case _                      => false
        }
    }

    public func toString(): String {
        match(this) {
            case Bold                               => "Bold"
            case Shadow                             => "Shadow"
            case Dim                                => "Dim"
            case DoubleUnderLine                    => "DoubleUnderLine"
            case SlowBlink                          => "SlowBlink"
            case RapidBlink                         => "RapidBlink"
            case Conceal                            => "Conceal"
            case OverStrike                         => "OverStrike"
            case StrikeThrough                      => "StrikeThrough"
            case Italic                             => "Italic"
            case Frame                              => "Frame"
            case Encircle                           => "Encircle"
            case OverLine                           => "OverLine"
            case SuperScript                        => "SuperScript"
            case SubScript                          => "SubScript"
            case UnderlineOrRightSideLine           => "UnderlineOrRightSideLine"
            case Double_UnderLineOrRightSideLine    => "Double_UnderLineOrRightSideLine"
            case OverLineOrLeftSideLinie            => "OverLineOrLeftSideLinie"
            case Double_OverLinieOrLeftSideLine     => "Double_OverLinieOrLeftSideLine"
            case StreeMarking                       => "StreeMarking"
            case DefaultColor                       => "DefaultColor"
            case Underline(style)                   => "Underline(" + if (let Some(s) <- style) {s.toString()} else {"None"} + ")"
            case FgColor(cName)                     => "FgColor(${cName})"
            case FgColor4(v)                        => "FgColor4(${v})"
            case FgColor8(v)                        => "FgColor8(${v})"
            case FgColor24(r, g, b)                 => "FgColor24(${r}, ${g}, ${b})"
            case BgColor(cName)                     => "BgColor(${cName})"
            case BgColor4(v)                        => "BgColor4(${v})"
            case BgColor8(v)                        => "BgColor8(${v})"
            case BgColor24(r, g, b)                 => "BgColor24(${r}, ${g}, ${b})"
            case _                                  => ""
        }
    }
}