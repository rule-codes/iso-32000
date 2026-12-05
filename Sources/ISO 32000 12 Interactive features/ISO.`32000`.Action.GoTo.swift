public import ISO_32000_3_Terms_and_definitions
import IETF_RFC_3986

extension ISO.`32000`.Action {

    public struct GoTo: Sendable {

        public var destination: ISO.`32000`.Destination

        public var structureDestination: [String]?

        public init(destination: ISO.`32000`.Destination) {
            self.destination = destination
            self.structureDestination = nil
        }
    }
}
