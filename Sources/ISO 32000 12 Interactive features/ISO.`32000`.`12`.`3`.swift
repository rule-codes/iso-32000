import Geometry
import IEC_61966
import ISO_32000_8_Graphics
public import ISO_32000_3_Terms_and_definitions

extension ISO.`32000`.`12` {

    public enum `3` {}
}

extension ISO.`32000`.`12`.`3` {

    @available(*, deprecated, message: "use ISO.`32000`.Outline.Root")
    public typealias OutlineRoot = ISO.`32000`.Outline.Root

    @available(*, deprecated, message: "use ISO.`32000`.Outline.Item")
    public typealias OutlineItem = ISO.`32000`.Outline.Item

    @available(*, deprecated, message: "use ISO.`32000`.Outline.Target")
    public typealias OutlineItemTarget = ISO.`32000`.Outline.Target

    @available(*, deprecated, message: "use ISO.`32000`.Outline.ItemOptions")
    public typealias OutlineItemFlags = ISO.`32000`.Outline.ItemOptions

    public typealias Destination = ISO.`32000`.Destination
}
