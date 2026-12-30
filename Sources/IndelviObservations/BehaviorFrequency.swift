import Foundation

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
        guard let code = try? container.decode(Int.self), isExact(code, in: container),
            let rating = Self(rawValue: code)
        else {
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

/// Whether the number in `container` is `code`, and not another that rounds to it.
///
/// `JSONDecoder` reads 10.0000000000000001 as the `Int` 10, and 1e-400 as 0. A `Decimal` keeps 38 digits, which shows the
/// first, and a `Double` can't be read from the second. A property list holds no `Decimal`, and its whole numbers are exact.
private func isExact(_ code: Int, in container: any SingleValueDecodingContainer) -> Bool {
    guard let number = try? container.decode(Double.self), number == Double(code) else { return false }
    guard let exact = try? container.decode(Decimal.self) else { return true }
    return exact == Decimal(code)
}
