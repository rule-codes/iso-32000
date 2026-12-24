public import Binary
import Byte
import Geometry
public import ISO
public import ISO_32000
public import ISO_32000_7_Syntax
public import ISO_32000_8_Graphics
import ISO_32000_Annex_D
import ISO_9899
import Standard_Library_Extensions

extension ISO.`32000`.`2`.Content.Stream {

    public struct Builder: Sendable {

        public var data: [Byte] = []

        public var fontsUsed: Set<ISO.`32000`.`2`.Font> = []

        public var imagesUsed: Set<ISO.`32000`.`2`.Image> = []

        public var glyphsUsed: [ISO.`32000`.`2`.COS.Name: Set<UInt16>] = [:]

        public var currentFont: ISO.`32000`.`2`.Font?

        public init() {}
    }
}

extension ISO.`32000`.`2`.Content.Stream.Builder: Swift.Equatable {}
extension ISO.`32000`.`2`.Content.Stream.Builder: Swift.Hashable {}
