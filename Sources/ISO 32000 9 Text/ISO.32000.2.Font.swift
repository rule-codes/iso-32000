public import Byte
public import ISO_14496_22
public import ISO_32000_3_Terms_and_definitions
public import ISO_32000_7_Syntax
import ISO_32000_8_Graphics
public import ISO_32000_Annex_D
public import Ownership

extension ISO.`32000`.`2` {

    public struct Font: Sendable {

        private let _storage: Ownership.Immutable<Storage>

        public init(
            baseFontName: ISO.`32000`.`2`.COS.Name,
            resourceName: ISO.`32000`.`2`.COS.Name,
            metrics: ISO.`32000`.`2`.Font.Metrics,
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
    }
}

extension ISO.`32000`.`2`.Font {

    public init(
        embedded: ISO.`32000`.`2`.Font.Embedded,
        resourceName: ISO.`32000`.`2`.COS.Name,
        weight: Weight = .regular,
        style: Style = .normal
    ) throws(ISO.`32000`.`2`.COS.Name.Error) {

        let sanitizedName = ISO.`32000`.`2`.Text.SimpleFonts.sanitizePostScriptName(embedded.postScriptName)

        self.init(
            baseFontName: try ISO.`32000`.`2`.COS.Name(sanitizedName),
            resourceName: resourceName,
            metrics: embedded.metrics,
            pitch: embedded.isMonospaced ? .fixed : .varied,
            weight: weight,
            style: style,
            family: .custom,
            embeddedSource: embedded
        )
    }

    public init(
        data: [Byte],
        resourceName: ISO.`32000`.`2`.COS.Name,
        weight: Weight = .regular,
        style: Style = .normal
    ) throws(DataError) {
        let embedded: ISO.`32000`.`2`.Font.Embedded
        do throws(ISO.`14496-22`.FontFile.ParsingError) {
            embedded = try ISO.`32000`.`2`.Font.Embedded(data: data)
        } catch {
            throw .parsing(error)
        }
        do throws(ISO.`32000`.`2`.COS.Name.Error) {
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

extension ISO.`32000`.`2`.Font {
    public var baseFontName: ISO.`32000`.`2`.COS.Name { _storage.value.baseFontName }
    public var resourceName: ISO.`32000`.`2`.COS.Name { _storage.value.resourceName }
    public var metrics: ISO.`32000`.`2`.Font.Metrics { _storage.value.metrics }
    public var isMonospaced: Bool { _storage.value.isMonospaced }
    public var weight: Weight { _storage.value.weight }
    public var style: Style { _storage.value.style }
    public var family: Family { _storage.value.family }
    public var embeddedSource: ISO.`32000`.`2`.Font.Embedded? { _storage.value.embeddedSource }
    public var isEmbedded: Bool { embeddedSource != nil }
}

extension ISO.`32000`.`2`.Font: Hashable {
    public static func == (lhs: Self, rhs: Self) -> Bool {
        lhs.baseFontName == rhs.baseFontName
    }

    public func hash(into hasher: inout Hasher) {
        hasher.combine(baseFontName)
    }
}

extension ISO.`32000`.`2`.Font {

    public static var helvetica: Self { Helvetica.regular }

    public static var times: Self { Times.regular }

    public static var courier: Self { Courier.regular }

    public static var symbol: Self { Symbol.regular }

    public static var zapfDingbats: Self { ZapfDingbats.regular }
}

extension ISO.`32000`.`2`.Font {

    public static let standard14: [ISO.`32000`.`2`.Font] = [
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

extension ISO.`32000`.`2`.Font {

    public func width(
        of text: String,
        atSize fontSize: ISO.`32000`.`2`.UserSpace.Size<1>
    ) throws(ISO.`32000`.`2`.Unencodable) -> ISO.`32000`.`2`.UserSpace.Width {
        try metrics.width(of: text, atSize: fontSize)
    }

    public var winAnsi: WinAnsi { WinAnsi(font: self) }
}
