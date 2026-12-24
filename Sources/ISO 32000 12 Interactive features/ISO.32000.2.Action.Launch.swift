import IETF_RFC_3986
public import ISO_32000_3_Terms_and_definitions
public import ISO_32000_7_Syntax

extension ISO.`32000`.`2`.Action {

    public struct Launch: Sendable, Hashable {

        public var file: ISO.`32000`.`2`.File.Specification?

        public var win: ISO.`32000`.`2`.Action.Launch.Windows?

        public var newWindow: Bool?

        public init(
            file: ISO.`32000`.`2`.File.Specification? = nil,
            win: ISO.`32000`.`2`.Action.Launch.Windows? = nil,
            newWindow: Bool? = nil
        ) {
            self.file = file
            self.win = win
            self.newWindow = newWindow
        }
    }
}
