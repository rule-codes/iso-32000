import Geometry
import IEC_61966
public import ISO_32000_3_Terms_and_definitions
import ISO_32000_8_Graphics

extension ISO.`32000`.`12`.`3` {

    public struct Collection: Sendable {

        public var view: CollectionView

        public var initialDocument: String?

        public var sort: CollectionSort?

        public init(
            view: CollectionView = .details,
            initialDocument: String? = nil,
            sort: CollectionSort? = nil
        ) {
            self.view = view
            self.initialDocument = initialDocument
            self.sort = sort
        }
    }
}
