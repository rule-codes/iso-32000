public import Byte
public import ISO_32000_3_Terms_and_definitions
import ISO_32000_7_Syntax
import ISO_32000_8_Graphics
import ISO_32000_Annex_D
import Ownership

extension ISO.`32000`.`2`.Font {

    public struct WinAnsi: Sendable {
        let font: ISO.`32000`.`2`.Font
    }
}

extension ISO.`32000`.`2`.Font.WinAnsi {

    public func width<Bytes: Swift::Collection>(
        of bytes: Bytes,
        atSize fontSize: ISO.`32000`.`2`.UserSpace.Size<1>
    ) -> ISO.`32000`.`2`.UserSpace.Width where Bytes.Element == Byte {
        font.metrics.winAnsi.width(of: bytes, atSize: fontSize)
    }
}

extension ISO.`32000`.`2`.Font.WinAnsi: Swift.Equatable {}
extension ISO.`32000`.`2`.Font.WinAnsi: Swift.Hashable {}
