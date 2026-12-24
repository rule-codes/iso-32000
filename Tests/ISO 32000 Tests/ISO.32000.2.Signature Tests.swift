import Byte
import Cardinal
import ISO
import ISO_32000
import ISO_32000_12_Interactive_features
import ISO_32000_3_Terms_and_definitions
import ISO_32000_7_Syntax
import Ordinal
import Testing

@Suite
struct `ISO.32000.2.Signature Tests` {

    typealias Signature = ISO.`32000`.`2`.Signature

    static func count(_ value: UInt) -> Cardinal { Cardinal(value) }

    @Test
    func `A signature dictionary keeps its entries`() {
        let range = Signature.Dictionary.ByteRangePair(offset: Ordinal(UInt(1)), length: Self.count(2))
        #expect(range.offset == 1 && range.length == 2)
        let changes = Signature.Dictionary.Changes(
            pagesAltered: Self.count(1),
            fieldsAltered: Self.count(2),
            fieldsFilled: Self.count(3)
        )
        #expect(changes.pagesAltered == 1 && changes.fieldsAltered == 2 && changes.fieldsFilled == 3)
        let reference = Signature.Reference(
            transformMethod: .fieldMDP,
            transformParams: .fieldMDP(.init(action: .include, fields: ["a"])),
            data: Ordinal(UInt(7)),
            digestMethod: .sha256
        )
        #expect(reference.data == 7 && reference.transformMethod == .fieldMDP && reference.digestMethod == .sha256)
        let dictionary = Signature.Dictionary(
            filter: "f",
            contents: [Byte(bitPattern: 1)],
            byteRange: [range],
            reference: [reference],
            changes: changes,
            name: "n",
            location: "l",
            reason: "r",
            contactInfo: "c",
            handlerVersion: Self.count(4),
            formatVersion: Self.count(5),
            propBuild: Ordinal(UInt(6)),
            propAuthTime: Self.count(8),
            propAuthType: .pin
        )
        #expect(dictionary.filter == "f" && dictionary.contents == [Byte(bitPattern: 1)])
        #expect(dictionary.byteRange == [range] && dictionary.reference == [reference])
        #expect(dictionary.changes == changes && dictionary.name == "n" && dictionary.location == "l")
        #expect(dictionary.reason == "r" && dictionary.contactInfo == "c")
        #expect(dictionary.handlerVersion == 4 && dictionary.formatVersion == 5)
        #expect(dictionary.propBuild == 6 && dictionary.propAuthTime == 8 && dictionary.propAuthType == .pin)
    }

    @Test
    func `A legal attestation keeps each count under its own name`() {
        let attestation = Signature.LegalAttestation(
            javaScriptActions: Self.count(1),
            launchActions: Self.count(2),
            uriActions: Self.count(3),
            movieActions: Self.count(4),
            soundActions: Self.count(5),
            hideAnnotationActions: Self.count(6),
            goToRemoteActions: Self.count(7),
            alternateImages: Self.count(8),
            externalStreams: Self.count(9),
            trueTypeFonts: Self.count(10),
            externalRefXobjects: Self.count(11),
            externalOPIdicts: Self.count(12),
            nonEmbeddedFonts: Self.count(13),
            devDepGS_OP: Self.count(14),
            devDepGS_HT: Self.count(15),
            devDepGS_TR: Self.count(16),
            devDepGS_UCR: Self.count(17),
            devDepGS_BG: Self.count(18),
            devDepGS_FL: Self.count(19),
            annotations: Self.count(20),
            optionalContent: true,
            attestation: "a"
        )
        #expect(
            [
                attestation.javaScriptActions, attestation.launchActions, attestation.uriActions,
                attestation.movieActions, attestation.soundActions, attestation.hideAnnotationActions,
                attestation.goToRemoteActions, attestation.alternateImages, attestation.externalStreams,
                attestation.trueTypeFonts, attestation.externalRefXobjects, attestation.externalOPIdicts,
                attestation.nonEmbeddedFonts, attestation.devDepGS_OP, attestation.devDepGS_HT,
                attestation.devDepGS_TR, attestation.devDepGS_UCR, attestation.devDepGS_BG,
                attestation.devDepGS_FL, attestation.annotations,
            ] == Array(1...20)
        )
        #expect(attestation.optionalContent == true && attestation.attestation == "a")
    }

    @Test
    func `The permissions and the security store keep their references`() {
        let permissions = Signature.Permissions(docMDP: Ordinal(UInt(1)), ur3: Ordinal(UInt(2)))
        #expect(permissions.docMDP == 1 && permissions.ur3 == 2)
        let info = Signature.VRI(cert: [1], crl: [2], ocsp: [3], timestamp: Ordinal(UInt(4)))
        #expect(info.cert == [1] && info.crl == [2] && info.ocsp == [3] && info.timestamp == 4)
        let store = Signature.DSS(vri: ["a": info], certs: [5], ocsps: [6], crls: [7])
        #expect(store.vri == ["a": info] && store.certs == [5] && store.ocsps == [6] && store.crls == [7])
    }
}
