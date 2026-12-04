public import ISO_32000_3_Terms_and_definitions

extension ISO.`32000`.`7`.`9`.`4` {

    public struct Date: Sendable, Hashable {
        public var year: Int
        public var month: Int
        public var day: Int
        public var hour: Int
        public var minute: Int
        public var second: Int

        public init(
            year: some BinaryInteger,
            month: some BinaryInteger,
            day: some BinaryInteger,
            hour: some BinaryInteger = Int.zero,
            minute: some BinaryInteger = Int.zero,
            second: some BinaryInteger = Int.zero
        ) {
            self.year = Int(clamping: year)
            self.month = Int(clamping: month)
            self.day = Int(clamping: day)
            self.hour = Int(clamping: hour)
            self.minute = Int(clamping: minute)
            self.second = Int(clamping: second)
        }
    }
}

extension ISO.`32000`.`7`.`9`.`4`.Date: CustomStringConvertible {

    public var description: Swift::String {
        func pad(_ value: Int, width: Int) -> Swift::String {
            var s = Swift::String(value)
            while s.count < width {
                s = "0" + s
            }
            return s
        }
        return
            "D:\(pad(year, width: 4))\(pad(month, width: 2))\(pad(day, width: 2))\(pad(hour, width: 2))\(pad(minute, width: 2))\(pad(second, width: 2))"
    }
}
