import Byte
public import ISO_32000_3_Terms_and_definitions

extension ISO.`32000`.`9`.`4` {

    public enum Displacement {}
}

extension ISO.`32000`.`9`.`4`.Displacement {

    public static func horizontal(
        glyphWidth: Double,
        adjustment: Double = 0,
        fontSize: Double,
        characterSpacing: Double,
        wordSpacing: Double,
        horizontalScaling: Double,
        spacing: Spacing
    ) -> Double {
        let th = horizontalScaling / 100.0
        let tw = spacing == .applied ? wordSpacing : 0
        return ((glyphWidth - adjustment / 1000.0) * fontSize + characterSpacing + tw) * th
    }

    @available(*, deprecated, message: "takes spacing: .applied or .omitted")
    @_disfavoredOverload
    public static func horizontal(
        glyphWidth: Double,
        adjustment: Double = 0,
        fontSize: Double,
        characterSpacing: Double,
        wordSpacing: Double,
        horizontalScaling: Double,
        isSpace: Bool
    ) -> Double {
        let th = horizontalScaling / 100.0
        let tw = isSpace ? wordSpacing : 0
        return ((glyphWidth - adjustment / 1000.0) * fontSize + characterSpacing + tw) * th
    }

    public static func vertical(
        glyphHeight: Double,
        adjustment: Double = 0,
        fontSize: Double,
        characterSpacing: Double,
        wordSpacing: Double,
        spacing: Spacing
    ) -> Double {
        let tw = spacing == .applied ? wordSpacing : 0
        return (glyphHeight - adjustment / 1000.0) * fontSize + characterSpacing + tw
    }

    @available(*, deprecated, message: "takes spacing: .applied or .omitted")
    @_disfavoredOverload
    public static func vertical(
        glyphHeight: Double,
        adjustment: Double = 0,
        fontSize: Double,
        characterSpacing: Double,
        wordSpacing: Double,
        isSpace: Bool
    ) -> Double {
        let tw = isSpace ? wordSpacing : 0
        return (glyphHeight - adjustment / 1000.0) * fontSize + characterSpacing + tw
    }
}
