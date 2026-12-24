import IETF_RFC_3986
public import ISO_32000_3_Terms_and_definitions
public import ISO_32000_7_Syntax

extension ISO.`32000`.`2`.Action.GoTo {

    public struct Embedded: Sendable, Hashable {

        public var file: ISO.`32000`.`2`.File.Specification?

        public var destination: ISO.`32000`.`2`.Destination

        public var target: Target?

        public var newWindow: Bool?

        public init(
            destination: ISO.`32000`.`2`.Destination,
            file: ISO.`32000`.`2`.File.Specification? = nil,
            target: Target? = nil,
            newWindow: Bool? = nil
        ) {
            self.destination = destination
            self.file = file
            self.target = target
            self.newWindow = newWindow
        }
    }
}
