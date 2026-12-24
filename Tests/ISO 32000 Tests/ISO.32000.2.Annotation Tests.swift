import Byte
import Cardinal
import Geometry
import ISO
import ISO_32000
import ISO_32000_12_Interactive_features
import ISO_32000_3_Terms_and_definitions
import ISO_32000_7_Syntax
import Ordinal
import Testing

@Suite
struct `ISO.32000.2.Annotation Tests` {

    typealias Annotation = ISO.`32000`.`2`.Annotation

    static let two = Ordinal(UInt(2))

    @Test
    func `The markup subtypes are those of table 171`() {
        #expect(!Annotation.Subtype.link.isMarkup && !Annotation.Subtype.widget.isMarkup)
        #expect(Annotation.Subtype.text.isMarkup && Annotation.Subtype.redact.isMarkup)
        #expect(Annotation.Subtype.allCases.filter(\.isTextMarkup) == [.highlight, .underline, .squiggly, .strikeOut])
    }

    @Test
    func `A state belongs to its model and spells its name`() {
        let states: [Annotation.State] = [.marked, .unmarked, .accepted, .rejected, .cancelled, .completed, .none]
        #expect(
            states.map(\.rawValue)
                == ["Marked", "Unmarked", "Accepted", "Rejected", "Cancelled", "Completed", "None"]
        )
        #expect(states.map(\.stateModel) == [.marked, .marked, .review, .review, .review, .review, .review])
    }

    @Test
    func `The annotations that mark a place keep their parts`() {
        #expect(Annotation.Attachment(iconName: .pushPin).iconName == .pushPin)
        let differences = Annotation.Shape.RectangleDifferences(left: 1, top: 2, right: 3, bottom: 4)
        #expect(differences.left == 1 && differences.top == 2)
        #expect(differences.right == 3 && differences.bottom == 4)
        let caret = Annotation.Caret(rectangleDifferences: differences, symbol: .none)
        #expect(caret.rectangleDifferences == differences)
        #expect(Annotation.Ink(inkList: [[1, 2]]).inkList == [[1, 2]])
        #expect(Annotation.Popup(isOpen: true).isOpen)
        let shape = Annotation.Shape(kind: .square, rectangleDifferences: differences)
        #expect(shape.kind == .square && shape.rectangleDifferences == differences)
        let stamp = Annotation.Stamp(iconName: .expired)
        #expect(stamp.iconName == .expired)
        #expect(Annotation.Text.Markup(kind: .underline, quadPoints: []).kind == .underline)
    }

    @Test
    func `A line, a polygon and a redaction keep their geometry`() {
        let line = Annotation.Line(
            startX: 1,
            startY: 2,
            endX: 3,
            endY: 4,
            leaderLineLength: 5,
            leaderLineExtension: 6,
            leaderLineOffset: 7,
            hasCaption: true,
            captionOffsetX: 8,
            captionOffsetY: 9
        )
        #expect([line.startX, line.startY, line.endX, line.endY] == [1, 2, 3, 4])
        #expect([line.leaderLineLength, line.leaderLineExtension, line.leaderLineOffset] == [5, 6, 7])
        #expect([line.captionOffsetX, line.captionOffsetY] == [8, 9])
        #expect(line.hasCaption)
        let poly = Annotation.Poly(kind: .polygon, vertices: [1, 2, 3, 4])
        #expect(poly.vertices == [1, 2, 3, 4])
        let redaction = Annotation.Redaction(overlayText: "x", repeatText: true)
        #expect(redaction.overlayText == "x" && redaction.repeatText)
        let free = Annotation.Text.Free(defaultAppearance: "da", calloutLine: [1, 2])
        #expect(free.defaultAppearance == "da" && free.calloutLine == [1, 2])
    }

    @Test
    func `A link and a widget keep what they lead to`() {
        let link = Annotation.Link(target: .destination(.fit(page: 0)))
        #expect(link.target == .destination(.fit(page: 0)))
        #expect(link.highlightMode == .invert)
        let characteristics = Annotation.Widget.AppearanceCharacteristics(
            normalCaption: "n",
            rolloverCaption: "r",
            alternateCaption: "a",
            normalIcon: Self.two,
            rolloverIcon: Ordinal(UInt(3)),
            alternateIcon: Ordinal(UInt(4))
        )
        #expect(characteristics.normalCaption == "n" && characteristics.rolloverCaption == "r")
        #expect(characteristics.alternateCaption == "a")
        #expect(characteristics.normalIcon == 2 && characteristics.rolloverIcon == 3)
        #expect(characteristics.alternateIcon == 4)
        let widget = Annotation.Widget(
            appearanceCharacteristics: characteristics,
            action: Self.two,
            additionalActions: Ordinal(UInt(3))
        )
        #expect(widget.action == 2 && widget.additionalActions == 3)
        #expect(widget.appearanceCharacteristics == characteristics)
    }

    @Test
    func `A markup annotation and its borders keep their parts`() {
        let markup = ISO.`32000`.`2`.InteractiveFeatures.Annotations.Markup(title: "t", inReplyTo: "r", subject: "s", intent: "i")
        #expect(markup.title == "t" && markup.inReplyTo == "r")
        #expect(markup.subject == "s" && markup.intent == "i")
        let effect = ISO.`32000`.`2`.InteractiveFeatures.Annotations.Border.Effect(intensity: 2)
        #expect(effect.intensity == 2)
        let style = ISO.`32000`.`2`.InteractiveFeatures.Annotations.Border.Style(width: 3, dashArray: [1])
        #expect(style.width == 3 && style.dashArray == [1])
    }
}
