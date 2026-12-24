import IETF_RFC_3986
public import ISO_32000_3_Terms_and_definitions

extension ISO.`32000`.`2`.Action.Named {

    public enum Name: String, Sendable, Codable, CaseIterable {

        case nextPage = "NextPage"

        case prevPage = "PrevPage"

        case firstPage = "FirstPage"

        case lastPage = "LastPage"
    }
}
