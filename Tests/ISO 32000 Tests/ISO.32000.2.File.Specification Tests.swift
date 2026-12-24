import ISO
import ISO_32000
import ISO_32000_12_Interactive_features
import ISO_32000_7_Syntax
import Testing

enum `ISO.32000.2.File.Specification Tests` {}

extension `ISO.32000.2.File.Specification Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

extension `ISO.32000.2.File.Specification Tests`.Test.Unit {
    @Test
    func `keeps the file specification string as written`() {
        let specification: ISO.`32000`.`2`.File.Specification = "/C/Data/report.pdf"
        #expect(specification.text == "/C/Data/report.pdf")
        #expect(specification.description == "/C/Data/report.pdf")
    }

    @Test
    func `a launch action holds its file as a file specification`() {
        let action = ISO.`32000`.`2`.Action.Launch(file: "other.pdf")
        #expect(action.file == ISO.`32000`.`2`.File.Specification("other.pdf"))
    }

    @Test
    func `a Windows launch keeps its DOS path`() {
        let windows = ISO.`32000`.`2`.Action.Launch.Windows(file: #"C:\Tools\viewer.exe"#)
        #expect(windows.file.text == #"C:\Tools\viewer.exe"#)
    }

    @Test
    func `signature reference versions are the names ISO 32000 defines`() {
        #expect(ISO.`32000`.`2`.Signature.Reference.Version.v1_2.rawValue == "1.2")
        #expect(ISO.`32000`.`2`.Signature.Reference.Document().version == .v1_2)
        #expect(ISO.`32000`.`2`.Signature.Reference.Rights().version == .v2_2)
    }
}
