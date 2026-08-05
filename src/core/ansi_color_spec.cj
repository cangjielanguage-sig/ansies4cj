package ansies.core

public struct AnsiColorSpec {
    private let _isBackground: Bool
    private let _color: AnsiColor


    public init(color: AnsiColor, background!: Bool = false) {
        _isBackground = background
        _color = color
    }

    public func isBackground(): Bool {
        _isBackground
    }

    public prop color: AnsiColor {
        get() { _color }
    }
}