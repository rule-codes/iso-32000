import IETF_RFC_3986
public import ISO_32000_3_Terms_and_definitions

extension ISO.`32000`.`2`.Action {

    public struct GoTo: Sendable {

        public var destination: ISO.`32000`.`2`.Destination

        public var structureDestination: [String]?

        public init(destination: ISO.`32000`.`2`.Destination) {
            self.destination = destination
            self.structureDestination = nil
        }
    }
}

extension ISO.`32000`.`2`.Action.GoTo: Swift.Equatable {}
extension ISO.`32000`.`2`.Action.GoTo: Swift.Hashable {}
