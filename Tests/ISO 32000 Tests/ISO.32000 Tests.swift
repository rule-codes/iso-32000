import ISO_32000
import Testing

@Suite
struct `ISO.32000 Tests` {
    @Test
    func `the family's namespace is named by its number`() {
        #expect("\(ISO.`32000`.self)" == "`32000`")
    }
}
