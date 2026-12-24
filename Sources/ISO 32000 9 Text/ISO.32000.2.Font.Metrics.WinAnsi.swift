public import Byte
public import ISO_32000_3_Terms_and_definitions
import ISO_32000_8_Graphics
import ISO_32000_Annex_D

extension ISO.`32000`.`2`.Font.Metrics {

    public struct WinAnsi: Sendable {
        let metrics: ISO.`32000`.`2`.Font.Metrics
    }
}

extension ISO.`32000`.`2`.Font.Metrics.WinAnsi {

    public func width(of byte: Byte) -> ISO.`32000`.`2`.FontDesign.Width {
        metrics.width(of: byte)
    }

    public func width<Bytes: Swift::Collection>(of bytes: Bytes) -> ISO.`32000`.`2`.FontDesign.Width
    where Bytes.Element == Byte {
        metrics.width(of: bytes)
    }

    public func width<Bytes: Swift::Collection>(
        of bytes: Bytes,
        atSize fontSize: ISO.`32000`.`2`.UserSpace.Size<1>
    ) -> ISO.`32000`.`2`.UserSpace.Width where Bytes.Element == Byte {
        metrics.width(of: bytes, atSize: fontSize)
    }
}
