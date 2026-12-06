import IETF_RFC_3986
public import ISO_32000_3_Terms_and_definitions
public import Ordinal

extension ISO.`32000`.Action {

    public struct Rendition: Sendable, Hashable {

        public var operation: Operation?

        public var annotation: Int?

        public var rendition: Int?

        public var javaScript: String?

        public init(
            operation: Operation? = nil,
            annotation: Ordinal? = nil,
            rendition: Ordinal? = nil,
            javaScript: String? = nil
        ) {
            self.operation = operation
            self.annotation = annotation.map { Int(bitPattern: $0) }
            self.rendition = rendition.map { Int(bitPattern: $0) }
            self.javaScript = javaScript
        }

        @available(*, deprecated, message: "takes annotation: Ordinal, rendition: Ordinal")
        @_disfavoredOverload
        public init(
            operation: Operation? = nil,
            annotation: (some BinaryInteger)? = Int?.none,
            rendition: (some BinaryInteger)? = Int?.none,
            javaScript: String? = nil
        ) {
            self.operation = operation
            self.annotation = annotation.map { Int(clamping: $0) }
            self.rendition = rendition.map { Int(clamping: $0) }
            self.javaScript = javaScript
        }
    }
}
