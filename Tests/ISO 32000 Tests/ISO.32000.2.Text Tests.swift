import Byte
import ISO
import ISO_32000
import ISO_32000_9_Text
import Testing

@Suite
struct `ISO.32000.2.Text Tests` {

    @Test
    func `A text keeps what it cannot encode out of its bytes and names it`() {
        let text = ISO.`32000`.`2`.Text("a\u{4E00}b")
        #expect(text.content == [Byte(bitPattern: 0x61), Byte(bitPattern: 0x62)])
        #expect(text.unencodable == ["\u{4E00}"])
        #expect(ISO.`32000`.`2`.Text("ab").unencodable.isEmpty)
    }
}
