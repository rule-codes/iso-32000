import Byte
public import ISO_32000_3_Terms_and_definitions
import ISO_32000_7_Syntax
import ISO_32000_8_Graphics
import ISO_32000_Annex_D
import Ownership

extension ISO.`32000`.Font {

    public struct Courier: Sendable {
        private init() {}
    }
}

extension ISO.`32000`.Font.Courier {

    public static let regular = ISO.`32000`.Font(
        baseFontName: .courier,
        resourceName: .f9,
        metrics: .courier,
        pitch: .fixed,
        weight: .regular,
        style: .normal,
        family: .courier
    )

    public static let bold = ISO.`32000`.Font(
        baseFontName: .courierBold,
        resourceName: .f10,
        metrics: .courier,
        pitch: .fixed,
        weight: .bold,
        style: .normal,
        family: .courier
    )

    public static let oblique = ISO.`32000`.Font(
        baseFontName: .courierOblique,
        resourceName: .f11,
        metrics: .courier,
        pitch: .fixed,
        weight: .regular,
        style: .oblique,
        family: .courier
    )

    public static let boldOblique = ISO.`32000`.Font(
        baseFontName: .courierBoldOblique,
        resourceName: .f12,
        metrics: .courier,
        pitch: .fixed,
        weight: .bold,
        style: .oblique,
        family: .courier
    )
}

extension ISO.`32000`.Font.Courier: Swift.Equatable {}
extension ISO.`32000`.Font.Courier: Swift.Hashable {}
