public import Byte
public import ISO_14496_22
public import ISO_32000_7_Syntax
public import ISO_32000_3_Terms_and_definitions
import Ownership

extension ISO.`32000`.`9`.`6` {

    public struct Embedded: Sendable {

        public let fontFile: ISO.`14496`.`22`.FontFile

        public let data: [Byte]

        public let postScriptName: String

        public let metrics: ISO.`32000`.`9`.`8`.Metrics

        public let isMonospaced: Bool

        public init(data: [Byte]) throws(ISO.`14496`.`22`.FontFile.ParsingError) {
            let fontFile = try ISO.`14496`.`22`.FontFile(data: data)

            self.fontFile = fontFile
            self.data = data
            self.postScriptName = fontFile.postScriptName
            self.isMonospaced = fontFile.post.isFixedPitch
            self.metrics = ISO.`32000`.`9`.`8`.Metrics(fontFile: fontFile)
        }

    }
}

extension ISO.`32000`.`9`.`6`.Embedded {

    public func descriptor(fontName: ISO.`32000`.`7`.`3`.COS.Name) -> ISO.`32000`.`9`.`8`.Descriptor {
        ISO.`32000`.`9`.`8`.Descriptor(fontFile: fontFile, fontName: fontName)
    }

    public func subsetted(for characters: Set<Character>) throws(SubsettingError) -> Self {
        let subsetter = ISO.`14496`.`22`.FontSubsetter(fontFile: fontFile)
        let subsetData: [Byte]
        do throws(ISO.`14496`.`22`.FontSubsetter.SubsetError) {
            subsetData = try subsetter.subset(characters: characters)
        } catch {
            throw .subset(error)
        }

        do throws(ISO.`14496`.`22`.FontFile.ParsingError) {
            return try Self(data: subsetData)
        } catch {
            throw .parsing(error)
        }
    }
}
