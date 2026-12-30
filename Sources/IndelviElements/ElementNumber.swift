/// The numbers that an identifier of a word, sentence or checklist item can have.
let elementNumbers = 100_000_000_001...999_999_999_999

/// Reads an identifier from its number, and throws if no identifier can have it.
///
/// The error does not contain the number, which can be personal.
func readIdentifier<Identifier: RawRepresentable<Int>>(from decoder: any Decoder) throws -> Identifier {
    let container = try decoder.singleValueContainer()
    guard let identifier = container.wholeNumber().flatMap(Identifier.init(rawValue:)) else {
        let problem =
            "Expected a \(Identifier.self), a whole number from \(elementNumbers.lowerBound) to "
            + "\(elementNumbers.upperBound)."
        throw DecodingError.dataCorruptedError(in: container, debugDescription: problem)
    }
    return identifier
}

/// Reads an identifier from the name of a JSON property, which must be its number with no sign or leading zero.
func readIdentifier<Identifier: RawRepresentable<Int>>(from key: some CodingKey) -> Identifier? {
    guard let number = Int(key.stringValue), String(number) == key.stringValue else { return nil }
    return Identifier(rawValue: number)
}
