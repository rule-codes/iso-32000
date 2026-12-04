import Geometry
public import IEC_61966
import ISO_32000_8_Graphics
public import ISO_32000_3_Terms_and_definitions

extension ISO.`32000` {

    @available(*, deprecated, message: "use IEC.`61966`.SRGB")
    public typealias DeviceRGB = IEC.`61966`.SRGB

    @available(*, deprecated, renamed: "Outline.Root")
    public typealias OutlineRoot = Outline.Root

    @available(*, deprecated, renamed: "Outline.Item")
    public typealias OutlineItem = Outline.Item

    @available(*, deprecated, renamed: "Outline.Target")
    public typealias OutlineItemTarget = Outline.Target

    @available(*, deprecated, renamed: "Outline.ItemOptions")
    public typealias OutlineItemFlags = Outline.ItemOptions
}
