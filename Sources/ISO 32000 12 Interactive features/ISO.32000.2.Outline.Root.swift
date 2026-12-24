import Geometry
import IEC
import IEC_61966
import IEC_61966_2_1
public import ISO_32000_3_Terms_and_definitions
import ISO_32000_8_Graphics

extension ISO.`32000`.`2`.Outline {

    public struct Root: Sendable {

        public var items: [Item]

        public init(items: [Item] = []) {
            self.items = items
        }
    }
}

extension ISO.`32000`.`2`.Outline.Root {

    public var count: Int {
        items.reduce(0) { $0 + $1.visibleDescendantCount }
    }

    public var isEmpty: Bool { items.isEmpty }
}

extension ISO.`32000`.`2`.Outline.Root: Swift.Equatable {}
extension ISO.`32000`.`2`.Outline.Root: Swift.Hashable {}
