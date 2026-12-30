import Foundation
import IndelviSpeech
import SharedCases
import Testing

struct SpeechSoundTests {
    @Test(arguments: SpeechReading.cases)
    func readsWhatNETReads(_ reading: SpeechReading) throws {
        let sound = SpeechSound(reading.text)
        let json = try JSONEncoder().encode(reading.text)
        guard let expected = reading.sound else {
            #expect(sound == nil)
            #expect(throws: DecodingError.self) { try JSONDecoder().decode(SpeechSound.self, from: json) }
            return
        }
        #expect(sound.map { hex("\($0)") } == hex(expected))
        #expect(sound.map(typeName) == reading.type ?? "none")
        #expect(try JSONDecoder().decode(SpeechSound.self, from: json) == sound)
    }

    @Test func readsAndWritesTheSoundsInObservations() throws {
        let cases = ObservationMeaning.cases.filter { $0.reads?.type.hasSuffix("SpeechSound") == true }
        #expect(cases.count >= 20)
        for shared in cases {
            guard case .text(let expected) = shared.reads?.parameter else {
                Issue.record("\(shared.name) has no sound")
                continue
            }
            let observation = try JSONDecoder().decode(Observation.self, from: Data(shared.json.utf8))
            #expect(hex("\(observation.p)") == hex(expected), "\(shared.name)")

            // .NET escapes characters that Swift doesn't, so this compares what the JSON means.
            let written = try JSONDecoder().decode([String: String].self, from: JSONEncoder().encode(observation))
            #expect(written.mapValues(hex) == ["p": hex(expected)], "\(shared.name)")
        }
    }

    @Test func refusesTheSoundsInObservationsThatNETRefuses() {
        let cases = ObservationMeaning.cases.filter { $0.reads == nil && $0.json.contains(#""d":111,"#) }
        #expect(cases.count >= 8)
        for shared in cases {
            #expect(throws: DecodingError.self, "\(shared.name)") {
                try JSONDecoder().decode(Observation.self, from: Data(shared.json.utf8))
            }
        }
    }

    @Test func tellsApartTextThatSwiftCountsAsEqual() throws {
        let tildeFirst = try #require(SpeechSound("a\u{303}\u{325}"))
        let ringFirst = try #require(SpeechSound("a\u{325}\u{303}"))
        #expect("\(tildeFirst)" == "\(ringFirst)")
        #expect(tildeFirst != ringFirst)
        #expect(tildeFirst.symbols == [.openFrontUnrounded, .nasalized, .voiceless])
        #expect(ringFirst.symbols == [.openFrontUnrounded, .voiceless, .nasalized])
    }

    @Test func refusesLongText() {
        #expect(SpeechSound(String(repeating: "p", count: 1_000_000)) == nil)
        #expect(SpeechSound("a" + String(repeating: "\u{303}", count: 1_000_000)) == nil)
    }

    @Test func namesPropertiesOfADictionary() throws {
        let counts: [SpeechSound: Int] = [.voicelessPalatalFricative: 3]
        let json = Data("{\"\u{E7}\":3}".utf8)
        #expect(try JSONEncoder().encode(counts) == json)
        #expect(try JSONDecoder().decode([SpeechSound: Int].self, from: json) == counts)
        #expect(try JSONDecoder().decode([SpeechSound: Int].self, from: Data("{\"c\u{327}\":3}".utf8)) == counts)
        for name in ["", "g", "\u{E9}", "ppppppppp"] {
            #expect(throws: DecodingError.self, "\(name)") {
                try JSONDecoder().decode([SpeechSound: Int].self, from: Data(#"{"\#(name)":3}"#.utf8))
            }
        }
    }

    @Test func readsAndWritesPropertyLists() throws {
        let observation = Observation(p: .openCentralUnroundedVowel)
        for format in [PropertyListSerialization.PropertyListFormat.binary, .xml] {
            let encoder = PropertyListEncoder()
            encoder.outputFormat = format
            let read = try PropertyListDecoder().decode(Observation.self, from: encoder.encode(observation))
            #expect(read.p == observation.p)
        }
    }

    @Test func keepsTheTextOutOfErrors() {
        for value in [#""4242""#, "4242", #"["4242"]"#] {
            let error = #expect(throws: DecodingError.self) {
                try JSONDecoder().decode(Observation.self, from: Data(#"{"p":\#(value)}"#.utf8))
            }
            #expect(!String(describing: error).contains("4242"), "\(value)")
        }
    }

    private struct Observation: Codable {
        /// The parameter of an observation has this name in JSON.
        let p: SpeechSound
    }
}

/// The code points of the text, because Swift counts some different characters as equal.
func hex(_ text: String) -> String {
    text.unicodeScalars.map { String($0.value, radix: 16) }.joined(separator: " ")
}

func typeName(_ sound: SpeechSound) -> String {
    switch sound.type {
    case .consonant: "Consonant"
    case .vowel: "Vowel"
    case nil: "none"
    }
}
