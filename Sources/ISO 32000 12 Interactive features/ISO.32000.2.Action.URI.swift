public import IETF_RFC_3986
public import ISO_32000_3_Terms_and_definitions

extension ISO.`32000`.`2`.Action {

    public struct URI: Sendable, Equatable, Hashable {

        public var uri: IETF.RFC.`3986`.URI

        public var isMap: Bool

        public init(uri: IETF.RFC.`3986`.URI, isMap: Bool = false) {
            self.uri = uri
            self.isMap = isMap
        }
    }
}
