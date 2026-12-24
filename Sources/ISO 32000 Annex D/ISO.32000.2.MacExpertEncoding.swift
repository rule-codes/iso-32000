public import Byte
public import ISO_32000_3_Terms_and_definitions

extension ISO.`32000`.`2` {

    public enum MacExpertEncoding: Encoding {}
}

extension ISO.`32000`.`2`.MacExpertEncoding {

    public static let name: String = "MacExpertEncoding"

    public static let decodeTable: [Unicode.Scalar?] = [
        nil, nil, nil, nil, nil, nil, nil, nil,
        nil, nil, nil, nil, nil, nil, nil, nil,
        nil, nil, nil, nil, nil, nil, nil, nil,
        nil, nil, nil, nil, nil, nil, nil, nil,
        "\u{0020}", "\u{0021}", "\u{02DD}", "\u{00A2}", "\u{0024}", "\u{F6E4}", "\u{0026}", "\u{00B4}",
        "\u{207D}", "\u{207E}", "\u{2025}", "\u{2024}", "\u{002C}", "\u{002D}", "\u{002E}", "\u{2044}",
        "\u{0030}", "\u{0031}", "\u{0032}", "\u{0033}", "\u{0034}", "\u{0035}", "\u{0036}", "\u{0037}",
        "\u{0038}", "\u{0039}", "\u{003A}", "\u{003B}", nil, "\u{F6DE}", nil, "\u{003F}",
        nil, nil, nil, nil, "\u{1D06}", nil, nil, "\u{00BC}",
        "\u{00BD}", "\u{00BE}", "\u{215B}", "\u{215C}", "\u{215D}", "\u{215E}", "\u{2153}", "\u{2154}",
        nil, nil, nil, nil, nil, nil, "\u{FB00}", "\u{FB01}",
        "\u{FB02}", "\u{FB03}", "\u{FB04}", "\u{208D}", nil, "\u{208E}", "\u{02C6}", "\u{F6E5}",
        "\u{0060}", "\u{1D00}", "\u{0299}", "\u{1D04}", "\u{1D05}", "\u{1D07}", "\u{A730}", "\u{0262}",
        "\u{029C}", "\u{026A}", "\u{1D0A}", "\u{1D0B}", "\u{029F}", "\u{1D0D}", "\u{0274}", "\u{1D0F}",
        "\u{1D18}", "\u{F771}", "\u{0280}", "\u{A731}", "\u{1D1B}", "\u{1D1C}", "\u{1D20}", "\u{1D21}",
        "\u{F778}", "\u{028F}", "\u{1D22}", "\u{20A1}", "\u{F6DC}", "\u{20A8}", "\u{02DC}", nil,
        nil, "\u{F6E9}", "\u{F6E0}", nil, nil, nil, nil, "\u{F7E1}",
        "\u{F7E0}", "\u{F7E2}", "\u{F7E4}", "\u{F7E3}", "\u{F7E5}", "\u{F7E7}", "\u{F7E9}", "\u{F7E8}",
        "\u{F7EA}", "\u{F7EB}", "\u{F7ED}", "\u{F7EC}", "\u{F7EE}", "\u{F7EF}", "\u{F7F1}", "\u{F7F3}",
        "\u{F7F2}", "\u{F7F4}", "\u{F7F6}", "\u{F7F5}", "\u{F7FA}", "\u{F7F9}", "\u{F7FB}", "\u{F7FC}",
        nil, "\u{2078}", "\u{2084}", "\u{2083}", "\u{2086}", "\u{2088}", "\u{2087}", "\u{F6FD}",
        nil, "\u{F6DF}", "\u{2082}", nil, "\u{00A8}", nil, "\u{02C7}", "\u{F6F0}",
        "\u{2085}", nil, "\u{F6E1}", "\u{F6E7}", "\u{F7FD}", nil, "\u{F6E3}", nil,
        nil, "\u{F7FE}", nil, "\u{2089}", "\u{2080}", "\u{F6FF}", "\u{F7E6}", "\u{F7F8}",
        "\u{00BF}", "\u{2081}", "\u{F6F9}", nil, nil, nil, nil, nil,
        nil, "\u{00B8}", nil, nil, nil, nil, nil, "\u{F6FA}",
        "\u{2012}", "\u{F6E6}", nil, nil, nil, nil, "\u{00A1}", nil,
        "\u{F7FF}", nil, "\u{00B9}", "\u{00B2}", "\u{00B3}", "\u{2074}", "\u{2075}", "\u{2076}",
        "\u{2077}", "\u{2079}", "\u{2070}", nil, "\u{F6EC}", "\u{F6F1}", "\u{F6F3}", nil,
        nil, "\u{F6ED}", "\u{F6F2}", "\u{F6EB}", nil, nil, nil, nil,
        nil, "\u{F6EE}", "\u{02DB}", "\u{02D8}", "\u{00AF}", "\u{F6EA}", "\u{207F}", "\u{F6EF}",
        "\u{F6E2}", "\u{F6E8}", "\u{02D9}", "\u{02DA}", nil, nil, nil, nil,
    ]

    @usableFromInline
    static let encodeTable: [UInt32: Byte] = {
        var table: [UInt32: Byte] = [:]
        for (byte, scalar) in decodeTable.enumerated() {
            if let scalar {
                table[scalar.value] = Byte(UInt8(byte))
            }
        }
        return table
    }()

    @inlinable
    public static func encode(_ scalar: Unicode.Scalar) -> Byte? {
        encodeTable[scalar.value]
    }

    @inlinable
    public static func decode(_ byte: Byte) -> Unicode.Scalar? {
        decodeTable[Int(byte.underlying)]
    }
}
