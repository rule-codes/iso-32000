internal import Binary
public import Byte
public import Cardinal
public import ISO_32000_3_Terms_and_definitions
public import ISO_32000_7_Syntax
import Synchronization

extension ISO.`32000`.`8`.`9` {

    public struct Image: Sendable, Hashable {

        public let pixelWidth: Int

        public let pixelHeight: Int

        public let colorSpace: Color.Space

        public let bitsPerComponent: Int

        public let filter: Filter

        public let data: [Byte]

        /// The image's opacity as a soft mask (ISO 32000-2 §11.6.5.3): one 8-bit DeviceGray sample
        /// per pixel, FlateDecode-compressed, or nil for an opaque image.
        public let softMask: [Byte]?

        public let id: UInt64

        public init(
            pixelWidth: Cardinal,
            pixelHeight: Cardinal,
            colorSpace: Color.Space,
            bitsPerComponent: Cardinal,
            filter: Filter,
            data: [Byte],
            softMask: [Byte]? = nil
        ) {
            self.pixelWidth = Int(clamping: pixelWidth)
            self.pixelHeight = Int(clamping: pixelHeight)
            self.colorSpace = colorSpace
            self.bitsPerComponent = Int(clamping: bitsPerComponent)
            self.filter = filter
            self.data = data
            self.softMask = softMask
            self.id = Self.nextID()
        }

        @available(*, deprecated, message: "takes pixelWidth: Cardinal, pixelHeight: Cardinal, bitsPerComponent: Cardinal")
        @_disfavoredOverload
        public init(
            pixelWidth: some BinaryInteger,
            pixelHeight: some BinaryInteger,
            colorSpace: Color.Space,
            bitsPerComponent: some BinaryInteger,
            filter: Filter,
            data: [Byte],
            softMask: [Byte]? = nil
        ) {
            self.pixelWidth = Int(clamping: pixelWidth)
            self.pixelHeight = Int(clamping: pixelHeight)
            self.colorSpace = colorSpace
            self.bitsPerComponent = Int(clamping: bitsPerComponent)
            self.filter = filter
            self.data = data
            self.softMask = softMask
            self.id = Self.nextID()
        }
    }
}

extension ISO.`32000`.`8`.`9`.Image {

    private static let idCounter = Atomic<UInt64>(0)

    private static func nextID() -> UInt64 {
        idCounter.wrappingAdd(1, ordering: .relaxed).newValue
    }
}

extension ISO.`32000`.`8`.`9`.Image {

    public static func == (lhs: Self, rhs: Self) -> Bool {
        lhs.id == rhs.id
    }

    public func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }
}

extension ISO.`32000`.`8`.`9`.Image {

    public init(jpeg jpegData: [Byte]) throws(Parse.Error) {

        guard jpegData.count >= 2,
            jpegData[0] == Byte(bitPattern: 0xFF),
            jpegData[1] == Byte(bitPattern: 0xD8)
        else {
            throw .invalidHeader
        }

        let (width, height, components) = try Self.parseJPEGHeader(jpegData)

        self.pixelWidth = width
        self.pixelHeight = height
        self.bitsPerComponent = 8
        self.filter = .dctDecode
        self.data = jpegData
        self.softMask = nil
        self.id = Self.nextID()

        switch components {
        case 1:
            self.colorSpace = .deviceGray

        case 3:
            self.colorSpace = .deviceRGB

        case 4:
            self.colorSpace = .deviceCMYK

        default:
            throw .unsupportedColorSpace(components: components)
        }
    }

    private static func parseJPEGHeader(
        _ data: [Byte]
    ) throws(Parse.Error) -> (width: Int, height: Int, components: Int) {
        var offset = 2

        while offset < data.index(before: data.endIndex) {
            guard data[offset] == Byte(bitPattern: 0xFF) else {
                offset += 1
                continue
            }

            let marker = data[offset + 1]
            offset += 2

            guard marker != Byte(bitPattern: 0xFF) && marker != Byte(bitPattern: 0x00) else { continue }

            if marker == Byte(bitPattern: 0xC0) || marker == Byte(bitPattern: 0xC2) {
                guard offset + 7 < data.count else {
                    throw .truncatedData
                }

                guard
                    let height16 = UInt16(bytes: data[offset + 3..<offset + 5], endianness: .big),
                    let width16 = UInt16(bytes: data[offset + 5..<offset + 7], endianness: .big)
                else {
                    preconditionFailure("The bounds check above guarantees two-byte dimensions")
                }
                let height = Int(height16)

                let width = Int(width16)

                let components = Int(UInt8(bitPattern: data[offset + 7]))

                return (width, height, components)
            }

            if (0xD0...0xD9).contains(UInt8(bitPattern: marker)) || marker == Byte(bitPattern: 0x01) {
                continue
            }

            guard offset + 1 < data.count else {
                throw .truncatedData
            }
            guard let length16 = UInt16(bytes: data[offset..<offset + 2], endianness: .big) else {
                preconditionFailure("The bounds check above guarantees a two-byte length")
            }
            let length = Int(length16)
            offset += length
        }

        throw .missingMarker
    }
}

extension ISO.`32000`.`8`.`9`.Image {

    public var resourceName: ISO.`32000`.`7`.`3`.COS.Name {

        do throws(ISO.`32000`.`7`.`3`.COS.Name.Error) {
            return try .init("Im\(id)")
        } catch {
            preconditionFailure("An image resource name is a valid PDF name: \(error)")
        }
    }
}
