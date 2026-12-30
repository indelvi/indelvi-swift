import IndelviElements

/// How often a person shows a behavior, from the lowest rating to the highest.
///
/// The raw value is the code of the rating in JSON and in storage. A rating that is missing or unknown is not the same as
/// ``never``.
public enum BehaviorFrequency: Int, CaseIterable, Hashable, Sendable {
    /// The behavior is not observed.
    case never = 0
    /// The behavior is observed for the first time.
    case emerging = 10
    /// The behavior is observed sometimes.
    case developing = 50
    /// The behavior is observed often or usually.
    case achieved = 90
}

extension BehaviorFrequency: Comparable {
    /// Whether `left` is the lower rating.
    public static func < (left: Self, right: Self) -> Bool {
        left.rawValue < right.rawValue
    }
}

extension BehaviorFrequency: Codable {
    /// Reads a rating from its code, and throws if no rating has the code.
    ///
    /// The error does not contain the code, which can be personal.
    public init(from decoder: any Decoder) throws {
        let container = try decoder.singleValueContainer()
        guard let rating = container.wholeNumber().flatMap(Self.init(rawValue:)) else {
            let problem = "Expected the code of a behavior frequency."
            throw DecodingError.dataCorruptedError(in: container, debugDescription: problem)
        }
        self = rating
    }

    /// Writes the code of the rating.
    public func encode(to encoder: any Encoder) throws {
        var container = encoder.singleValueContainer()
        try container.encode(rawValue)
    }
}
