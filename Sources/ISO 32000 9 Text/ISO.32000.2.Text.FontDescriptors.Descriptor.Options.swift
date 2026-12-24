public import ISO_14496_22
public import ISO_32000_3_Terms_and_definitions
import ISO_32000_7_Syntax

extension ISO.`32000`.`2`.Text.FontDescriptors.Descriptor {

    public struct Options: OptionSet, Sendable, Equatable {
        public let rawValue: UInt32

        public init(rawValue: UInt32) {
            self.rawValue = rawValue
        }
    }
}

extension ISO.`32000`.`2`.Text.FontDescriptors.Descriptor.Options {

    public static let fixedPitch = Self(rawValue: 1 << 0)

    public static let serif = Self(rawValue: 1 << 1)

    public static let symbolic = Self(rawValue: 1 << 2)

    public static let script = Self(rawValue: 1 << 3)

    public static let nonsymbolic = Self(rawValue: 1 << 5)

    public static let italic = Self(rawValue: 1 << 6)

    public static let allCap = Self(rawValue: 1 << 16)

    public static let smallCap = Self(rawValue: 1 << 17)

    public static let forceBold = Self(rawValue: 1 << 18)
}

extension ISO.`32000`.`2`.Text.FontDescriptors.Descriptor.Options {

    public var integer: Int64 { Int64(rawValue) }
}

extension ISO.`32000`.`2`.Text.FontDescriptors.Descriptor.Options: Swift.Hashable {}
