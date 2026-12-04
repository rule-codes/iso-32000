public import Byte
public import ISO_14496_22
public import ISO_32000_3_Terms_and_definitions
public import ISO_32000_7_Syntax
import ISO_32000_8_Graphics
public import ISO_32000_Annex_D
public import Ownership

extension ISO.`32000`.`9`.`6` {

    public struct Font: Sendable {

        private let _storage: Ownership.Immutable<Storage>

        public init(
            baseFontName: ISO.`32000`.`7`.`3`.COS.Name,
            resourceName: ISO.`32000`.`7`.`3`.COS.Name,
            metrics: ISO.`32000`.`9`.`8`.Metrics,
            pitch: Pitch,
            weight: Weight,
            style: Style,
            family: Family,
            embeddedSource: Embedded? = nil
        ) {
            self._storage = Ownership.Immutable(
                Storage(
                    baseFontName: baseFontName,
                    resourceName: resourceName,
                    metrics: metrics,
                    isMonospaced: pitch == .fixed,
                    weight: weight,
                    style: style,
                    family: family,
                    embeddedSource: embeddedSource
                )
            )
        }

        @available(*, deprecated, message: "takes pitch: .fixed or .variable")
        @_disfavoredOverload
        public init(
            baseFontName: ISO.`32000`.`7`.`3`.COS.Name,
            resourceName: ISO.`32000`.`7`.`3`.COS.Name,
            metrics: ISO.`32000`.`9`.`8`.Metrics,
            isMonospaced: Bool,
            weight: Weight,
            style: Style,
            family: Family,
            embeddedSource: Embedded? = nil
        ) {
            self._storage = Ownership.Immutable(
                Storage(
                    baseFontName: baseFontName,
                    resourceName: resourceName,
                    metrics: metrics,
                    isMonospaced: isMonospaced,
                    weight: weight,
                    style: style,
                    family: family,
                    embeddedSource: embeddedSource
                )
            )
        }
    }
}

extension ISO.`32000`.`9`.`6`.Font {

    public init(
        embedded: ISO.`32000`.`9`.`6`.Embedded,
        resourceName: ISO.`32000`.`7`.`3`.COS.Name,
        weight: Weight = .regular,
        style: Style = .normal
    ) throws(ISO.`32000`.`7`.`3`.COS.Name.Error) {

        let sanitizedName = ISO.`32000`.`9`.`6`.sanitizePostScriptName(embedded.postScriptName)

        self.init(
            baseFontName: try ISO.`32000`.`7`.`3`.COS.Name(sanitizedName),
            resourceName: resourceName,
            metrics: embedded.metrics,
            pitch: embedded.isMonospaced ? .fixed : .variable,
            weight: weight,
            style: style,
            family: .custom,
            embeddedSource: embedded
        )
    }

    public init(
        data: [Byte],
        resourceName: ISO.`32000`.`7`.`3`.COS.Name,
        weight: Weight = .regular,
        style: Style = .normal
    ) throws(DataError) {
        let embedded: ISO.`32000`.`9`.`6`.Embedded
        do throws(ISO.`14496`.`22`.FontFile.ParsingError) {
            embedded = try ISO.`32000`.`9`.`6`.Embedded(data: data)
        } catch {
            throw .parsing(error)
        }
        do throws(ISO.`32000`.`7`.`3`.COS.Name.Error) {
            try self.init(
                embedded: embedded,
                resourceName: resourceName,
                weight: weight,
                style: style
            )
        } catch {
            throw .name(error)
        }
    }
}

extension ISO.`32000`.`9`.`6`.Font {
    public var baseFontName: ISO.`32000`.`7`.`3`.COS.Name { _storage.value.baseFontName }
    public var resourceName: ISO.`32000`.`7`.`3`.COS.Name { _storage.value.resourceName }
    public var metrics: ISO.`32000`.`9`.`8`.Metrics { _storage.value.metrics }
    public var isMonospaced: Bool { _storage.value.isMonospaced }
    public var weight: Weight { _storage.value.weight }
    public var style: Style { _storage.value.style }
    public var family: Family { _storage.value.family }
    public var embeddedSource: ISO.`32000`.`9`.`6`.Embedded? { _storage.value.embeddedSource }
    public var isEmbedded: Bool { embeddedSource != nil }
}

extension ISO.`32000`.`9`.`6`.Font: Hashable {
    public static func == (lhs: Self, rhs: Self) -> Bool {
        lhs.baseFontName == rhs.baseFontName
    }

    public func hash(into hasher: inout Hasher) {
        hasher.combine(baseFontName)
    }
}

extension ISO.`32000`.`9`.`6`.Font {

    public static var helvetica: Self { Helvetica.regular }

    public static var times: Self { Times.regular }

    public static var courier: Self { Courier.regular }

    public static var symbol: Self { Symbol.regular }

    public static var zapfDingbats: Self { ZapfDingbats.regular }
}

extension ISO.`32000`.`9`.`6`.Font {

    public static let standard14: [ISO.`32000`.`9`.`6`.Font] = [
        Helvetica.regular,
        Helvetica.bold,
        Helvetica.oblique,
        Helvetica.boldOblique,
        Times.regular,
        Times.bold,
        Times.italic,
        Times.boldItalic,
        Courier.regular,
        Courier.bold,
        Courier.oblique,
        Courier.boldOblique,
        Symbol.regular,
        ZapfDingbats.regular,
    ]
}

extension ISO.`32000`.`9`.`6`.Font {

    public func width(
        of text: String,
        atSize fontSize: ISO.`32000`.UserSpace.Size<1>
    ) throws(ISO.`32000`.Unencodable) -> ISO.`32000`.UserSpace.Width {
        try metrics.width(of: text, atSize: fontSize)
    }

    public var winAnsi: WinAnsi { WinAnsi(font: self) }
}

extension ISO.`32000`.`9`.`6`.Font {

    public static func find(
        family: Family,
        weight: Weight = .regular,
        style: Style = .normal
    ) -> ISO.`32000`.`9`.`6`.Font? {
        standard14.first { font in
            font.family == family && font.weight == weight && font.style == style
        }
    }

    public var bold: ISO.`32000`.`9`.`6`.Font {
        if weight == .bold { return self }
        return Self.find(family: family, weight: .bold, style: style) ?? self
    }

    public var italic: ISO.`32000`.`9`.`6`.Font {
        if style == .italic || style == .oblique { return self }
        let targetStyle: Style = (family == .times) ? .italic : .oblique
        return Self.find(family: family, weight: weight, style: targetStyle) ?? self
    }

    public var regular: ISO.`32000`.`9`.`6`.Font {
        Self.find(family: family, weight: .regular, style: .normal) ?? self
    }
}
