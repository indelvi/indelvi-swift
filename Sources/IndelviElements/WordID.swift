/// Identifies a word in one language with one meaning.
///
/// Use the number that a server sends. A sentence or a checklist item can have the same number, so store what the
/// number identifies too.
public struct WordID: RawRepresentable, Hashable, Sendable {
    /// The number of the identifier, from 100000000001 to 999999999999.
    public let rawValue: Int

    /// Creates an identifier from its number, or returns `nil` if no identifier can have it.
    public init?(rawValue: Int) {
        guard elementNumbers.contains(rawValue) else { return nil }
        self.rawValue = rawValue
    }
}

extension WordID: Codable {
    /// Reads an identifier from its number, and throws if no identifier can have it.
    ///
    /// The error does not contain the number, which can be personal.
    public init(from decoder: any Decoder) throws {
        self = try readIdentifier(from: decoder)
    }
}

extension WordID: CodingKeyRepresentable {
    /// Reads an identifier from the name of a JSON property, or returns `nil` if the name isn't exactly its number.
    public init?(codingKey: some CodingKey) {
        guard let identifier: Self = readIdentifier(from: codingKey) else { return nil }
        self = identifier
    }
}

extension WordID: CustomStringConvertible {
    /// The digits of the number.
    public var description: String { String(rawValue) }
}
