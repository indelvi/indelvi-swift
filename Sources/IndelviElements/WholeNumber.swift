import Foundation

extension SingleValueDecodingContainer {
    /// Reads a whole number, or returns `nil` for anything else, such as a number that only rounds to a whole one.
    ///
    /// `JSONDecoder` reads 10.0000000000000001 as the `Int` 10, and 1e-400 as 0. A `Decimal` keeps 38 digits, which shows
    /// the first, and a `Double` can't be read from the second. A property list holds no `Decimal`, and its whole numbers
    /// are exact.
    package func wholeNumber() -> Int? {
        guard let whole = try? decode(Int.self), let number = try? decode(Double.self), number == Double(whole) else {
            return nil
        }
        guard let exact = try? decode(Decimal.self) else { return whole }
        return exact == Decimal(whole) ? whole : nil
    }
}
