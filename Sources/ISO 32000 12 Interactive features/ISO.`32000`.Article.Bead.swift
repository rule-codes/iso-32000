public import Geometry
import ISO_32000_8_Graphics
public import ISO_32000_Shared

extension ISO.`32000`.Article {

    public struct Bead: Sendable {

        public var pageIndex: Int

        public var rect: ISO.`32000`.UserSpace.Rectangle

        public init(pageIndex: Int, rect: ISO.`32000`.UserSpace.Rectangle) {
            self.pageIndex = pageIndex
            self.rect = rect
        }
    }
}
