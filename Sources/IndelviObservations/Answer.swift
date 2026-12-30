public import Foundation
public import IndelviElements
public import IndelviSpeech

extension ObservationRecord {
    /// An answer to the question of a measure, and the item that it is about if there is one.
    public enum Answer: Hashable, Sendable {
        /// Yes or no.
        case binary(Bool)
        /// Yes or no, about a speech sound.
        case binarySpeechSound(SpeechSound, Bool)
        /// Yes or no, about a word.
        case binaryWord(WordID, Bool)
        /// Yes or no, about a sentence.
        case binarySentence(SentenceID, Bool)
        /// Yes or no, about an item on a checklist.
        case binaryChecklistItem(ChecklistItemID, Bool)
        /// How often.
        case behaviorFrequency(BehaviorFrequency)
        /// How often, about a speech sound.
        case behaviorFrequencySpeechSound(SpeechSound, BehaviorFrequency)
        /// How often, about a word.
        case behaviorFrequencyWord(WordID, BehaviorFrequency)
        /// How often, about a sentence.
        case behaviorFrequencySentence(SentenceID, BehaviorFrequency)
        /// How often, about an item on a checklist.
        case behaviorFrequencyChecklistItem(ChecklistItemID, BehaviorFrequency)
        /// How many things, from 0 to 9007199254740991.
        case count(Int)
        /// How many units, from 0 to less than 1000000000000.
        ///
        /// - Important: Swift makes a literal such as `3.133` from a `Double`, which changes the number. Write
        ///   `Decimal(string: "3.133")` instead.
        case amount(Decimal)
        /// How clearly.
        case speechClarity(SpeechClarity)
        /// How clearly, about a speech sound.
        case speechClaritySpeechSound(SpeechSound, SpeechClarity)
        /// How clearly, about a word.
        case speechClarityWord(WordID, SpeechClarity)
        /// How clearly, about a sentence.
        case speechClaritySentence(SentenceID, SpeechClarity)
        /// How clearly, about an item on a checklist.
        case speechClarityChecklistItem(ChecklistItemID, SpeechClarity)
        /// How completely.
        case completeness(Completeness)
        /// How completely, about a speech sound.
        case completenessSpeechSound(SpeechSound, Completeness)
        /// How completely, about a word.
        case completenessWord(WordID, Completeness)
        /// How completely, about a sentence.
        case completenessSentence(SentenceID, Completeness)
        /// How completely, about an item on a checklist.
        case completenessChecklistItem(ChecklistItemID, Completeness)

        /// The type of the measures that take this answer.
        public var type: MeasureType {
            switch self {
            case .binary: .binary
            case .binarySpeechSound: .binarySpeechSound
            case .binaryWord: .binaryWord
            case .binarySentence: .binarySentence
            case .binaryChecklistItem: .binaryChecklistItem
            case .behaviorFrequency: .behaviorFrequency
            case .behaviorFrequencySpeechSound: .behaviorFrequencySpeechSound
            case .behaviorFrequencyWord: .behaviorFrequencyWord
            case .behaviorFrequencySentence: .behaviorFrequencySentence
            case .behaviorFrequencyChecklistItem: .behaviorFrequencyChecklistItem
            case .count: .count
            case .amount: .amount
            case .speechClarity: .speechClarity
            case .speechClaritySpeechSound: .speechClaritySpeechSound
            case .speechClarityWord: .speechClarityWord
            case .speechClaritySentence: .speechClaritySentence
            case .speechClarityChecklistItem: .speechClarityChecklistItem
            case .completeness: .completeness
            case .completenessSpeechSound: .completenessSpeechSound
            case .completenessWord: .completenessWord
            case .completenessSentence: .completenessSentence
            case .completenessChecklistItem: .completenessChecklistItem
            }
        }
    }
}

extension ObservationRecord.Answer {
    /// The answer with the digits that .NET keeps, or `nil` if .NET refuses its number.
    var stored: Self? {
        switch self {
        case .count(let count):
            return (0...9_007_199_254_740_991).contains(count) ? self : nil
        case .amount(let amount):
            guard let amount = amount.roundedAsInNET, 0 <= amount, amount < 1_000_000_000_000 else { return nil }
            return .amount(amount)
        default:
            return self
        }
    }
}

extension Decimal {
    /// The nearest number that a `decimal` of .NET holds, or `nil` if this one is too large.
    ///
    /// Swift keeps about 10 more digits of a number such as 100 / 60. Without this, an app and its server would have
    /// different amounts. .NET can round an exact half the other way, but it never has to round what this gives.
    fileprivate var roundedAsInNET: Decimal? {
        let largest: Decimal = pow(2, 96) - 1
        var number = self
        var rounded = Decimal()
        // .NET has as many decimal places as it can, but no more than 28.
        for places in stride(from: 28, through: 0, by: -1) {
            // It uses the two pointers only during the call.
            unsafe NSDecimalRound(&rounded, &number, places, .bankers)
            if rounded.significand <= largest { return rounded }
        }
        return nil
    }
}

