import IndelviElements

/// What kind of answer a measure takes, and what kind of item the answer is about if there is one.
///
/// The raw value is the number of the type in JSON.
public enum MeasureType: Int, CaseIterable, Hashable, Sendable {
    /// Yes or no.
    case binary = 101
    /// Yes or no, about a speech sound.
    case binarySpeechSound = 111
    /// Yes or no, about a word.
    case binaryWord = 112
    /// Yes or no, about a sentence.
    case binarySentence = 113
    /// Yes or no, about an item on a checklist.
    case binaryChecklistItem = 114
    /// A ``BehaviorFrequency``.
    case behaviorFrequency = 1001
    /// A ``BehaviorFrequency``, about a speech sound.
    case behaviorFrequencySpeechSound = 1011
    /// A ``BehaviorFrequency``, about a word.
    case behaviorFrequencyWord = 1012
    /// A ``BehaviorFrequency``, about a sentence.
    case behaviorFrequencySentence = 1013
    /// A ``BehaviorFrequency``, about an item on a checklist.
    case behaviorFrequencyChecklistItem = 1014
    /// A whole number of things.
    case count = 2001
    /// A number of units, such as minutes.
    case amount = 2010
    /// A ``SpeechClarity``.
    case speechClarity = 3001
    /// A ``SpeechClarity``, about a speech sound.
    case speechClaritySpeechSound = 3011
    /// A ``SpeechClarity``, about a word.
    case speechClarityWord = 3012
    /// A ``SpeechClarity``, about a sentence.
    case speechClaritySentence = 3013
    /// A ``SpeechClarity``, about an item on a checklist.
    case speechClarityChecklistItem = 3014
    /// A ``Completeness``.
    case completeness = 4001
    /// A ``Completeness``, about a speech sound.
    case completenessSpeechSound = 4011
    /// A ``Completeness``, about a word.
    case completenessWord = 4012
    /// A ``Completeness``, about a sentence.
    case completenessSentence = 4013
    /// A ``Completeness``, about an item on a checklist.
    case completenessChecklistItem = 4014
}

extension MeasureType {
    /// The levels that a measure of this type can have.
    var levels: [MeasurementLevel] {
        switch self {
        case .count: [.nominal, .ordinal, .interval, .ratio, .absolute]
        case .amount: [.nominal, .ordinal, .interval, .ratio]
        default: [.nominal, .ordinal]
        }
    }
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
