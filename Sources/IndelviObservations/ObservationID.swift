import IndelviElements

/// Tells an observation from the others that have the same source.
///
/// A new observation gets a random one. To send an observation again, keep its identifier, so that a server can tell a
/// repeat from a new observation.
public struct ObservationID: RawRepresentable, Hashable, Sendable {
    // JavaScript can hold each of these exactly.
    private static let numbers = 1...9_007_199_254_740_991

    /// The number of the identifier, from 1 to 9007199254740991.
    public let rawValue: Int

    /// Creates an identifier from its number, or returns `nil` if no identifier can have it.
    public init?(rawValue: Int) {
        guard Self.numbers.contains(rawValue) else { return nil }
        self.rawValue = rawValue
    }

    /// Creates a random identifier.
    init() {
        rawValue = Int.random(in: Self.numbers)
    }
}

extension ObservationID: Codable {
    /// Reads an identifier from its number, and throws if no identifier can have it.
    ///
    /// The error does not contain the number, which can be personal.
    public init(from decoder: any Decoder) throws {
        self = try readIdentifier(from: decoder, in: Self.numbers)
    }
}

extension ObservationID: CodingKeyRepresentable {
    /// Reads an identifier from the name of a JSON property, or returns `nil` if the name isn't exactly its number.
    public init?(codingKey: some CodingKey) {
        guard let identifier: Self = readIdentifier(from: codingKey) else { return nil }
        self = identifier
    }
}

extension ObservationID: CustomStringConvertible {
    /// The digits of the number.
    public var description: String { String(rawValue) }
}
