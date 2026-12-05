public import ISO_32000_3_Terms_and_definitions
import IETF_RFC_3986

extension ISO.`32000`.Form.Submit {

    public struct Options: OptionSet, Sendable, Hashable {
        public let rawValue: Int

        public init(rawValue: Int) {
            self.rawValue = rawValue
        }
    }
}

extension ISO.`32000`.Form.Submit.Options {

    public static let exclude = ISO.`32000`.Form.Submit.Options(rawValue: 1 << 0)

    public static let includeNoValueFields = ISO.`32000`.Form.Submit.Options(
        rawValue: 1 << 1
    )

    public static let exportFormat = ISO.`32000`.Form.Submit.Options(rawValue: 1 << 2)

    public static let getMethod = ISO.`32000`.Form.Submit.Options(rawValue: 1 << 3)

    public static let submitCoordinates = ISO.`32000`.Form.Submit.Options(rawValue: 1 << 4)

    public static let xfdf = ISO.`32000`.Form.Submit.Options(rawValue: 1 << 5)

    public static let includeAppendSaves = ISO.`32000`.Form.Submit.Options(rawValue: 1 << 6)

    public static let includeAnnotations = ISO.`32000`.Form.Submit.Options(rawValue: 1 << 7)

    public static let submitPDF = ISO.`32000`.Form.Submit.Options(rawValue: 1 << 8)

    public static let canonicalFormat = ISO.`32000`.Form.Submit.Options(rawValue: 1 << 9)

    public static let excludeNonUserAnnots = ISO.`32000`.Form.Submit.Options(
        rawValue: 1 << 10
    )

    public static let excludeFKey = ISO.`32000`.Form.Submit.Options(rawValue: 1 << 11)

    public static let embedForm = ISO.`32000`.Form.Submit.Options(rawValue: 1 << 13)
}

extension ISO.`32000`.Form.Submit {

    @available(*, deprecated, renamed: "Options")
    public typealias SubmitOptions = Options
}
