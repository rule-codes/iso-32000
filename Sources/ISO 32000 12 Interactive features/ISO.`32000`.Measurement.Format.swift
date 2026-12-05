public import Cardinal
import Geometry
public import ISO_32000_3_Terms_and_definitions
import ISO_32000_8_Graphics

extension ISO.`32000`.Measurement {

    public struct Format: Sendable, Hashable {

        public var unitLabel: String

        public var conversionFactor: Double

        public var fractionalMode: FractionalMode?

        public var precision: Int?

        public var fixedDenominator: Bool?

        public var thousandsSeparator: String?

        public var decimalSeparator: String?

        public var prefixSeparator: String?

        public var suffixSeparator: String?

        public var labelPosition: LabelPosition?

        public init(
            unitLabel: String,
            conversionFactor: Double,
            fractionalMode: FractionalMode? = nil,
            precision: Cardinal? = nil,
            fixedDenominator: Bool? = nil,
            thousandsSeparator: String? = nil,
            decimalSeparator: String? = nil,
            prefixSeparator: String? = nil,
            suffixSeparator: String? = nil,
            labelPosition: LabelPosition? = nil
        ) {
            self.unitLabel = unitLabel
            self.conversionFactor = conversionFactor
            self.fractionalMode = fractionalMode
            self.precision = precision.map { Int(clamping: $0) }
            self.fixedDenominator = fixedDenominator
            self.thousandsSeparator = thousandsSeparator
            self.decimalSeparator = decimalSeparator
            self.prefixSeparator = prefixSeparator
            self.suffixSeparator = suffixSeparator
            self.labelPosition = labelPosition
        }

        @available(*, deprecated, message: "takes precision: Cardinal")
        @_disfavoredOverload
        public init(
            unitLabel: String,
            conversionFactor: Double,
            fractionalMode: FractionalMode? = nil,
            precision: (some BinaryInteger)? = Int?.none,
            fixedDenominator: Bool? = nil,
            thousandsSeparator: String? = nil,
            decimalSeparator: String? = nil,
            prefixSeparator: String? = nil,
            suffixSeparator: String? = nil,
            labelPosition: LabelPosition? = nil
        ) {
            self.unitLabel = unitLabel
            self.conversionFactor = conversionFactor
            self.fractionalMode = fractionalMode
            self.precision = precision.map { Int(clamping: $0) }
            self.fixedDenominator = fixedDenominator
            self.thousandsSeparator = thousandsSeparator
            self.decimalSeparator = decimalSeparator
            self.prefixSeparator = prefixSeparator
            self.suffixSeparator = suffixSeparator
            self.labelPosition = labelPosition
        }
    }
}
