import Byte
import Cardinal
import IETF_RFC_3986
import ISO
import ISO_32000
import ISO_32000_12_Interactive_features
import ISO_32000_3_Terms_and_definitions
import ISO_32000_7_Syntax
import Ordinal
import Testing

@Suite
struct `ISO.32000.2.Form Tests` {

    typealias Form = ISO.`32000`.`2`.Form
    typealias Field = ISO.`32000`.`2`.Form.Field

    static let two = Ordinal(UInt(2))
    static let three = Ordinal(UInt(3))

    @Test
    func `The flag sets keep their bits`() {
        #expect(Field.Options(rawValue: 3).rawValue == 3)
        #expect(Field.Button.Options(rawValue: 5).rawValue == 5)
        #expect(Field.Choice.Options(rawValue: 6).rawValue == 6)
        #expect(Field.Text.Options(rawValue: 7).rawValue == 7)
        #expect(Field.Signature.Seed.Options(rawValue: 9).rawValue == 9)
        #expect(Form.SigOptions(rawValue: 1).rawValue == 1)
        #expect(Form.Submit.Options(rawValue: 2).rawValue == 2)
    }

    @Test
    func `A field keeps its names and references`() {
        let field = Field(
            parent: Self.two,
            kids: [4],
            partialName: "p",
            alternateName: "a",
            mappingName: "m",
            value: .text("v"),
            defaultValue: .name("d"),
            additionalActions: Self.three,
            content: .text(.init(maxLength: Cardinal(UInt(10)), defaultAppearance: "da", richText: "r", defaultStyle: "ds"))
        )
        #expect(field.parent == 2 && field.kids == [4] && field.additionalActions == 3)
        #expect(field.partialName == "p" && field.alternateName == "a" && field.mappingName == "m")
        #expect(field.value == .text("v") && field.defaultValue == .name("d"))
        let form = Form.AcroForm(
            fields: [1],
            needAppearances: true,
            calculationOrder: [2],
            defaultResources: Self.three,
            defaultAppearance: "da"
        )
        #expect(form.fields == [1] && form.needAppearances && form.calculationOrder == [2])
        #expect(form.defaultResources == 3 && form.defaultAppearance == "da")
    }

    @Test
    func `The field contents keep their parts`() {
        let text = Field.Text(maxLength: Cardinal(UInt(10)), richText: "r", defaultStyle: "s")
        #expect(text.maxLength == 10 && text.richText == "r" && text.defaultStyle == "s")
        let fit = Field.Button.Fit(proportional: false, horizontalAlignment: 0, verticalAlignment: 1, fitToBounds: true)
        #expect(!fit.proportional && fit.horizontalAlignment == 0)
        #expect(fit.verticalAlignment == 1 && fit.fitToBounds)
        let button = Field.Button(
            normalCaption: "n",
            rolloverCaption: "r",
            downCaption: "d",
            normalIcon: Self.two,
            rolloverIcon: Self.three,
            downIcon: Ordinal(UInt(4)),
            iconFit: fit,
            options: ["o"]
        )
        #expect(button.normalCaption == "n" && button.rolloverCaption == "r" && button.downCaption == "d")
        #expect(button.normalIcon == 2 && button.rolloverIcon == 3 && button.downIcon == 4)
        #expect(button.iconFit == fit && button.options == ["o"])
        let option = Field.Choice.Option(exportValue: "e")
        #expect(option.displayValue == "e")
        #expect(Field.Choice.Option(exportValue: "e", displayValue: "d").displayValue == "d")
        let choice = Field.Choice(options: [option], topIndex: Self.two, defaultAppearance: "da")
        #expect(choice.options == [option] && choice.topIndex == 2 && choice.defaultAppearance == "da")
    }

    @Test
    func `A signature field keeps its value, seed and lock`() throws {
        let url = try IETF.RFC.`3986`.URI("https://example.com/")
        let constraints = Field.Signature.Seed.CertConstraints(subject: ["s"], issuer: ["i"], oid: ["o"], url: url)
        #expect(constraints.subject == ["s"] && constraints.issuer == ["i"])
        #expect(constraints.oid == ["o"] && constraints.url == url)
        let seed = Field.Signature.Seed(
            filter: "f",
            subFilter: ["sf"],
            certConstraints: constraints,
            digestMethod: ["d"],
            reasons: ["r"],
            legalAttestation: ["l"],
            timeStampServer: "t"
        )
        #expect(seed.filter == "f" && seed.subFilter == ["sf"] && seed.digestMethod == ["d"])
        #expect(seed.reasons == ["r"] && seed.legalAttestation == ["l"] && seed.timeStampServer == "t")
        let lock = Field.Signature.Lock(action: .include, fields: ["a"])
        #expect(lock.action == .include && lock.fields == ["a"])
        let signature = Field.Signature(signatureValue: Self.two, seedValue: seed, lock: lock)
        #expect(signature.signatureValue == 2 && signature.seedValue == seed && signature.lock == lock)
        let submit = Form.Submit(url: url, fields: ["a"])
        #expect(submit.url == url && submit.fields == ["a"])
    }
}
