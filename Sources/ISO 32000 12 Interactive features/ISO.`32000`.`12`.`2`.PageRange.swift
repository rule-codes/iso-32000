public import ISO_32000_3_Terms_and_definitions
public import Ordinal

extension ISO.`32000`.`12`.`2` {

    public struct PageRange: Sendable, Hashable, Codable {

        public var first: Int

        public var last: Int

        public init(first: Ordinal, last: Ordinal) {
            self.first = Int(bitPattern: first)
            self.last = Int(bitPattern: last)
        }

        @available(*, deprecated, message: "takes first: Ordinal, last: Ordinal")
        @_disfavoredOverload
        public init(first: some BinaryInteger, last: some BinaryInteger) {
            self.first = Int(clamping: first)
            self.last = Int(clamping: last)
        }

        public init(page: Ordinal) {
            self.first = Int(bitPattern: page)
            self.last = Int(bitPattern: page)
        }

        @available(*, deprecated, message: "takes page: Ordinal")
        @_disfavoredOverload
        public init(page: some BinaryInteger) {
            self.first = Int(clamping: page)
            self.last = Int(clamping: page)
        }
    }
}
