import IETF_RFC_3986
public import ISO_32000_3_Terms_and_definitions

extension ISO.`32000`.`2`.Action {

    public struct Named: Sendable, Equatable, Hashable, Codable {

        public var name: Name

        public init(name: Name) {
            self.name = name
        }
    }
}
