import Byte
import IETF_RFC_4648
import ISO
import ISO_32000
import ISO_32000_7_Syntax
import Testing

extension `ISO.32000.2.COS.StringValue Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
        @Suite struct `Edge Case` {}
        @Suite struct Integration {}
    }
}

extension `ISO.32000.2.COS.StringValue Tests`.Test.Unit {
    @Test
    func `asHexadecimal on a PDFDocEncoding-only payload`() {
        let str = ISO.`32000`.`2`.COS.StringValue("Hi")

        #expect(String(decoding: str.asHexadecimal(), as: UTF8.self) == "<4869>")
    }
}

extension `ISO.32000.2.COS.StringValue Tests`.Test.`Edge Case` {

    @Test
    func `asHexadecimal does not trap on an astral-plane scalar`() {

        let str = ISO.`32000`.`2`.COS.StringValue("\u{1F600}")
        #expect(String(decoding: str.asHexadecimal(), as: UTF8.self) == "<FEFFD83DDE00>")
    }

    @Test
    func `asHexadecimal does not trap on a mixed BMP and astral-plane payload`() {
        let str = ISO.`32000`.`2`.COS.StringValue("A\u{1F600}B")

        #expect(String(decoding: str.asHexadecimal(), as: UTF8.self) == "<FEFF0041D83DDE000042>")
    }

    @Test
    func `pdfStringBytes reassembles a surrogate pair into its astral-plane scalar`() {

        let bytes: [Byte] = [0xFE, 0xFF, 0xD8, 0x3D, 0xDE, 0x00].map(Byte.init(bitPattern:))
        let str = ISO.`32000`.`2`.COS.StringValue(pdfStringBytes: bytes)
        #expect(str.value == "\u{1F600}")
    }

    @Test
    func `pdfStringBytes reassembles a surrogate pair inside a mixed payload`() {

        let bytes: [Byte] = [
            0xFE, 0xFF,
            0x00, 0x41,
            0xD8, 0x3D, 0xDE, 0x00,
            0x00, 0x42,
        ].map(Byte.init(bitPattern:))
        let str = ISO.`32000`.`2`.COS.StringValue(pdfStringBytes: bytes)
        #expect(str.value == "A\u{1F600}B")
    }
}

extension `ISO.32000.2.COS.StringValue Tests`.Test.Integration {

    @Test(
        arguments: [
            "\u{1F600}",
            "A\u{1F600}B",
            "\u{1F600}\u{1F601}",
        ]
    )
    func `hex encode then pdfStringBytes decode round-trips an astral-plane payload`(
        _ original: String
    ) {
        let str = ISO.`32000`.`2`.COS.StringValue(original)
        let hexString = String(decoding: str.asHexadecimal(), as: UTF8.self)

        let innerHex = hexString.dropFirst().dropLast()
        let rawBytes = IETF.RFC.`4648`.Base16.decode(innerHex, prefix: .rejected)!

        let roundTripped = ISO.`32000`.`2`.COS.StringValue(pdfStringBytes: rawBytes)
        #expect(roundTripped.value == original)
    }
}
