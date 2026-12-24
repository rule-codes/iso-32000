import IETF_RFC_3986
public import ISO_32000_3_Terms_and_definitions

extension ISO.`32000`.`2`.Action.Execute.Command {

    public enum Kind: String, Sendable, Hashable, Codable, CaseIterable {

        case javaScript = "cycscript"
    }
}
