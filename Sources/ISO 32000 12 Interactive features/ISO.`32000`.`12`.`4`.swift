import Geometry
public import ISO_32000_3_Terms_and_definitions
import ISO_32000_8_Graphics

extension ISO.`32000`.`12` {

    public enum `4` {}
}

extension ISO.`32000`.`12`.`4` {

    @available(*, deprecated, message: "use ISO.`32000`.Label.Entry")
    public typealias Label = ISO.`32000`.Label.Entry

    public typealias Thread = ISO.`32000`.Article.Thread

    public typealias Bead = ISO.`32000`.Article.Bead

    @available(*, deprecated, message: "use ISO.`32000`.Transition.Style")
    public typealias TransitionStyle = ISO.`32000`.Transition.Style

    @available(*, deprecated, message: "use ISO.`32000`.Transition.Effect")
    public typealias TransitionEffect = ISO.`32000`.Transition.Effect

    @available(*, deprecated, message: "use ISO.`32000`.Navigation.Node")
    public typealias NavigationNode = ISO.`32000`.Navigation.Node
}
