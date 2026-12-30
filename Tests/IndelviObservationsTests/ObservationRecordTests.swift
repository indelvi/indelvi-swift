import Foundation
import IndelviElements
import IndelviObservations
import IndelviSpeech
import Observation
import SharedCases
import Testing

/// Fails to compile if the library has a type called `Observation`.
@Observable private final class ViewModel {
    var last: ObservationRecord?
}

struct ObservationRecordTests {
    /// .NET refuses these and Swift doesn't, because `JSONDecoder` hides a repeated property and the order of properties.
    private static let differences: Set = [
        "the type twice", "the identifier twice", "the time twice", "the recording time twice", "the measure twice",
        "the parameter twice", "the value twice", "the value twice, once with its name escaped", "two different values",
        "the type last",
    ]

    @Test(arguments: MeasureType.allCases)
    func readsAndWritesWhatNETAccepts(_ type: MeasureType) throws {
        let cases = ObservationMeaning.cases.filter { $0.reads?.type.lowercased() == "\(type)".lowercased() }
        try #require(cases.count >= 2)
        for shared in cases {
            let meaning = try #require(shared.reads)
            let observation = try read(shared.json)
            #expect(observation.answer.type == type)
            #expect(observation.id.rawValue == meaning.id)
            #expect(observation.measureID.rawValue == meaning.measure)
            #expect(observation.time == (try date(meaning.time)), "\(shared.name)")
            #expect(observation.recorded == (try meaning.recorded.map(date)), "\(shared.name)")
            #expect(try parts(of: observation.answer) == [meaning.parameter, meaning.value].compactMap(\.self))
            // .NET keeps a zero at the end of an amount.
            let json = sorted(shared.writes ?? shared.json).replacing("1.50", with: "1.5")
            #expect(try write(observation) == json, "\(shared.name)")
            let list = try PropertyListEncoder().encode(observation)
            #expect(try PropertyListDecoder().decode(ObservationRecord.self, from: list) == observation)
        }
    }

    @Test func hasTheTypesOfNET() throws {
        let types = try ObservationMeaning.cases.filter { $0.reads != nil }.map { shared in
            let number = try #require(shared.json.firstMatch(of: /"d": ?([0-9]+)/)?.1)
            return "\(number) \(shared.reads?.type.lowercased() ?? "")"
        }
        #expect(Set(types) == Set(MeasureType.allCases.map { "\($0.rawValue) \("\($0)".lowercased())" }))
    }

    @Test func refusesWhatNETRefuses() throws {
        let cases = ObservationMeaning.cases.filter { $0.reads == nil && !Self.differences.contains($0.name) }
        try #require(cases.count > 90)
        for shared in cases {
            let error = #expect(throws: DecodingError.self, "\(shared.name)") { try read(shared.json) }
            let text = String(describing: error)
            for number in shared.json.split(whereSeparator: { !$0.isNumber }) where number.count > 2 {
                #expect(!text.contains(number), "\(shared.name)")
            }
        }
    }

    @Test func readsSomeJSONThatNETRefuses() throws {
        let cases = ObservationMeaning.cases.filter { Self.differences.contains($0.name) }
        #expect(cases.count == Self.differences.count)
        for shared in cases {
            #expect(shared.reads == nil)
            #expect(throws: Never.self, "\(shared.name)") { try read(shared.json) }
        }
    }

    @Test func leavesOutObservationsOfUnknownTypes() throws {
        let known = ObservationMeaning.cases.filter { $0.reads != nil }
        let unknown = try #require(ObservationMeaning.cases.first { $0.name == "an unknown type" })
        // A new type can have other properties.
        let json = "[\(([unknown] + known).map(\.json).joined(separator: ",")),{\"d\":102}]"
        let observations = try JSONDecoder().decode([IfKnown<ObservationRecord>].self, from: Data(json.utf8))
        #expect(observations.count == known.count + 2)
        #expect(observations.compactMap(\.value?.id.rawValue) == known.compactMap(\.reads?.id))
    }

