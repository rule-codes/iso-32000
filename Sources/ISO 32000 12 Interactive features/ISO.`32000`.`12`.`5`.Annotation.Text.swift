import Geometry
import IETF_RFC_3986
import IETF_RFC_5646
public import ISO_32000_3_Terms_and_definitions
import ISO_32000_7_Syntax
import ISO_32000_8_Graphics

extension ISO.`32000`.`12`.`5`.Annotation {

    public struct Text: Sendable, Hashable {

        public var isOpen: Bool

        public var iconName: IconName

        public var state: State?

        public init(
            isOpen: Bool = false,
            iconName: IconName = .note,
            state: State? = nil
        ) {
            self.isOpen = isOpen
            self.iconName = iconName
            self.state = state
        }
    }
}
