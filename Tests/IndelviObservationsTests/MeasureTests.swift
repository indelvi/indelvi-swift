import Foundation
import IndelviObservations
import SharedCases
import Testing

struct MeasureTests {
    /// .NET refuses these and Swift doesn't, because `JSONDecoder` hides a repeated property and the order of properties.
    private static let differences: Set = [
        "the type twice", "the identifier twice", "the URI twice", "the level twice", "the name twice",
        "the statement twice", "the unit twice", "the type last",
    ]

    @Test(arguments: MeasureType.allCases)
    func readsWhatNETAccepts(_ type: MeasureType) throws {
        let cases = MeasureMeaning.cases.filter { $0.reads?.type.lowercased() == "\(type)".lowercased() }
        try #require(!cases.isEmpty)
        for shared in cases {
            let meaning = try #require(shared.reads)
            let measure = try read(shared.json)
            #expect(measure.type == type)
            #expect(measure.id.rawValue == meaning.id)
            #expect(measure.uri == meaning.uri)
            #expect(measure.level.rawValue == meaning.level, "\(shared.name)")
            #expect(measure.name == meaning.name)
            #expect(measure.statement == meaning.statement)
            #expect(measure.sequence == meaning.sequence, "\(shared.name)")
            #expect(measure.unit == meaning.unit, "\(shared.name)")
            #expect(measure.isExtensive == meaning.extensive, "\(shared.name)")
        }
    }

    @Test func refusesWhatNETRefuses() throws {
        let cases = MeasureMeaning.cases.filter { $0.reads == nil && !Self.differences.contains($0.name) }
        try #require(cases.count > 25)
        for shared in cases {
            refuse(shared.json, "\(shared.name)")
        }
    }

    @Test func readsSomeJSONThatNETRefuses() throws {
        let cases = MeasureMeaning.cases.filter { Self.differences.contains($0.name) }
        #expect(cases.count == Self.differences.count)
        for shared in cases {
            #expect(shared.reads == nil)
            #expect(throws: Never.self, "\(shared.name)") { try read(shared.json) }
        }
    }

    // .NET gives the results that the next three tests expect.
    @Test func hasNoLevelThatSaysMoreThanItsValues() throws {
        let measure = try read(json(adding: #""sequence":10"#))
        for type in MeasureType.allCases {
            let count = [MeasureType.count: 5, .amount: 4][type] ?? 2
            for (index, level) in MeasurementLevel.allCases.enumerated() {
                let copy = copy(of: measure, type: type, level: level)
                #expect((copy != nil) == (index < count), "\(type) at the \(level) level")
            }
        }
    }

    @Test func hasAUnitOrATotalOnlyAtSomeLevels() throws {
        let measure = try read(json(adding: #""sequence":10"#))
        for level in MeasurementLevel.allCases {
            let unit = copy(of: measure, type: .count, level: level, unit: "min")
            #expect(unit?.unit == ([.interval, .ratio].contains(level) ? "min" : nil), "\(level)")
            let total = copy(of: measure, type: .count, level: level, isExtensive: true)
            #expect(total?.isExtensive == ([.ratio, .absolute].contains(level) ? true : nil), "\(level)")
        }
    }

    @Test func hasAUnitOfASCIICharacters() throws {
        let measure = try read(json(adding: #""sequence":10"#))
        for unit in ["min", "!", "~", "m/s2", "[degF]", String(repeating: "a", count: 64)] {
            #expect(copy(of: measure, type: .amount, level: .ratio, unit: unit)?.unit == unit)
        }
        for unit in ["", " ", "min ", "\n", "\u{7F}", "\u{B5}m", String(repeating: "a", count: 65)] {
            #expect(copy(of: measure, type: .amount, level: .ratio, unit: unit) == nil, "\(unit)")
        }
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

    @Test(arguments: [
        ("level", #""scalar""#), ("level", #""ratio""#), ("name", #""""#), ("statement", #"" ""#), ("sequence", "-1"),
        ("sequence", "1.5"), ("unit", #""min""#), ("extensive", "true"),
    ])
    func namesThePropertyAtFault(_ name: String, _ value: String) throws {
        let isOptional = ["sequence", "unit", "extensive"].contains(name)
        let json = isOptional ? json(adding: #""\#(name)":\#(value)"#) : json(changing: name, to: value)
        let error = try #require(throws: DecodingError.self) { try read(json) }
        guard case .dataCorrupted(let context) = error else { throw error }
        #expect(context.codingPath.map(\.stringValue) == [name])
    }

    @Test func createsAMeasureFromItsParts() throws {
        let measure = try read(json(adding: #""sequence":10"#))
        #expect(copy(of: measure) == measure)
        #expect(copy(of: measure, name: "") == nil)
        #expect(copy(of: measure, statement: " \n") == nil)
        #expect(copy(of: measure, sequence: -1) == nil)
        #expect(copy(of: measure, sequence: 4_294_967_296) == nil)
    }

    @Test func leavesOutMeasuresOfUnknownTypes() throws {
        let known = MeasureMeaning.cases.filter { $0.reads != nil }
        let unknown = try #require(MeasureMeaning.cases.first { $0.name == "an unknown type" })
        // A new type can have other properties.
        let json = "[\(([unknown] + known).map(\.json).joined(separator: ",")),{\"type\":102}]"
        let measures = try JSONDecoder().decode([IfKnown<Measure>].self, from: Data(json.utf8))
        #expect(measures.count == known.count + 2)
        #expect(measures.compactMap(\.value?.id.rawValue) == known.compactMap(\.reads?.id))
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(IfKnown<Measure>.self, from: Data(self.json(changing: "id", to: "1").utf8))
        }
    }

    private func copy(
        of measure: Measure,
        type: MeasureType = .binaryWord,
        level: MeasurementLevel = .nominal,
        name: String = "Says the word",
        statement: String = "The learner says the word.",
        sequence: Int = 10,
        unit: String? = nil,
        isExtensive: Bool = false
    ) -> Measure? {
        Measure(
            id: measure.id,
            type: type,
            uri: measure.uri,
            level: level,
            name: name,
            statement: statement,
            sequence: sequence,
            unit: unit,
            isExtensive: isExtensive
        )
    }

    private func read(_ json: String) throws -> Measure {
        try JSONDecoder().decode(Measure.self, from: Data(json.utf8))
    }

    private func refuse(_ json: String, _ comment: Comment) {
        let error = #expect(throws: DecodingError.self, comment) { try read(json) }
        let text = String(describing: error)
        for part in ["the learner", "The learner", "Reading time", "example.org"] {
            #expect(!text.contains(part), comment)
        }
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
