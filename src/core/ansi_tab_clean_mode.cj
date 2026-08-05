package ansies.core 

public enum AnsiTabClearMode {
    | CurrentColumn  // Ps=0：清除光标所在列的制表位（默认）
    | All            // Ps=3：清除所有制表位
}