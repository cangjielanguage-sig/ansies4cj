package ansies.core

public enum AnsiDecPrivateMode {
    | ApplicationCursorKeys    // Ps=1     DECCKM
    | Column132                // Ps=3     DECCOLM
    | OriginMode                // Ps=6     DECOM
    | AutoWrap                  // Ps=7     DECAWM
    | CursorBlink                // Ps=12    att610 光标闪烁
    | CursorVisible              // Ps=25    DECTCEM
    | AlternateScreenSimple      // Ps=47    旧版备用屏幕缓冲区
    | MouseTrackingX11            // Ps=1000  X11 鼠标点击追踪
    | MouseTrackingButtonEvent    // Ps=1002  按钮事件追踪
    | MouseTrackingAnyEvent       // Ps=1003  任意事件追踪
    | MouseSgrExtMode              // Ps=1006  SGR 扩展鼠标坐标编码
    | AlternateScreenSaveCursor    // Ps=1049  备用屏幕缓冲区（含光标保存/恢复）
    | BracketedPaste                // Ps=2004  括号粘贴模式
}
