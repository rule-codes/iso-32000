import Geometry
public import ISO_32000_3_Terms_and_definitions
import ISO_32000_8_Graphics

extension ISO.`32000`.`2`.Navigation {

    public struct Node: Sendable {

        public var nextAction: ISO.`32000`.`2`.Action.GoTo?

        public var previousAction: ISO.`32000`.`2`.Action.GoTo?

        public var duration: Double?

        public init(
            nextAction: ISO.`32000`.`2`.Action.GoTo? = nil,
            previousAction: ISO.`32000`.`2`.Action.GoTo? = nil,
            duration: Double? = nil
        ) {
            self.nextAction = nextAction
            self.previousAction = previousAction
            self.duration = duration
        }
    }
}

extension ISO.`32000`.`2`.Navigation.Node: Swift.Equatable {}
extension ISO.`32000`.`2`.Navigation.Node: Swift.Hashable {}
