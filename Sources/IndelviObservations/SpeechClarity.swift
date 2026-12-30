/// How clearly a person says something, from the lowest rating to the highest.
///
/// The raw value is the code of the rating in JSON and in storage.
public enum SpeechClarity: Int, CaseIterable, Hashable, Sendable {
    /// Familiar listeners sometimes recognize it. Other listeners usually do not.
    case unclear = 10
    /// Familiar listeners mostly understand it. Other listeners only occasionally recognize it.
    case developing = 50
    /// Both familiar and other listeners mostly understand it.
    case clear = 90
}

extension SpeechClarity: Comparable {
    /// Whether `left` is the lower rating.
    public static func < (left: Self, right: Self) -> Bool {
        left.rawValue < right.rawValue
    }
}

extension SpeechClarity: Codable {
    /// Reads a rating from its code, and throws if no rating has the code.
    ///
    /// The error does not contain the code, which can be personal.
    public init(from decoder: any Decoder) throws {
        self = try readRating(from: decoder)
    }
}
