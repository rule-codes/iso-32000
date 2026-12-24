public import Geometry
public import ISO_32000_3_Terms_and_definitions
import ISO_32000_8_Graphics
public import Ordinal

extension ISO.`32000`.`2`.Article {

    public struct Bead: Sendable {

        public var pageIndex: Int

        public var rect: ISO.`32000`.`2`.UserSpace.Rectangle

        public init(pageIndex: Ordinal, rect: ISO.`32000`.`2`.UserSpace.Rectangle) {
            self.pageIndex = Int(bitPattern: pageIndex)
            self.rect = rect
        }
    }
}

extension ISO.`32000`.`2`.Article.Bead: Swift.Equatable {}
extension ISO.`32000`.`2`.Article.Bead: Swift.Hashable {}
