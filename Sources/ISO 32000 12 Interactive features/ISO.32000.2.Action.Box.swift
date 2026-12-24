import IETF_RFC_3986
public import ISO_32000_3_Terms_and_definitions

extension ISO.`32000`.`2`.Action {

    public final class Box<T: Sendable & Hashable>: Sendable {
        public let value: T

        public init(_ value: T) {
            self.value = value
        }
    }
}

extension ISO.`32000`.`2`.Action.Box: Hashable {

    public static func == (lhs: ISO.`32000`.`2`.Action.Box<T>, rhs: ISO.`32000`.`2`.Action.Box<T>) -> Bool {
        lhs.value == rhs.value
    }

    public func hash(into hasher: inout Hasher) {
        hasher.combine(value)
    }
}
