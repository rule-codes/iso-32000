import Geometry
import ISO_32000_7_Syntax
import ISO_32000_8_Graphics
public import ISO_32000_3_Terms_and_definitions
import RFC_3986
import RFC_5646

extension ISO.`32000`.`12`.`5`.Annotation {

    public struct Popup: Sendable, Hashable {

        public var isOpen: Bool

        public init(isOpen: Bool = false) {
            self.isOpen = isOpen
        }
    }
}
