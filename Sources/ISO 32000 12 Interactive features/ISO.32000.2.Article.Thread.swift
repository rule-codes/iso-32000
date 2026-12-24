import Geometry
public import ISO_32000_3_Terms_and_definitions
import ISO_32000_8_Graphics

extension ISO.`32000`.`2`.Article {

    public struct Thread: Sendable {

        public var beads: [Bead]

        public var info: Info?

        public init(beads: [Bead] = [], info: Info? = nil) {
            self.beads = beads
            self.info = info
        }
    }
}

extension ISO.`32000`.`2`.Article.Thread: Swift.Equatable {}
extension ISO.`32000`.`2`.Article.Thread: Swift.Hashable {}
