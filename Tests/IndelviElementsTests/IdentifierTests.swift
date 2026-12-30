import Foundation
import IndelviElements
import SharedCases
import Testing

typealias Identifier = Codable & CodingKeyRepresentable & CustomStringConvertible & Hashable & RawRepresentable<Int>

enum IdentifierKind: String, CaseIterable {
    case word, sentence
    case checklistItem = "checklist item"

    var type: any Identifier.Type {
        switch self {
        case .word: WordID.self
        case .sentence: SentenceID.self
        case .checklistItem: ChecklistItemID.self
        }
    }

    /// The end of the name of each type of observation that has this identifier.
    var observationSuffix: String {
        switch self {
        case .word: "Word"
        case .sentence: "Sentence"
        case .checklistItem: "ChecklistItem"
        }
    }

    var derived: [DerivedIdentifiers.Case] {
        switch self {
        case .word: DerivedIdentifiers.all.words
        case .sentence: DerivedIdentifiers.all.sentences
        case .checklistItem: DerivedIdentifiers.all.checklistItems
        }
    }
}

/// Runs each test for all three types, which must behave alike.
struct IdentifierTests {
    private static let number = 819_665_079_228

    @Test(arguments: IdentifierKind.allCases)
    func readsAndWritesWhatNETAccepts(_ kind: IdentifierKind) throws {
        let cases = ObservationMeaning.cases.filter { $0.reads?.type.hasSuffix(kind.observationSuffix) == true }
        try #require(!cases.isEmpty)
        for shared in cases {
            guard case .number(let number) = shared.reads?.parameter else {
                Issue.record("\(shared.name) has no identifier")
                continue
            }
            try expect(shared.json, has: NSDecimalNumber(decimal: number).intValue, as: kind.type)
        }
    }

    @Test(arguments: IdentifierKind.allCases)
    func refusesWhatNETRefuses(_ kind: IdentifierKind) throws {
        let cases = ObservationMeaning.cases.filter {
            $0.reads == nil && $0.name.contains("\(kind.rawValue) identifier")
        }
        try #require(cases.count >= 4)
        for shared in cases {
            refuse(shared.json, as: kind.type)
        }
    }

    @Test(arguments: IdentifierKind.allCases)
    func holdsEachIdentifierThatNETDerives(_ kind: IdentifierKind) throws {
        let numbers = kind.derived.compactMap(\.id)
        try #require(!numbers.isEmpty)
        for number in numbers {
            #expect(make(number, as: kind.type) == number)
        }
    }

    @Test(arguments: IdentifierKind.allCases)
    func hasTheSameLimitsAsNET(_ kind: IdentifierKind) {
        for number in [100_000_000_001, 999_999_999_999] {
            #expect(make(number, as: kind.type) == number)
        }
        for number in [Int.min, -Self.number, -1, 0, 1, 100_000_000_000, 1_000_000_000_000, Int.max] {
            #expect(make(number, as: kind.type) == nil)
        }
    }

    @Test(arguments: IdentifierKind.allCases)
    func refusesOtherJSON(_ kind: IdentifierKind) {
        let values = [
            "819665079228.5", "819665079228.00000000000001", "819665079227.99999999999999", "-819665079228", "1e-400",
            "1e999", "true", "{}", "[819665079228]",
        ]
        for value in values {
            refuse(#"{"p":\#(value)}"#, as: kind.type)
        }
    }

    @Test(arguments: IdentifierKind.allCases)
    func namesPropertiesOfADictionary(_ kind: IdentifierKind) throws {
        try expectDictionary(as: kind.type)
    }

    @Test(arguments: IdentifierKind.allCases)
    func readsAndWritesPropertyLists(_ kind: IdentifierKind) throws {
        try expectPropertyList(as: kind.type)
    }

    @Test(arguments: IdentifierKind.allCases)
    func keepsTheNumberOutOfErrors(_ kind: IdentifierKind) {
        let error = #expect(throws: DecodingError.self) { try read(#"{"p":4242}"#, as: kind.type) }
        #expect(!String(describing: error).contains("4242"))
    }

    @Test(arguments: IdentifierKind.allCases)
    func describesItselfByItsNumber(_ kind: IdentifierKind) {
        func description<ID: Identifier>(_: ID.Type) -> String? { ID(rawValue: Self.number).map { "\($0)" } }
        #expect(description(kind.type) == "819665079228")
    }

    private struct Observation<ID: Codable>: Codable {
        /// The parameter of an observation has this name in JSON.
        let p: ID
    }

    private func make<ID: Identifier>(_ number: Int, as _: ID.Type) -> Int? {
        ID(rawValue: number)?.rawValue
    }

    private func read<ID: Identifier>(_ json: String, as _: ID.Type) throws -> Int {
        try JSONDecoder().decode(Observation<ID>.self, from: Data(json.utf8)).p.rawValue
    }

    private func expect<ID: Identifier>(_ json: String, has number: Int, as _: ID.Type) throws {
        let observation = try JSONDecoder().decode(Observation<ID>.self, from: Data(json.utf8))
        #expect(observation.p.rawValue == number)
        #expect(String(decoding: try JSONEncoder().encode(observation), as: UTF8.self) == #"{"p":\#(number)}"#)
    }

    private func refuse(_ json: String, as type: any Identifier.Type) {
        #expect(throws: DecodingError.self, "\(json)") { try read(json, as: type) }
    }

    private func expectDictionary<ID: Identifier>(as _: ID.Type) throws {
        let counts = [try #require(ID(rawValue: Self.number)): 3]
        let json = #"{"819665079228":3}"#
        #expect(String(decoding: try JSONEncoder().encode(counts), as: UTF8.self) == json)
        #expect(try JSONDecoder().decode([ID: Int].self, from: Data(json.utf8)) == counts)
        for name in ["", "word", "100000000000", "+819665079228", "0819665079228", " 819665079228", "819665079228.0"] {
            #expect(throws: DecodingError.self, "\(name)") {
                try JSONDecoder().decode([ID: Int].self, from: Data(#"{"\#(name)":3}"#.utf8))
            }
        }
    }

    private func expectPropertyList<ID: Identifier>(as _: ID.Type) throws {
        let observation = Observation(p: try #require(ID(rawValue: Self.number)))
        let data = try PropertyListEncoder().encode(observation)
        #expect(try PropertyListDecoder().decode(Observation<ID>.self, from: data).p == observation.p)
        #expect(throws: DecodingError.self) {
            try PropertyListDecoder().decode(Observation<ID>.self, from: PropertyListEncoder().encode(["p": 4242]))
        }
    }
}
