import Geometry
public import ISO_32000_3_Terms_and_definitions
import ISO_32000_8_Graphics

extension ISO.`32000`.`2`.InteractiveFeatures {

    public enum PageLevelNavigation {}

    public typealias `4` = PageLevelNavigation
}

extension ISO.`32000`.`2`.InteractiveFeatures.PageLevelNavigation {

    @available(*, deprecated, message: "use ISO.`32000`.`2`.Label.Entry")
    public typealias Label = ISO.`32000`.`2`.Label.Entry

    @available(*, deprecated, message: "use ISO.`32000`.`2`.Transition.Style")
    public typealias TransitionStyle = ISO.`32000`.`2`.Transition.Style

    @available(*, deprecated, message: "use ISO.`32000`.`2`.Transition.Effect")
    public typealias TransitionEffect = ISO.`32000`.`2`.Transition.Effect

    @available(*, deprecated, message: "use ISO.`32000`.`2`.Navigation.Node")
    public typealias NavigationNode = ISO.`32000`.`2`.Navigation.Node
}
