public import Byte
public import ISO_14496_22
public import ISO_32000_3_Terms_and_definitions
public import ISO_32000_7_Syntax
public import ISO_32000_Annex_D
import Ownership

extension ISO.`32000`.`2`.Font {

    public struct Embedded: Sendable {

        public let fontFile: ISO.`14496-22`.FontFile

        public let data: [Byte]

        public let postScriptName: String

        public let metrics: ISO.`32000`.`2`.Font.Metrics

        public let isMonospaced: Bool

        public init(data: [Byte]) throws(ISO.`14496-22`.FontFile.ParsingError) {
            let fontFile = try ISO.`14496-22`.FontFile(data: data)

            self.fontFile = fontFile
            self.data = data
            self.postScriptName = fontFile.postScriptName
            self.isMonospaced = fontFile.post.isFixedPitch
            self.metrics = ISO.`32000`.`2`.Font.Metrics(fontFile: fontFile)
        }

    }
}

extension ISO.`32000`.`2`.Font.Embedded {

    public func descriptor(fontName: ISO.`32000`.`2`.COS.Name) -> ISO.`32000`.`2`.Text.FontDescriptors.Descriptor {
        ISO.`32000`.`2`.Text.FontDescriptors.Descriptor(fontFile: fontFile, fontName: fontName)
    }

    public func subsetted(for characters: Set<Character>) throws(SubsettingError) -> Self {
        let subsetter = ISO.`14496-22`.FontSubsetter(fontFile: fontFile)
        let subsetData: [Byte]
        do throws(ISO.`14496-22`.FontSubsetter.SubsetError) {
            subsetData = try subsetter.subset(characters: characters)
        } catch {
            throw .subset(error)
        }

        do throws(ISO.`14496-22`.FontFile.ParsingError) {
            return try Self(data: subsetData)
        } catch {
            throw .parsing(error)
        }
    }
}

extension ISO.`32000`.`2`.Font.Embedded {

    public func glyph(of scalar: Unicode.Scalar) -> UInt16? {
        guard let glyph = fontFile.cmap.glyphIndex(for: scalar.value), glyph != 0 else { return nil }
        return glyph
    }

    public func glyphCodes(of text: String) throws(ISO.`32000`.`2`.Unencodable) -> [Byte] {
        var codes: [Byte] = []
        var missing: [Unicode.Scalar] = []
        var units = text.utf8.makeIterator()
        var decoder = UTF8()
        decoding: while true {
            let scalar: Unicode.Scalar
            switch decoder.decode(&units) {
            case .scalarValue(let value): scalar = value
            case .emptyInput: break decoding
            case .error: scalar = "\u{FFFD}"
            }
            if let glyph = glyph(of: scalar) {
                codes.append(Byte(UInt8(truncatingIfNeeded: glyph >> 8)))
                codes.append(Byte(UInt8(truncatingIfNeeded: glyph)))
            } else if !missing.contains(scalar) {
                missing.append(scalar)
            }
        }
        guard missing.isEmpty else { throw ISO.`32000`.`2`.Unencodable(missing) }
        return codes
    }
}
