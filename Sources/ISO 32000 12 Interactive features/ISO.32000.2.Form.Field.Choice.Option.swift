import IETF_RFC_3986
public import ISO_32000_3_Terms_and_definitions

extension ISO.`32000`.`2`.Form.Field.Choice {

    public struct Option: Sendable, Hashable {

        public var exportValue: String

        public var displayValue: String

        public init(exportValue: String, displayValue: String? = nil) {
            self.exportValue = exportValue
            self.displayValue = displayValue ?? exportValue
        }
    }
}