    @Test func refusesTheRestOfAListOnlyForAnUnknownType() throws {
        for shared in ObservationMeaning.cases where shared.reads == nil && shared.name != "an unknown type" {
            guard !Self.differences.contains(shared.name) else { continue }
            #expect(throws: DecodingError.self, "\(shared.name)") {
                try JSONDecoder().decode([IfKnown<ObservationRecord>].self, from: Data("[\(shared.json)]".utf8))
            }
        }
        // The unknown type is inside the item here, so nothing says that the rest of the item is right.
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(IfKnown<[ObservationRecord]>.self, from: Data(#"[{"d":102}]"#.utf8))
        }
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(IfKnown<[String: ObservationRecord]>.self, from: Data(#"{"a":{"d":102}}"#.utf8))
        }
    }

    @Test func writesTheTypeFirst() throws {
        let observation = try ObservationRecord(
            id: #require(ObservationID(rawValue: 42)),
            measureID: #require(MeasureID(rawValue: 203_189_995_833)),
            answer: .speechClarityWord(Self.word, .clear),
            time: date("2026-01-01T09:30:15.250Z"),
            recorded: date("2026-01-02T09:30:15.250Z")
        )
        let json = #"{"d":3012,"i":42,"m":203189995833,"p":819665079228,"r":1767346215250,"t":1767259815250,"v":90}"#
        #expect(try write(observation) == json)
        #expect(try read(json) == observation)
    }

    @Test func recordsAnAnswerNow() throws {
        let now = try date("2026-01-01T09:30:15.250Z")
        let measure = try measure(of: .speechClarityWord)
        let answer = ObservationRecord.Answer.speechClarityWord(Self.word, .developing)
        let observation = try ObservationRecord(measure: measure, answer: answer, now: now)
        #expect(observation.measureID == measure.id)
        #expect(observation.answer == answer)
        #expect(observation.time == now)
        #expect(observation.recorded == nil)
        let others = try (0..<100).map { _ in try ObservationRecord(measure: measure, answer: answer).id }
        #expect(Set(others).count == 100)
    }

    @Test func recordsAnEarlierAnswer() throws {
        let now = try date("2026-01-01T09:30:15.250Z")
        let time = try date("2025-12-24T10:00:00.000Z")
        let observation = try record(at: time, now: now)
        #expect(observation.time == time)
        #expect(observation.recorded == now)
        #expect(try record(at: now, now: now).recorded == now)
        #expect(try record(at: now + 60, now: now).time == now + 60)
        #expect(throws: ObservationError.timeAfterRecording) { try record(at: now + 60.001, now: now) }
    }

    @Test func refusesTimesOutsideTheYears2000To9999() throws {
        let first = try date("2000-01-01T00:00:00.000Z")
        let last = try date("9999-12-31T23:59:59.999Z")
        #expect(try record(at: nil, now: first).time == first)
        #expect(try record(at: nil, now: last).time == last)
        for time in [first - 0.001, last + 0.001, .distantPast, Date(timeIntervalSince1970: .nan)] {
            #expect(throws: ObservationError.timeOutOfRange) { try record(at: nil, now: time) }
            #expect(throws: ObservationError.timeOutOfRange) { try record(at: time, now: last) }
        }
        #expect(throws: ObservationError.timeOutOfRange) { try record(at: first, now: last + 0.001) }
        #expect(throws: ObservationError.timeOutOfRange) {
            try record(at: first, now: Date(timeIntervalSince1970: .infinity))
        }
    }

    @Test func cutsATimeToTheMillisecond() throws {
        let time = try date("2026-01-01T09:30:15.250Z")
        for part in [0, 0.000_001, 0.000_5, 0.000_499, 0.000_999] {
            #expect(try record(at: nil, now: time + part).time == time)
        }
        #expect(try record(at: nil, now: time - 0.000_001).time == (try date("2026-01-01T09:30:15.249Z")))
    }

