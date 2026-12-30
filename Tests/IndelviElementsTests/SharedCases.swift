// Data that indelvi-dotnet checks too. See test-data/indelvi-dotnet/source.json.
import Foundation

/// The identifiers that .NET derives from text.
struct DerivedIdentifiers: Decodable {
    struct Case: Decodable {
        /// The identifier, or `nil` if .NET refuses the text.
        let id: Int?
    }

    let words: [Case]
    let sentences: [Case]
    let checklistItems: [Case]

    static let all = shared("identifiers.json", as: DerivedIdentifiers.self)
}

/// An observation, whose parameter can be an identifier.
struct ObservationCase: Decodable {
    struct Meaning: Decodable {
        let type: String
        let parameter: Parameter?
    }

    enum Parameter: Decodable {
        case number(Int)
        case text(String)

        init(from decoder: any Decoder) throws {
            let container = try decoder.singleValueContainer()
            if let number = try? container.decode(Int.self) {
                self = .number(number)
            } else {
                self = .text(try container.decode(String.self))
            }
        }
    }

    let name: String
    let json: String
    /// What the JSON means, or `nil` if .NET refuses it.
    let reads: Meaning?

    private struct File: Decodable {
        let cases: [ObservationCase]
    }

    static let all = shared("observations.json", as: File.self).cases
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
