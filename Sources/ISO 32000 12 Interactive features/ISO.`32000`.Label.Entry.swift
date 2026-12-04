public import Cardinal
import Geometry
public import ISO_32000_3_Terms_and_definitions
import ISO_32000_8_Graphics

extension ISO.`32000`.Label {

    public struct Entry: Sendable, Equatable, Hashable, Codable {

        public var style: Style?

        public var prefix: String?

        public var start: Int

        public init(
            style: Style? = nil,
            prefix: String? = nil,
            start: Cardinal = 1
        ) {
            self.style = style
            self.prefix = prefix
            self.start = Int(clamping: start)
        }

        @available(*, deprecated, message: "takes start: Cardinal")
        @_disfavoredOverload
        public init(
            style: Style? = nil,
            prefix: String? = nil,
            start: some BinaryInteger = Int(1)
        ) {
            self.style = style
            self.prefix = prefix
            self.start = Int(clamping: start)
        }
    }
}
