import Foundation
import IndelviElements

/// A time as whole milliseconds after the start of 1970, which is how JSON holds it.
struct UnixMilliseconds: Hashable, Sendable {
    /// The years 1 to 9999, which .NET can hold.
    private static let numbers = -62_135_596_800_000...253_402_300_799_999

    let number: Int

    init?(_ number: Int) {
        guard Self.numbers.contains(number) else { return nil }
        self.number = number
    }

    /// Cuts a date to the whole millisecond, as .NET does.
    init?(_ date: Date) {
        let seconds = date.timeIntervalSince1970
        let exact = seconds * 1000
        // A `Date` holds seconds as a `Double`, so one that comes from whole milliseconds can be slightly less than them.
        // For a date in this century, the tolerance is less than a microsecond.
        let nearest = exact.rounded()
        let isWhole = abs(exact - nearest) <= 2 * seconds.ulp * 1000
        guard let number = Int(exactly: isWhole ? nearest : exact.rounded(.down)) else { return nil }
        self.init(number)
    }

    var date: Date {
        Date(timeIntervalSince1970: Double(number) / 1000)
    }
}

extension UnixMilliseconds: Codable {
    init(from decoder: any Decoder) throws {
        let container = try decoder.singleValueContainer()
        guard let time = container.wholeNumber().flatMap(Self.init) else {
            let problem = "Expected a time as whole milliseconds after the start of 1970."
            throw DecodingError.dataCorruptedError(in: container, debugDescription: problem)
        }
        self = time
    }

    func encode(to encoder: any Encoder) throws {
        var container = encoder.singleValueContainer()
        try container.encode(number)
    }
}
