public import ASCII
import Binary
public import Formatter
import IEEE_754
public import ISO_32000_3_Terms_and_definitions
import ISO_32000_Annex_D
import Standard_Library_Extensions

extension Formatter.`Protocol` where Self == ISO.`32000`.`7`.`3`.`3`.RealFormatStyle {

    public static var pdf: ISO.`32000`.`7`.`3`.`3`.RealFormatStyle {
        ISO.`32000`.`7`.`3`.`3`.RealFormatStyle()
    }
}

extension ISO.`32000`.`7`.`3`.COS {

    public typealias Name = ISO.`32000`.`7`.`3`.`5`.Name

    public typealias Stream = ISO.`32000`.`7`.`3`.`8`.Stream

    public typealias IndirectReference = ISO.`32000`.`7`.`3`.`10`.IndirectReference
}

extension ISO.`32000`.`7`.`3`.COS {

    public static func serialize<Buffer: RangeReplaceableCollection>(
        _ object: Object,
        into buffer: inout Buffer
    ) where Buffer.Element == Byte {
        switch object {
        case .null:
            buffer.append(contentsOf: "null".utf8.map(Byte.init(bitPattern:)))

        case .boolean(true):
            buffer.append(contentsOf: "true".utf8.map(Byte.init(bitPattern:)))

        case .boolean(false):
            buffer.append(contentsOf: "false".utf8.map(Byte.init(bitPattern:)))

        case .integer(let value):
            buffer.append(contentsOf: Swift::String(value).utf8.map(Byte.init(bitPattern:)))

        case .real(let value):

            ISO.`32000`.`7`.`3`.`3`.PDFNumber.serializeReal(value, into: &buffer)

        case .name(let name):
            Name.serialize(name, into: &buffer)

        case .string(let str):
            StringValue.serialize(str, into: &buffer)

        case .array(let elements):
            buffer.append(.ascii.leftBracket)
            for (i, element) in elements.enumerated() {
                if i > 0 {
                    buffer.append(.ascii.space)
                }
                serialize(element, into: &buffer)
            }
            buffer.append(.ascii.rightBracket)

        case .dictionary(let dict):
            Dictionary.serialize(dict, into: &buffer)

        case .stream(let stream):
            Stream.serialize(stream, into: &buffer)

        case .reference(let ref):
            buffer.append(contentsOf: "\(ref.objectNumber) \(ref.generation) R".utf8.map(Byte.init(bitPattern:)))
        }
    }
}

extension Double {

    public var pdf: ISO.`32000`.`7`.`3`.`3`.PDFNumber {
        ISO.`32000`.`7`.`3`.`3`.PDFNumber(value: self)
    }
}
