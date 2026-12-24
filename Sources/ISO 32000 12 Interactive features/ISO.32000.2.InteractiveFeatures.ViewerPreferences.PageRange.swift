public import ISO_32000_3_Terms_and_definitions
public import Ordinal

extension ISO.`32000`.`2`.InteractiveFeatures.ViewerPreferences {

    public struct PageRange: Sendable, Hashable, Codable {

        public var first: Int

        public var last: Int

        public init(first: Ordinal, last: Ordinal) {
            self.first = Int(bitPattern: first)
            self.last = Int(bitPattern: last)
        }

        public init(page: Ordinal) {
            self.first = Int(bitPattern: page)
            self.last = Int(bitPattern: page)
        }
    }
}
