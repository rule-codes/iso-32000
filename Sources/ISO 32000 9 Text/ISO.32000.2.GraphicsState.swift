public import Geometry
public import ISO
public import ISO_32000
public import ISO_32000_3_Terms_and_definitions
public import ISO_32000_8_Graphics

extension ISO.`32000`.`2`.Graphics.State {

    public typealias DeviceIndependent = ISO.`32000`.`2`.Graphics.State.Device.Independent<
        ISO.`32000`.`2`.Text.State
    >

    @available(*, deprecated, message: "use ISO.`32000`.`2`.Graphics.State.Device.Dependent")
    public typealias DeviceDependent = ISO.`32000`.`2`.Graphics.State.Device.Dependent

}

extension ISO.`32000`.`2` {

    public typealias GraphicsState = ISO.`32000`.`2`.Graphics.State.Device.Independent<Text.State>
}

extension ISO.`32000`.`2`.GraphicsState {

    public init() {
        self.init(textState: .init())
    }
}

extension ISO.`32000`.`2`.Graphics.State.Stack where State == ISO.`32000`.`2`.GraphicsState {

    @inlinable
    public mutating func setFontSize(_ size: ISO.`32000`.`2`.UserSpace.Size<1>) {
        current.textState.fontSize = size
    }

    @inlinable
    public mutating func setLeading(_ leading: ISO.`32000`.`2`.TextSpace.Dy) {
        current.textState.leading = leading
    }

    @inlinable
    public mutating func setRise(_ rise: ISO.`32000`.`2`.TextSpace.Dy) {
        current.textState.rise = rise
    }

    @inlinable
    public mutating func setCharacterSpacing(_ spacing: ISO.`32000`.`2`.TextSpace.Dx) {
        current.textState.characterSpacing = spacing
    }

    @inlinable
    public mutating func setWordSpacing(_ spacing: ISO.`32000`.`2`.TextSpace.Dx) {
        current.textState.wordSpacing = spacing
    }
}
