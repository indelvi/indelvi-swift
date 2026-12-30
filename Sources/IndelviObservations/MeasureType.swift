import IndelviElements

/// What kind of answer a measure takes, and what kind of item the answer is about.
///
/// The raw value is the number of the type in JSON. This version of the library has the types about words.
public enum MeasureType: Int, CaseIterable, Hashable, Sendable {
    /// Yes or no, about a word.
    case binaryWord = 112
    /// A ``BehaviorFrequency``, about a word.
    case behaviorFrequencyWord = 1012
    /// A ``SpeechClarity``, about a word.
    case speechClarityWord = 3012
    /// A ``Completeness``, about a word.
    case completenessWord = 4012
}

/// The JSON of a measure type.
///
/// ``MeasureType`` isn't `Codable` itself, because .NET writes one that stands alone as text.
struct MeasureTypeNumber: Codable {
    let type: MeasureType

    init(_ type: MeasureType) {
        self.type = type
    }

    init(from decoder: any Decoder) throws {
        let container = try decoder.singleValueContainer()
        guard let number = container.wholeNumber() else {
            let problem = "Expected the number of a measure type."
            throw DecodingError.dataCorruptedError(in: container, debugDescription: problem)
        }
        guard let type = MeasureType(rawValue: number) else {
            let problem = "This version of the library doesn't know the measure type."
            throw DecodingError.dataCorrupted(
                .init(
                    codingPath: container.codingPath,
                    debugDescription: problem,
                    underlyingError: UnknownMeasureTypeError()
                )
            )
        }
        self.type = type
    }

    func encode(to encoder: any Encoder) throws {
        var container = encoder.singleValueContainer()
        try container.encode(type.rawValue)
    }
}

/// Marks an error that is only about an unknown measure type, for ``IfKnown``.
struct UnknownMeasureTypeError: Error {}
