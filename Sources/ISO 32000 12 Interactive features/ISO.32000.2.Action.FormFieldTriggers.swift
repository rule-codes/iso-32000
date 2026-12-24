import IETF_RFC_3986
public import ISO_32000_3_Terms_and_definitions

extension ISO.`32000`.`2`.Action {

    public struct FormFieldTriggers: Sendable, Hashable {

        public var keystroke: JavaScript?

        public var format: JavaScript?

        public var validate: JavaScript?

        public var calculate: JavaScript?

        public init(
            keystroke: JavaScript? = nil,
            format: JavaScript? = nil,
            validate: JavaScript? = nil,
            calculate: JavaScript? = nil
        ) {
            self.keystroke = keystroke
            self.format = format
            self.validate = validate
            self.calculate = calculate
        }
    }
}
