import Geometry
import IEC
import IEC_61966
import IEC_61966_2_1
public import ISO_32000_3_Terms_and_definitions
import ISO_32000_8_Graphics

extension ISO.`32000`.`2`.InteractiveFeatures {

    public enum DocumentLevelNavigation {}

    public typealias `3` = DocumentLevelNavigation
}

extension ISO.`32000`.`2`.InteractiveFeatures.DocumentLevelNavigation {

    @available(*, deprecated, message: "use ISO.`32000`.`2`.Outline.Root")
    public typealias OutlineRoot = ISO.`32000`.`2`.Outline.Root

    @available(*, deprecated, message: "use ISO.`32000`.`2`.Outline.Item")
    public typealias OutlineItem = ISO.`32000`.`2`.Outline.Item

    @available(*, deprecated, message: "use ISO.`32000`.`2`.Outline.Target")
    public typealias OutlineItemTarget = ISO.`32000`.`2`.Outline.Target

    @available(*, deprecated, message: "use ISO.`32000`.`2`.Outline.ItemOptions")
    public typealias OutlineItemFlags = ISO.`32000`.`2`.Outline.ItemOptions

}
