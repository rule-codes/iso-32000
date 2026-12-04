import Byte
public import Cardinal
public import ISO_32000_3_Terms_and_definitions
import ISO_32000_7_Syntax

extension ISO.`32000`.Signature {

    public struct LegalAttestation: Sendable, Hashable {

        public var javaScriptActions: Int?

        public var launchActions: Int?

        public var uriActions: Int?

        public var movieActions: Int?

        public var soundActions: Int?

        public var hideAnnotationActions: Int?

        public var goToRemoteActions: Int?

        public var alternateImages: Int?

        public var externalStreams: Int?

        public var trueTypeFonts: Int?

        public var externalRefXobjects: Int?

        public var externalOPIdicts: Int?

        public var nonEmbeddedFonts: Int?

        public var devDepGS_OP: Int?

        public var devDepGS_HT: Int?

        public var devDepGS_TR: Int?

        public var devDepGS_UCR: Int?

        public var devDepGS_BG: Int?

        public var devDepGS_FL: Int?

        public var annotations: Int?

        public var optionalContent: Bool?

        public var attestation: String?

        public init(
            javaScriptActions: Cardinal? = nil,
            launchActions: Cardinal? = nil,
            uriActions: Cardinal? = nil,
            movieActions: Cardinal? = nil,
            soundActions: Cardinal? = nil,
            hideAnnotationActions: Cardinal? = nil,
            goToRemoteActions: Cardinal? = nil,
            alternateImages: Cardinal? = nil,
            externalStreams: Cardinal? = nil,
            trueTypeFonts: Cardinal? = nil,
            externalRefXobjects: Cardinal? = nil,
            externalOPIdicts: Cardinal? = nil,
            nonEmbeddedFonts: Cardinal? = nil,
            devDepGS_OP: Cardinal? = nil,
            devDepGS_HT: Cardinal? = nil,
            devDepGS_TR: Cardinal? = nil,
            devDepGS_UCR: Cardinal? = nil,
            devDepGS_BG: Cardinal? = nil,
            devDepGS_FL: Cardinal? = nil,
            annotations: Cardinal? = nil,
            optionalContent: Bool? = nil,
            attestation: String? = nil
        ) {
            self.javaScriptActions = javaScriptActions.map { Int(clamping: $0) }
            self.launchActions = launchActions.map { Int(clamping: $0) }
            self.uriActions = uriActions.map { Int(clamping: $0) }
            self.movieActions = movieActions.map { Int(clamping: $0) }
            self.soundActions = soundActions.map { Int(clamping: $0) }
            self.hideAnnotationActions = hideAnnotationActions.map { Int(clamping: $0) }
            self.goToRemoteActions = goToRemoteActions.map { Int(clamping: $0) }
            self.alternateImages = alternateImages.map { Int(clamping: $0) }
            self.externalStreams = externalStreams.map { Int(clamping: $0) }
            self.trueTypeFonts = trueTypeFonts.map { Int(clamping: $0) }
            self.externalRefXobjects = externalRefXobjects.map { Int(clamping: $0) }
            self.externalOPIdicts = externalOPIdicts.map { Int(clamping: $0) }
            self.nonEmbeddedFonts = nonEmbeddedFonts.map { Int(clamping: $0) }
            self.devDepGS_OP = devDepGS_OP.map { Int(clamping: $0) }
            self.devDepGS_HT = devDepGS_HT.map { Int(clamping: $0) }
            self.devDepGS_TR = devDepGS_TR.map { Int(clamping: $0) }
            self.devDepGS_UCR = devDepGS_UCR.map { Int(clamping: $0) }
            self.devDepGS_BG = devDepGS_BG.map { Int(clamping: $0) }
            self.devDepGS_FL = devDepGS_FL.map { Int(clamping: $0) }
            self.annotations = annotations.map { Int(clamping: $0) }
            self.optionalContent = optionalContent
            self.attestation = attestation
        }

