import IETF_RFC_3986
public import ISO_32000_3_Terms_and_definitions

extension ISO.`32000`.`2`.Action {

    public struct JavaScript: Sendable, Equatable, Hashable, Codable {

        public var script: String

        public init(script: String) {
            self.script = script
        }
    }
}
