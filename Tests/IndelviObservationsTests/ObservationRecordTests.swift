import Foundation
import IndelviElements
import IndelviObservations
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
            let (word, value) = parts(of: observation.answer)
            #expect(meaning.parameter == .number(Decimal(word.rawValue)))
            #expect(meaning.value == value)
            #expect(try write(observation) == sorted(shared.writes ?? shared.json), "\(shared.name)")
        }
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
        let cases = ObservationMeaning.cases.filter { $0.reads != nil }
        let known = cases.filter { $0.reads?.type.hasSuffix("Word") == true }
        let json = "[\(cases.map(\.json).joined(separator: ","))]"
        let observations = try JSONDecoder().decode([IfKnown<ObservationRecord>].self, from: Data(json.utf8))
        #expect(observations.count == cases.count)
        #expect(observations.compactMap(\.value?.id.rawValue) == known.compactMap(\.reads?.id))
        #expect(throws: DecodingError.self) { try read(cases.first { $0.reads?.type == "Binary" }?.json ?? "") }
    }

    @Test func refusesTheRestOfAListOnlyForAnUnknownType() throws {
        let start = #"{"d":112,"#
        for shared in ObservationMeaning.cases where shared.reads == nil && shared.json.hasPrefix(start) {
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
        let list = try PropertyListEncoder().encode(observation)
        #expect(try PropertyListDecoder().decode(ObservationRecord.self, from: list) == observation)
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
        let answers: [ObservationRecord.Answer] = [
            .binaryWord(Self.word, true), .behaviorFrequencyWord(Self.word, .never),
            .speechClarityWord(Self.word, .clear), .completenessWord(Self.word, .partial),
        ]
        #expect(answers.map(\.type) == MeasureType.allCases)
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

    private func write(_ observation: ObservationRecord) throws -> String {
        let encoder = JSONEncoder()
        encoder.outputFormatting = .sortedKeys
        return String(decoding: try encoder.encode(observation), as: UTF8.self)
    }

    /// Sorts the properties of an observation in compact JSON, whose values have no commas.
    private func sorted(_ json: String) -> String {
        "{\(json.dropFirst().dropLast().split(separator: ",").sorted().joined(separator: ","))}"
    }

    private func date(_ text: String) throws -> Date {
        let date = try Date(text, strategy: Date.ISO8601FormatStyle(includingFractionalSeconds: true))
        return Date(timeIntervalSince1970: (date.timeIntervalSince1970 * 1000).rounded() / 1000)
    }

    private func parts(of answer: ObservationRecord.Answer) -> (WordID, Scalar) {
        switch answer {
        case .binaryWord(let word, let value): (word, .flag(value))
        case .behaviorFrequencyWord(let word, let value): (word, .text("\(value)".capitalized))
        case .speechClarityWord(let word, let value): (word, .text("\(value)".capitalized))
        case .completenessWord(let word, let value): (word, .text("\(value)".capitalized))
        }
    }
}
