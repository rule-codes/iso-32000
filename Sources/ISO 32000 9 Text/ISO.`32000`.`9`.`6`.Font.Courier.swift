import Byte
import ISO_32000_7_Syntax
import ISO_32000_8_Graphics
import ISO_32000_Annex_D
public import ISO_32000_Shared
import Ownership

extension ISO.`32000`.`9`.`6`.Font {

    public struct Courier: Sendable {
        private init() {}
    }
}

extension ISO.`32000`.`9`.`6`.Font.Courier {

    public static let regular = ISO.`32000`.`9`.`6`.Font(
        baseFontName: .courier,
        resourceName: .f9,
        metrics: .courier,
        isMonospaced: true,
        weight: .regular,
        style: .normal,
        family: .courier
    )

    public static let bold = ISO.`32000`.`9`.`6`.Font(
        baseFontName: .courierBold,
        resourceName: .f10,
        metrics: .courier,
        isMonospaced: true,
        weight: .bold,
        style: .normal,
        family: .courier
    )

    public static let oblique = ISO.`32000`.`9`.`6`.Font(
        baseFontName: .courierOblique,
        resourceName: .f11,
        metrics: .courier,
        isMonospaced: true,
        weight: .regular,
        style: .oblique,
        family: .courier
    )

    public static let boldOblique = ISO.`32000`.`9`.`6`.Font(
        baseFontName: .courierBoldOblique,
        resourceName: .f12,
        metrics: .courier,
        isMonospaced: true,
        weight: .bold,
        style: .oblique,
        family: .courier
    )
}
