import IETF_RFC_3986
public import ISO_32000_3_Terms_and_definitions

extension ISO.`32000`.`2`.Action {

    public struct Hide: Sendable, Equatable, Hashable, Codable {

        public var target: Target

        public var hide: Bool

        public init(target: Target, hide: Bool = true) {
            self.target = target
            self.hide = hide
        }
    }
}
