import IndelviElements

/// Reads a rating from its code, and throws if no rating has the code.
///
/// The error does not contain the code, which can be personal.
func readRating<Rating: RawRepresentable<Int>>(from decoder: any Decoder) throws -> Rating {
    let container = try decoder.singleValueContainer()
    guard let rating = container.wholeNumber().flatMap(Rating.init(rawValue:)) else {
        throw DecodingError.dataCorruptedError(
            in: container, debugDescription: "Expected the code of a \(Rating.self).")
    }
    return rating
}