        @available(
            *,
            deprecated,
            message:
                "takes javaScriptActions: Cardinal, launchActions: Cardinal, uriActions: Cardinal, movieActions: Cardinal, soundActions: Cardinal, hideAnnotationActions: Cardinal, goToRemoteActions: Cardinal, alternateImages: Cardinal, externalStreams: Cardinal, trueTypeFonts: Cardinal, externalRefXobjects: Cardinal, externalOPIdicts: Cardinal, nonEmbeddedFonts: Cardinal, devDepGS_OP: Cardinal, devDepGS_HT: Cardinal, devDepGS_TR: Cardinal, devDepGS_UCR: Cardinal, devDepGS_BG: Cardinal, devDepGS_FL: Cardinal, annotations: Cardinal"
        )
        @_disfavoredOverload
        public init(
            javaScriptActions: (some BinaryInteger)? = Int?.none,
            launchActions: (some BinaryInteger)? = Int?.none,
            uriActions: (some BinaryInteger)? = Int?.none,
            movieActions: (some BinaryInteger)? = Int?.none,
            soundActions: (some BinaryInteger)? = Int?.none,
            hideAnnotationActions: (some BinaryInteger)? = Int?.none,
            goToRemoteActions: (some BinaryInteger)? = Int?.none,
            alternateImages: (some BinaryInteger)? = Int?.none,
            externalStreams: (some BinaryInteger)? = Int?.none,
            trueTypeFonts: (some BinaryInteger)? = Int?.none,
            externalRefXobjects: (some BinaryInteger)? = Int?.none,
            externalOPIdicts: (some BinaryInteger)? = Int?.none,
            nonEmbeddedFonts: (some BinaryInteger)? = Int?.none,
            devDepGS_OP: (some BinaryInteger)? = Int?.none,
            devDepGS_HT: (some BinaryInteger)? = Int?.none,
            devDepGS_TR: (some BinaryInteger)? = Int?.none,
            devDepGS_UCR: (some BinaryInteger)? = Int?.none,
            devDepGS_BG: (some BinaryInteger)? = Int?.none,
            devDepGS_FL: (some BinaryInteger)? = Int?.none,
            annotations: (some BinaryInteger)? = Int?.none,
            optionalContent: Bool? = nil,
            attestation: String? = nil
        ) {
            self.javaScriptActions = javaScriptActions.map { Int(clamping: $0) }
            self.launchActions = launchActions.map { Int(clamping: $0) }
            self.uriActions = uriActions.map { Int(clamping: $0) }
            self.movieActions = movieActions.map { Int(clamping: $0) }
            self.soundActions = soundActions.map { Int(clamping: $0) }
            self.hideAnnotationActions = hideAnnotationActions.map { Int(clamping: $0) }
            self.goToRemoteActions = goToRemoteActions.map { Int(clamping: $0) }
            self.alternateImages = alternateImages.map { Int(clamping: $0) }
            self.externalStreams = externalStreams.map { Int(clamping: $0) }
            self.trueTypeFonts = trueTypeFonts.map { Int(clamping: $0) }
            self.externalRefXobjects = externalRefXobjects.map { Int(clamping: $0) }
            self.externalOPIdicts = externalOPIdicts.map { Int(clamping: $0) }
            self.nonEmbeddedFonts = nonEmbeddedFonts.map { Int(clamping: $0) }
            self.devDepGS_OP = devDepGS_OP.map { Int(clamping: $0) }
            self.devDepGS_HT = devDepGS_HT.map { Int(clamping: $0) }
            self.devDepGS_TR = devDepGS_TR.map { Int(clamping: $0) }
            self.devDepGS_UCR = devDepGS_UCR.map { Int(clamping: $0) }
            self.devDepGS_BG = devDepGS_BG.map { Int(clamping: $0) }
            self.devDepGS_FL = devDepGS_FL.map { Int(clamping: $0) }
            self.annotations = annotations.map { Int(clamping: $0) }
            self.optionalContent = optionalContent
            self.attestation = attestation
        }
    }
}
