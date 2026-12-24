import Geometry
import IETF_RFC_3986
import IETF_RFC_5646
public import ISO_32000_3_Terms_and_definitions
import ISO_32000_7_Syntax
import ISO_32000_8_Graphics

extension ISO.`32000`.`2`.Annotation {

    public struct Options: OptionSet, Sendable, Hashable, Codable {
        public let rawValue: Int

        public init(rawValue: Int) {
            self.rawValue = rawValue
        }
    }
}

extension ISO.`32000`.`2`.Annotation.Options {

    public static let invisible = ISO.`32000`.`2`.Annotation.Options(rawValue: 1 << 0)

    public static let hidden = ISO.`32000`.`2`.Annotation.Options(rawValue: 1 << 1)

    public static let print = ISO.`32000`.`2`.Annotation.Options(rawValue: 1 << 2)

    public static let noZoom = ISO.`32000`.`2`.Annotation.Options(rawValue: 1 << 3)

    public static let noRotate = ISO.`32000`.`2`.Annotation.Options(rawValue: 1 << 4)

    public static let noView = ISO.`32000`.`2`.Annotation.Options(rawValue: 1 << 5)

    public static let readOnly = ISO.`32000`.`2`.Annotation.Options(rawValue: 1 << 6)

    public static let locked = ISO.`32000`.`2`.Annotation.Options(rawValue: 1 << 7)

    public static let toggleNoView = ISO.`32000`.`2`.Annotation.Options(rawValue: 1 << 8)

    public static let lockedContents = ISO.`32000`.`2`.Annotation.Options(rawValue: 1 << 9)
}

extension ISO.`32000`.`2`.Annotation.Options {

    public var integer: Int64 { Int64(rawValue) }
}
