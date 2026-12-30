// Data that indelvi-dotnet checks too. See test-data/indelvi-dotnet/source.json.
package import Foundation

/// The identifiers that .NET derives from text.
package struct DerivedIdentifiers: Decodable, Sendable {
    package struct Case: Decodable, Sendable {
        /// The identifier, or `nil` if .NET refuses the text.
        package let id: Int?
    }

    package let words: [Case]
    package let sentences: [Case]
    package let checklistItems: [Case]

    package static let all = shared("identifiers.json", as: DerivedIdentifiers.self)
}

/// JSON, and what .NET does with it.
package struct SharedCase<Meaning: Decodable & Sendable>: Decodable, Sendable {
    package let name: String
    package let json: String
    /// The JSON that .NET then writes, or `nil` if it's the same.
    package let writes: String?
    /// What the JSON means, or `nil` if .NET refuses it.
    package let reads: Meaning?
}

package struct ObservationMeaning: Decodable, Sendable {
    package let type: String
    package let id: Int
    package let time: String
    package let recorded: String?
    package let measure: Int
    package let parameter: Scalar?
    package let value: Scalar

    package static let cases = shared("observations.json", as: File<Self>.self).cases
}

package struct MeasureMeaning: Decodable, Sendable {
    package let type: String
    package let id: Int
    package let uri: String
    package let level: String
    package let name: String
    package let statement: String
    package let sequence: Int
    package let unit: String?
    package let extensive: Bool

    package static let cases = shared("measures.json", as: File<Self>.self).cases
}

/// The symbols, speech sounds and phonemes of .NET.
package struct SpeechList: Decodable, Sendable {
    package struct Symbol: Decodable, Sendable {
        package let symbol: String
        package let name: String
        /// The kind of the symbol, or `nil` if .NET gives it none.
        package let kind: String?
    }

    package struct Sound: Decodable, Sendable {
        package let sound: String
        package let type: String
    }

    package struct Phoneme: Decodable, Sendable {
        package let language: String
        package let abstraction: String
        package let type: String
        package let allophones: [String]
    }

    package let symbols: [Symbol]
    package let sounds: [Sound]
    package let phonemes: [Phoneme]

    package static let all = shared("speech-sounds.json", as: SpeechList.self)
}

/// Text, and the speech sound that .NET reads from it.
package struct SpeechReading: Decodable, Sendable {
    package let name: String
    package let text: String
    /// The text of the sound, or `nil` if .NET refuses it.
    package let sound: String?
    /// The type of the sound, or `nil` if it has none.
    package let type: String?

    package static let cases = shared("speech-sound-readings.json", as: ReadingFile.self).cases
}

private struct ReadingFile: Decodable {
    let cases: [SpeechReading]
}

package enum Scalar: Decodable, Hashable, Sendable {
    case flag(Bool)
    case number(Decimal)
    case text(String)

    package init(from decoder: any Decoder) throws {
        let container = try decoder.singleValueContainer()
        if let flag = try? container.decode(Bool.self) {
            self = .flag(flag)
        } else if let number = try? container.decode(Decimal.self) {
            self = .number(number)
        } else {
            self = .text(try container.decode(String.self))
        }
    }
}

private struct File<Meaning: Decodable & Sendable>: Decodable {
    let cases: [SharedCase<Meaning>]
}

private func shared<Value: Decodable>(_ name: String, as type: Value.Type) -> Value {
    let root = URL(filePath: #filePath).deletingLastPathComponent().deletingLastPathComponent()
        .deletingLastPathComponent()
    let file = root.appending(path: "test-data/indelvi-dotnet").appending(path: name)
    do {
        return try JSONDecoder().decode(type, from: Data(contentsOf: file))
    } catch {
        fatalError("The shared cases in \(name) can't be read: \(error)")
    }
}
