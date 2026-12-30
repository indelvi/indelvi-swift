/// How much of something a person completes, from the lowest rating to the highest.
///
/// The raw value is the code of the rating in JSON and in storage.
public enum Completeness: Int, CaseIterable, Hashable, Sendable {
    /// Part of it is complete.
    case partial = 10
    /// It is becoming complete.
    case developing = 50
    /// All of it is complete.
    case complete = 90
}

extension Completeness: Comparable {
    /// Whether `left` is the lower rating.
    public static func < (left: Self, right: Self) -> Bool {
        left.rawValue < right.rawValue
    }
}

extension Completeness: Codable {
    /// Reads a rating from its code, and throws if no rating has the code.
    ///
    /// The error does not contain the code, which can be personal.
    public init(from decoder: any Decoder) throws {
        self = try readRating(from: decoder)
    }
}
