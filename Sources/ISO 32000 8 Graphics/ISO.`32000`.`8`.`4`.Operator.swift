public import Geometry
public import ISO_32000_Shared
public import Interval
public import Numeric
import Quantizer

extension ISO.`32000`.`8`.`4` {

    public enum Operator: Sendable, Hashable {
        case q

        case Q

        case cm(a: Double, b: Double, c: Double, d: Double, e: Double, f: Double)

        case w(lineWidth: Double)

        case J(lineCap: Graphics.State.Line.Cap)

        case j(lineJoin: Graphics.State.Line.Join)

        case M(miterLimit: Double)

        case d(dashArray: [Double], dashPhase: Double)

        case ri(intent: Graphics.State.Rendering.Intent)

        case i(flatness: Double)

        case gs(dictName: String)
    }
}
