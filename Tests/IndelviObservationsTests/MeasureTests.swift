import Foundation
import IndelviObservations
import SharedCases
import Testing

/// The number of each type that .NET has without a word, and the type about a word that has the same rules.
private let twins: [(number: Int, name: String, word: MeasureType)] = [
    (101, "Binary", .binaryWord),
    (1001, "BehaviorFrequency", .behaviorFrequencyWord),
    (3001, "SpeechClarity", .speechClarityWord),
    (4001, "Completeness", .completenessWord),
]

struct MeasureTests {
    @Test(arguments: MeasureType.allCases)
    func readsTheSharedCases(_ type: MeasureType) throws {
        let cases = MeasureMeaning.cases.filter { $0.reads?.type.lowercased() == "\(type)".lowercased() }
        try #require(!cases.isEmpty)
        for shared in cases {
            try expect(shared.json, means: try #require(shared.reads), as: type)
        }
    }

    /// The rules of a measure depend on its values, and not on what it is about.
    @Test func appliesTheRulesOfTheTypesWithoutAWord() throws {
        var accepted = 0
        var refused = 0
        for (number, _, word) in twins {
            let start = #"{"type":\#(number),"#
            for shared in MeasureMeaning.cases where shared.json.hasPrefix(start) {
                let json = #"{"type":\#(word.rawValue),"# + shared.json.dropFirst(start.count)
                if let meaning = shared.reads {
                    try expect(json, means: meaning, as: word)
                    accepted += 1
                } else {
                    refuse(json, "\(shared.name)")
                    refused += 1
                }
            }
        }
        #expect(accepted >= 9)
        #expect(refused >= 2)
    }

    // .NET gives the same results for these.
    @Test(arguments: [
        #""sequence":10"#, #""sequence":4294967295"#, #""sequence":0,"unit":null,"extensive":false"#,
        #""note":{"unit":"s"}"#,
    ])
    func readsOptionalProperties(_ properties: String) throws {
        let measure = try read(json(adding: properties))
        #expect(measure.sequence == [10, 4_294_967_295].first { properties.contains("\($0)") } ?? 0)
    }

    @Test(arguments: [
        #""sequence":-1"#, #""sequence":4294967296"#, #""sequence":null"#, #""sequence":1.5"#, #""sequence":"1""#,
        #""unit":"min""#, #""unit":"""#, #""unit":1"#, #""extensive":true"#, #""extensive":1"#, #""extensive":null"#,
    ])
    func refusesOptionalProperties(_ properties: String) {
        refuse(json(adding: properties), "\(properties)")
    }

    @Test(arguments: ["type", "id", "uri", "level", "name", "statement"])
    func needsEachProperty(_ name: String) {
        refuse(json(changing: name, to: nil), "no \(name)")
        refuse(json(changing: name, to: "null"), "a null \(name)")
        refuse(json(changing: name, to: "true"), "\(name) as true")
    }

    @Test(arguments: [
        ("type", #""112""#), ("type", "112.5"), ("id", "100000000000"), ("id", "1000000000000"),
        ("id", #""100000000112""#), ("level", #""interval""#), ("level", #""ratio""#), ("level", #""absolute""#),
        ("level", #""Nominal""#), ("level", #""extensive_ratio""#), ("level", #""count""#), ("name", #""""#),
        ("name", #"" ""#), ("name", #""\t\u00A0\u3000""#), ("statement", #""""#), ("statement", #""\u2028""#),
    ])
    func refusesOtherValues(_ name: String, _ value: String) {
        refuse(json(changing: name, to: value), "\(name): \(value)")
    }

    @Test func readsARetiredLevelThatNoSharedCaseHas() throws {
        #expect(try read(json(changing: "level", to: #""cyclic_ratio""#)).level == .nominal)
    }

    @Test func createsAMeasureFromItsParts() throws {
        let measure = try read(json(adding: #""sequence":10"#))
        func copy(name: String = measure.name, statement: String = measure.statement, sequence: Int = 10) -> Measure? {
            Measure(
                id: measure.id,
                type: measure.type,
                uri: measure.uri,
                level: measure.level,
                name: name,
                statement: statement,
                sequence: sequence
            )
        }
        #expect(copy() == measure)
        #expect(copy(name: "") == nil)
        #expect(copy(statement: " \n") == nil)
        #expect(copy(sequence: -1) == nil)
        #expect(copy(sequence: 4_294_967_296) == nil)
    }

    @Test func leavesOutMeasuresOfUnknownTypes() throws {
        let cases = MeasureMeaning.cases.filter { $0.reads != nil }
        let known = cases.filter { $0.reads?.type.hasSuffix("Word") == true }
        let json = "[\(cases.map(\.json).joined(separator: ","))]"
        let measures = try JSONDecoder().decode([IfKnown<Measure>].self, from: Data(json.utf8))
        #expect(measures.count == cases.count)
        #expect(measures.compactMap(\.value?.id.rawValue) == known.compactMap(\.reads?.id))
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(IfKnown<Measure>.self, from: Data(self.json(changing: "id", to: "1").utf8))
        }
    }

    private func read(_ json: String) throws -> Measure {
        try JSONDecoder().decode(Measure.self, from: Data(json.utf8))
    }

    private func expect(_ json: String, means meaning: MeasureMeaning, as type: MeasureType) throws {
        let measure = try read(json)
        #expect(measure.type == type)
        #expect(measure.id.rawValue == meaning.id)
        #expect(measure.uri == meaning.uri)
        #expect(measure.level.rawValue == meaning.level)
        #expect(measure.name == meaning.name)
        #expect(measure.statement == meaning.statement)
        #expect(measure.sequence == meaning.sequence)
    }

    private func refuse(_ json: String, _ comment: Comment) {
        let error = #expect(throws: DecodingError.self, comment) { try read(json) }
        #expect(!String(describing: error).contains("says the word"), comment)
    }

    private func json(adding properties: String) -> String {
        json(changing: "", to: nil).dropLast() + ",\(properties)}"
    }

    /// The JSON of a measure, with another value for one property, or without the property if `value` is `nil`.
    private func json(changing name: String, to value: String?) -> String {
        let properties = [
            ("type", "112"), ("id", "100000000112"), ("uri", #""https://example.org/measures/binary-word""#),
            ("level", #""nominal""#), ("name", #""Says the word""#), ("statement", #""The learner says the word.""#),
        ]
        let texts = properties.compactMap { property -> String? in
            guard property.0 == name else { return #""\#(property.0)":\#(property.1)"# }
            return value.map { #""\#(name)":\#($0)"# }
        }
        return "{\(texts.joined(separator: ","))}"
    }
}
