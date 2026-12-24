public import ISO_14496_22
public import ISO_32000_3_Terms_and_definitions
import ISO_32000_7_Syntax

extension ISO.`32000`.`2`.Text.FontDescriptors.Descriptor {

    public struct BoundingBox: Sendable, Equatable {

        public let llx: Int

        public let lly: Int

        public let urx: Int

        public let ury: Int

        public init(llx: some BinaryInteger, lly: some BinaryInteger, urx: some BinaryInteger, ury: some BinaryInteger) {
            self.llx = Int(clamping: llx)
            self.lly = Int(clamping: lly)
            self.urx = Int(clamping: urx)
            self.ury = Int(clamping: ury)
        }
    }
}

extension ISO.`32000`.`2`.Text.FontDescriptors.Descriptor.BoundingBox: Swift.Hashable {}
