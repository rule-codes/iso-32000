import Geometry
import IEC
import IEC_61966
import IEC_61966_2_1
public import ISO_32000_3_Terms_and_definitions
import ISO_32000_8_Graphics

extension ISO.`32000`.`2`.InteractiveFeatures.DocumentLevelNavigation {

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

extension ISO.`32000`.`2`.InteractiveFeatures.DocumentLevelNavigation.Collection: Swift.Equatable {}
extension ISO.`32000`.`2`.InteractiveFeatures.DocumentLevelNavigation.Collection: Swift.Hashable {}