    @Test func keepsEveryMillisecond() throws {
        // The precision of a date changes at some of these.
        let starts = [
            946_684_800_000, 978_307_199_000, 1_073_741_820_000, 1_099_511_627_000, 1_515_178_100_000,
            1_767_259_815_000, 2_147_483_640_000, 253_402_300_700_000,
        ]
        for start in starts {
            for number in start..<(start + 10_000) {
                let time = Date(timeIntervalSince1970: Double(number) / 1000)
                let copy = try record(at: nil, now: time).time
                guard copy == time else {
                    Issue.record("\(number) became \(copy.timeIntervalSince1970 * 1000)")
                    return
                }
            }
        }
    }

    @Test func refusesAnAnswerToAnotherTypeOfMeasure() throws {
        let answers = try MeasureType.allCases.map { type in
            let start = #"{"d":\#(type.rawValue),"#
            let shared = ObservationMeaning.cases.first { $0.reads != nil && $0.json.hasPrefix(start) }
            return try read(try #require(shared).json).answer
        }
        for type in MeasureType.allCases {
            let measure = try measure(of: type)
            for answer in answers {
                if answer.type == type {
                    #expect(try ObservationRecord(measure: measure, answer: answer).answer == answer)
                } else {
                    #expect(throws: ObservationError.wrongMeasure) {
                        try ObservationRecord(measure: measure, answer: answer)
                    }
                }
            }
        }
    }

