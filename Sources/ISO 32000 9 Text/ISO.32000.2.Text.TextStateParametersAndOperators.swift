public import ISO_32000_3_Terms_and_definitions
import ISO_32000_8_Graphics
import Space

extension ISO.`32000`.`2`.Text {

    public enum TextStateParametersAndOperators {}

    public typealias `3` = TextStateParametersAndOperators
}

extension ISO.`32000`.`2`.Text.TextStateParametersAndOperators {

    @available(*, deprecated, message: "use ISO.`32000`.`2`.Text.Rendering.Mode")
    public typealias RenderingMode = ISO.`32000`.`2`.Text.Rendering.Mode
}
