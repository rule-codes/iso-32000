public import ISO_32000_3_Terms_and_definitions
import ISO_32000_8_Graphics
import Space

extension ISO.`32000`.`9` {

    public enum `3` {}
}

extension ISO.`32000`.`9`.`3` {

    public typealias State = ISO.`32000`.Text.State

    @available(*, deprecated, message: "use ISO.`32000`.Text.Rendering.Mode")
    public typealias RenderingMode = ISO.`32000`.Text.Rendering.Mode
}
