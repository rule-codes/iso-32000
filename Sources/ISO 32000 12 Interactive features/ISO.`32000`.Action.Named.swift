public import ISO_32000_3_Terms_and_definitions
import IETF_RFC_3986

extension ISO.`32000`.Action {

    public struct Named: Sendable, Equatable, Hashable, Codable {

        public var name: Name

        public init(name: Name) {
            self.name = name
        }
    }
}
