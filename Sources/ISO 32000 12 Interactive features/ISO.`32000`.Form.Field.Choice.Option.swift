public import ISO_32000_3_Terms_and_definitions
import IETF_RFC_3986

extension ISO.`32000`.Form.Field.Choice {

    public struct Option: Sendable, Hashable {

        public var exportValue: String

        public var displayValue: String

        public init(exportValue: String, displayValue: String? = nil) {
            self.exportValue = exportValue
            self.displayValue = displayValue ?? exportValue
        }
    }
}