extension ObservationRecord.Answer {
    /// Reads the item and the value of an observation, and throws if they aren't right for the type.
    ///
    /// The error names the property at fault, and does not contain the data.
    init(type: MeasureType, from container: KeyedDecodingContainer<ObservationRecord.CodingKeys>) throws {
        func item<Item: Decodable>() throws -> Item { try container.decode(Item.self, forKey: .parameter) }
        func value<Value: Decodable>() throws -> Value { try container.decode(Value.self, forKey: .value) }
        func binary() throws -> Bool { try container.decode(BinaryCode.self, forKey: .value).value }
        func number<Number>(_ read: (any SingleValueDecodingContainer) -> Number?) throws -> Number {
            guard let number = read(try container.superDecoder(forKey: .value).singleValueContainer()) else {
                let problem = "Expected a number."
                throw DecodingError.dataCorruptedError(forKey: .value, in: container, debugDescription: problem)
            }
            return number
        }
        self =
            switch type {
            case .binary: .binary(try binary())
            case .binarySpeechSound: .binarySpeechSound(try item(), try binary())
            case .binaryWord: .binaryWord(try item(), try binary())
            case .binarySentence: .binarySentence(try item(), try binary())
            case .binaryChecklistItem: .binaryChecklistItem(try item(), try binary())
            case .behaviorFrequency: .behaviorFrequency(try value())
            case .behaviorFrequencySpeechSound: .behaviorFrequencySpeechSound(try item(), try value())
            case .behaviorFrequencyWord: .behaviorFrequencyWord(try item(), try value())
            case .behaviorFrequencySentence: .behaviorFrequencySentence(try item(), try value())
            case .behaviorFrequencyChecklistItem: .behaviorFrequencyChecklistItem(try item(), try value())
            case .count: .count(try number { $0.wholeNumber() })
            case .amount: .amount(try number { try? $0.decode(Decimal.self) })
            case .speechClarity: .speechClarity(try value())
            case .speechClaritySpeechSound: .speechClaritySpeechSound(try item(), try value())
            case .speechClarityWord: .speechClarityWord(try item(), try value())
            case .speechClaritySentence: .speechClaritySentence(try item(), try value())
            case .speechClarityChecklistItem: .speechClarityChecklistItem(try item(), try value())
            case .completeness: .completeness(try value())
            case .completenessSpeechSound: .completenessSpeechSound(try item(), try value())
            case .completenessWord: .completenessWord(try item(), try value())
            case .completenessSentence: .completenessSentence(try item(), try value())
            case .completenessChecklistItem: .completenessChecklistItem(try item(), try value())
            }
    }

    /// Writes the item, if there is one, and the value.
    func encode(to container: inout KeyedEncodingContainer<ObservationRecord.CodingKeys>) throws {
        if let item = parts.item { try container.encode(item, forKey: .parameter) }
        try container.encode(parts.value, forKey: .value)
    }

    private var parts: (item: (any Encodable)?, value: any Encodable) {
        switch self {
        case .binary(let value): (nil, BinaryCode(value: value))
        case .binarySpeechSound(let item, let value): (item, BinaryCode(value: value))
        case .binaryWord(let item, let value): (item, BinaryCode(value: value))
        case .binarySentence(let item, let value): (item, BinaryCode(value: value))
        case .binaryChecklistItem(let item, let value): (item, BinaryCode(value: value))
        case .behaviorFrequency(let value): (nil, value)
        case .behaviorFrequencySpeechSound(let item, let value): (item, value)
        case .behaviorFrequencyWord(let item, let value): (item, value)
        case .behaviorFrequencySentence(let item, let value): (item, value)
        case .behaviorFrequencyChecklistItem(let item, let value): (item, value)
        case .count(let value): (nil, value)
        case .amount(let value): (nil, value)
        case .speechClarity(let value): (nil, value)
        case .speechClaritySpeechSound(let item, let value): (item, value)
        case .speechClarityWord(let item, let value): (item, value)
        case .speechClaritySentence(let item, let value): (item, value)
        case .speechClarityChecklistItem(let item, let value): (item, value)
        case .completeness(let value): (nil, value)
        case .completenessSpeechSound(let item, let value): (item, value)
        case .completenessWord(let item, let value): (item, value)
        case .completenessSentence(let item, let value): (item, value)
        case .completenessChecklistItem(let item, let value): (item, value)
        }
    }
}

/// The JSON of a yes or no, which .NET writes as text.
private struct BinaryCode: Codable {
    let value: Bool

    init(value: Bool) {
        self.value = value
    }

    init(from decoder: any Decoder) throws {
        let container = try decoder.singleValueContainer()
        switch try container.decode(String.self) {
        case "0": value = false
        case "1": value = true
        default: throw DecodingError.dataCorruptedError(in: container, debugDescription: #"Expected "0" or "1"."#)
        }
    }

    func encode(to encoder: any Encoder) throws {
        var container = encoder.singleValueContainer()
        try container.encode(value ? "1" : "0")
    }
}
