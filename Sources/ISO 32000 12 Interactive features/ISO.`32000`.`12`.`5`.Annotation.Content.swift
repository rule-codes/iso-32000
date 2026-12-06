import Geometry
import IETF_RFC_3986
import IETF_RFC_5646
public import ISO_32000_3_Terms_and_definitions
import ISO_32000_7_Syntax
import ISO_32000_8_Graphics

extension ISO.`32000`.`12`.`5`.Annotation {

    public enum Content: Sendable, Hashable {

        case link(Link)

        case text(Text)

        case freeText(ISO.`32000`.`12`.`5`.Annotation.Text.Free)

        case line(Line)

        case shape(Shape)

        case poly(Poly)

        case textMarkup(ISO.`32000`.`12`.`5`.Annotation.Text.Markup)

        case caret(Caret)

        case stamp(Stamp)

        case ink(Ink)

        case popup(Popup)

        case fileAttachment(ISO.`32000`.`12`.`5`.Annotation.Attachment)

        case redaction(Redaction)

        case widget(Widget)
    }
}

extension ISO.`32000`.`12`.`5`.Annotation.Content {

    public var subtype: ISO.`32000`.`12`.`5`.Annotation.Subtype {
        switch self {
        case .link: return .link
        case .text: return .text
        case .freeText: return .freeText
        case .line: return .line
        case .shape(let s): return s.kind == .square ? .square : .circle
        case .poly(let p): return p.kind == .polygon ? .polygon : .polyLine

        case .textMarkup(let tm):
            switch tm.kind {
            case .highlight: return .highlight
            case .underline: return .underline
            case .strikeOut: return .strikeOut
            case .squiggly: return .squiggly
            }

        case .caret: return .caret
        case .stamp: return .stamp
        case .ink: return .ink
        case .popup: return .popup
        case .fileAttachment: return .fileAttachment
        case .redaction: return .redact
        case .widget: return .widget
        }
    }
}
