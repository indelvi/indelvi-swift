import Foundation

/// A speech sound, as one to eight symbols of the International Phonetic Alphabet.
///
/// Two sounds are equal if they have the same symbols in the same order. Compare sounds and not their text, because
/// Swift counts some different characters as equal.
public struct SpeechSound: Hashable, Sendable {
    /// The symbols of the sound, in order.
    public let symbols: [SpeechSymbol]

    init(_ symbols: SpeechSymbol...) {
        self.symbols = symbols
    }

    /// Whether the sound is a consonant or a vowel, or `nil` if it is neither.
    ///
    /// The first symbol after any stress marks decides. The one exception is `ju`, as in "view", which is a vowel.
    public var type: SpeechSoundType? {
        let unstressed = symbols.drop { $0 == .primaryStress || $0 == .secondaryStress }
        if unstressed.starts(with: [.voicedPalatalApproximant, .closeBackRounded]) { return .vowel }
        return switch unstressed.first?.kind {
        case .consonant: .consonant
        case .vowel: .vowel
        default: nil
        }
    }
}

/// The broad type of a speech sound.
public enum SpeechSoundType: Hashable, Sendable {
    /// A sound made by closing or narrowing the vocal tract, such as `p`.
    case consonant
    /// A sound made with the vocal tract open, such as `i`.
    case vowel
}

extension SpeechSound: LosslessStringConvertible {
    /// Reads a sound from its text, or returns `nil` if the text isn't one to eight symbols.
    ///
    /// A letter and its accent can be one character. This splits them, so `ã` becomes `a` and a tilde.
    public init?(_ description: String) {
        let characters = description.unicodeScalars
        // A symbol comes from two characters at most, so longer text is never a sound.
        guard characters.dropFirst(2 * Self.lengths.upperBound).isEmpty,
            let symbols = Self.symbols(from: characters) ?? Self.symbols(from: Self.splitAccents(in: description))
        else { return nil }
        self.symbols = symbols
    }

    /// The text of the sound, such as `t͡ʃ`.
    public var description: String {
        String(String.UnicodeScalarView(symbols.map(\.rawValue)))
    }

    private static let lengths = 1...8

    private static func symbols(from characters: some Sequence<Unicode.Scalar>) -> [SpeechSymbol]? {
        var symbols: [SpeechSymbol] = []
        for character in characters {
            guard let symbol = SpeechSymbol(rawValue: character) else { return nil }
            symbols.append(symbol)
        }
        return lengths.contains(symbols.count) ? symbols : nil
    }

    /// Splits each letter from its accents, except for `ç`, which is one symbol.
    private static func splitAccents(in text: String) -> [Unicode.Scalar] {
        var characters: [Unicode.Scalar] = []
        for character in text.decomposedStringWithCanonicalMapping.unicodeScalars {
            // Only a tilde through the letter comes between it and its cedilla.
            if character == "\u{327}", let letter = characters.lastIndex(where: { $0 != "\u{334}" }),
                characters[letter] == "c"
            {
                characters[letter] = "\u{E7}"
            } else {
                characters.append(character)
            }
        }
        return characters
    }
}

extension SpeechSound: Codable {
    /// Reads a sound from its text, and throws if the text isn't one to eight symbols.
    ///
    /// The error does not contain the text, which can be personal.
    public init(from decoder: any Decoder) throws {
        let container = try decoder.singleValueContainer()
        guard let sound = Self(try container.decode(String.self)) else {
            let problem = "Expected a speech sound, one to eight symbols of the International Phonetic Alphabet."
            throw DecodingError.dataCorruptedError(in: container, debugDescription: problem)
        }
        self = sound
    }

    /// Writes the text of the sound.
    public func encode(to encoder: any Encoder) throws {
        var container = encoder.singleValueContainer()
        try container.encode(description)
    }
}

extension SpeechSound: CodingKeyRepresentable {
    private struct Key: CodingKey {
        let stringValue: String
        var intValue: Int? { nil }

        init(stringValue: String) {
            self.stringValue = stringValue
        }

        init?(intValue: Int) {
            return nil
        }
    }

    /// The name of a JSON property that stands for the sound, which is its text.
    public var codingKey: any CodingKey { Key(stringValue: description) }

    /// Reads a sound from the name of a JSON property, or returns `nil` if the name isn't one to eight symbols.
    public init?(codingKey: some CodingKey) {
        self.init(codingKey.stringValue)
    }
}