    @Test func recordsACount() throws {
        let measure = try measure(of: .count)
        for count in [0, 1, 9_007_199_254_740_991] {
            #expect(try ObservationRecord(measure: measure, answer: .count(count)).answer == .count(count))
        }
        for count in [Int.min, -1, 9_007_199_254_740_992, Int.max] {
            #expect(throws: ObservationError.valueOutOfRange) {
                try ObservationRecord(measure: measure, answer: .count(count))
            }
        }
    }

    // .NET stores the same amounts.
    @Test(arguments: [
        ("0", "0"), ("0.1", "0.1"), ("1500", "1500"), ("123456789.123456789", "123456789.123456789"),
        ("0.1234567890123456789012345678", "0.1234567890123456789012345678"),
        ("0.12345678901234567890123456785", "0.1234567890123456789012345678"),
        ("0.12345678901234567890123456775", "0.1234567890123456789012345678"),
        ("0.123456789012345678901234567851", "0.1234567890123456789012345679"),
        ("7.9228162514264337593543950335", "7.9228162514264337593543950335"),
        ("7.9228162514264337593543950336", "7.922816251426433759354395034"),
        ("1.66666666666666666666666666666666666666", "1.6666666666666666666666666667"),
        ("0.00000000000000000000000000005", "0"), ("-0.00000000000000000000000000001", "0"),
        ("999999999999.9999999999999999", "999999999999.9999999999999999"),
        ("999999999999.99999999999999994", "999999999999.9999999999999999"),
    ])
    func keepsTheDigitsOfAnAmountThatNETKeeps(_ text: String, _ stored: String) throws {
        let amount = try #require(Decimal(string: stored))
        let answer = ObservationRecord.Answer.amount(try #require(Decimal(string: text)))
        let observation = try ObservationRecord(measure: measure(of: .amount), answer: answer)
        #expect(observation.answer == .amount(amount))
        let start = #"{"d":2010,"i":42,"t":1767259815250,"m":100000002010,"v":"#
        #expect(try read(start + text + "}").answer == .amount(amount))
        #expect(try write(observation).hasSuffix(#""v":\#(stored)}"#))
    }

    @Test func refusesAnAmountThatNETRefuses() throws {
        let texts = [
            "-0.1", "-0.0000000000000000000000000001", "1000000000000", "999999999999.99999999999999995", "1e40",
            "12345678901234567890123456789012345678",
        ]
        let measure = try measure(of: .amount)
        for amount in try texts.map({ try #require(Decimal(string: $0)) }) + [.nan, .greatestFiniteMagnitude] {
            #expect(throws: ObservationError.valueOutOfRange, "\(amount)") {
                try ObservationRecord(measure: measure, answer: .amount(amount))
            }
        }
        for text in texts + ["1e400", "true", "null"] {
            let json = #"{"d":2010,"i":42,"t":1767259815250,"m":100000002010,"v":\#(text)}"#
            let error = #expect(throws: DecodingError.self, "\(text)") { try read(json) }
            #expect(!String(describing: error).contains(text), "\(text)")
        }
    }

    @Test(arguments: [
        ("v", 2010, "-1", 1_767_259_815_250), ("v", 2010, "true", 1_767_259_815_250),
        ("v", 2001, "-1", 1_767_259_815_250),
        ("v", 2001, "1.5", 1_767_259_815_250), ("t", 2001, "1", 0),
    ])
    func namesThePropertyAtFault(_ name: String, _ type: Int, _ value: String, _ time: Int) throws {
        let json = #"{"d":\#(type),"i":42,"t":\#(time),"m":100000002010,"v":\#(value)}"#
        let error = try #require(throws: DecodingError.self) { try read(json) }
        guard case .dataCorrupted(let context) = error else { throw error }
        #expect(context.codingPath.map(\.stringValue) == [name])
    }

    @Test func worksInAnObservableClass() throws {
        let model = ViewModel()
        model.last = try record(at: nil, now: .now)
        #expect(model.last != nil)
    }

    private static let word = WordID(rawValue: 819_665_079_228) ?? { fatalError("The word has no identifier") }()

    private func measure(of type: MeasureType) throws -> Measure {
        let id = try #require(MeasureID(rawValue: 203_189_995_833))
        let uri = "https://example.org/measures/word"
        let statement = "The learner says the word."
        return try #require(
            Measure(id: id, type: type, uri: uri, level: .ordinal, name: "A word", statement: statement)
        )
    }

    private func record(at time: Date?, now: Date) throws -> ObservationRecord {
        try ObservationRecord(
            measure: measure(of: .binaryWord),
            answer: .binaryWord(Self.word, true),
            time: time,
            now: now
        )
    }

    private func read(_ json: String) throws -> ObservationRecord {
        try JSONDecoder().decode(ObservationRecord.self, from: Data(json.utf8))
    }

    /// Writes an observation, with an escape for each character that .NET escapes.
    private func write(_ observation: ObservationRecord) throws -> String {
        let encoder = JSONEncoder()
        encoder.outputFormatting = .sortedKeys
        let json = String(decoding: try encoder.encode(observation), as: UTF8.self)
        return json.unicodeScalars.map { character in
            guard !character.isASCII else { return "\(character)" }
            let digits = String(character.value, radix: 16, uppercase: true)
            return #"\u"# + String(repeating: "0", count: 4 - digits.count) + digits
        }.joined()
    }

    /// Sorts the properties of an observation in compact JSON, whose values have no commas.
    private func sorted(_ json: String) -> String {
        "{\(json.dropFirst().dropLast().split(separator: ",").sorted().joined(separator: ","))}"
    }

    private func date(_ text: String) throws -> Date {
        let date = try Date(text, strategy: Date.ISO8601FormatStyle(includingFractionalSeconds: true))
        return Date(timeIntervalSince1970: (date.timeIntervalSince1970 * 1000).rounded() / 1000)
    }

    /// The item and the value of an answer, as the shared cases have them.
    private func parts(of answer: ObservationRecord.Answer) throws -> [Scalar] {
        let content = try #require(Mirror(reflecting: answer).children.first?.value)
        let tuple = Mirror(reflecting: content)
        return try (tuple.displayStyle == .tuple ? tuple.children.map(\.value) : [content]).map { part in
            switch part {
            case let flag as Bool: .flag(flag)
            case let sound as SpeechSound: .text("\(sound)")
            case is BehaviorFrequency, is SpeechClarity, is Completeness: .text("\(part)".capitalized)
            default: .number(try #require(Decimal(string: "\(part)")))
            }
        }
    }
}
