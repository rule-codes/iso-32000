public import Byte
public import Cardinal
public import ISO_32000_3_Terms_and_definitions
import ISO_32000_8_Graphics
import ISO_32000_Annex_D

extension Tagged: @retroactive AdditiveArithmetic
where Tag == ISO.`32000`.`9`.`8`.FontDesign, Underlying: AdditiveArithmetic {

    @inlinable
    public static var zero: Self { Self(_unchecked: Underlying.zero) }

    @inlinable
    public static func + (lhs: Self, rhs: Self) -> Self {
        Self(_unchecked: lhs.underlying + rhs.underlying)
    }

    @inlinable
    public static func - (lhs: Self, rhs: Self) -> Self {
        Self(_unchecked: lhs.underlying - rhs.underlying)
    }
}

extension ISO.`32000`.FontDesign.Width {

    @inlinable
    public func scaled(
        by fontSize: ISO.`32000`.UserSpace.Size<1>,
        unitsPerEm: Cardinal = 1000
    ) -> ISO.`32000`.UserSpace.Width {
        let scale = fontSize.length.underlying / Double(Int(clamping: unitsPerEm))
        return ISO.`32000`.UserSpace.Width.quantized(Double(self.underlying) * scale)
    }

    @available(*, deprecated, message: "takes unitsPerEm: Cardinal")
    @_disfavoredOverload
    @inlinable
    public func scaled(
        by fontSize: ISO.`32000`.UserSpace.Size<1>,
        unitsPerEm: some BinaryInteger = Int(1000)
    ) -> ISO.`32000`.UserSpace.Width {
        let scale = fontSize.length.underlying / Double(unitsPerEm)
        return ISO.`32000`.UserSpace.Width.quantized(Double(self.underlying) * scale)
    }
}

extension ISO.`32000`.FontDesign.Height {

    @inlinable
    public func scaled(
        by fontSize: ISO.`32000`.UserSpace.Size<1>,
        unitsPerEm: Cardinal = 1000
    ) -> ISO.`32000`.UserSpace.Height {
        let scale = fontSize.length.underlying / Double(Int(clamping: unitsPerEm))
        return ISO.`32000`.UserSpace.Height.quantized(Double(self.underlying) * scale)
    }

    @available(*, deprecated, message: "takes unitsPerEm: Cardinal")
    @_disfavoredOverload
    @inlinable
    public func scaled(
        by fontSize: ISO.`32000`.UserSpace.Size<1>,
        unitsPerEm: some BinaryInteger = Int(1000)
    ) -> ISO.`32000`.UserSpace.Height {
        let scale = fontSize.length.underlying / Double(unitsPerEm)
        return ISO.`32000`.UserSpace.Height.quantized(Double(self.underlying) * scale)
    }
}
