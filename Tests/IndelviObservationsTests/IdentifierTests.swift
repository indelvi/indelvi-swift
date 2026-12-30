import Foundation
import IndelviObservations
import Testing

/// Checks what the shared cases don't: limits, dictionaries and text.
struct IdentifierTests {
    @Test func measuresHaveTheSameLimitsAsNET() {
        #expect(MeasureID(rawValue: 100_000_000_001)?.rawValue == 100_000_000_001)
        #expect(MeasureID(rawValue: 999_999_999_999)?.rawValue == 999_999_999_999)
        for number in [Int.min, -1, 0, 1, 100_000_000_000, 1_000_000_000_000, Int.max] {
            #expect(MeasureID(rawValue: number) == nil)
        }
    }

    @Test func observationsHaveTheSameLimitsAsNET() {
        #expect(ObservationID(rawValue: 1)?.rawValue == 1)
        #expect(ObservationID(rawValue: 9_007_199_254_740_991)?.rawValue == 9_007_199_254_740_991)
        for number in [Int.min, -1, 0, 9_007_199_254_740_992, Int.max] {
            #expect(ObservationID(rawValue: number) == nil)
        }
    }

    @Test func namePropertiesOfADictionary() throws {
        let measures = [try #require(MeasureID(rawValue: 203_189_995_833)): 3]
        let observations = [try #require(ObservationID(rawValue: 42)): 3]
        try expect(#"{"203189995833":3}"#, is: measures, and: ["100000000000", "+203189995833", "0203189995833"])
        try expect(#"{"42":3}"#, is: observations, and: ["0", "+42", "042", "9007199254740992"])
    }

    @Test func describeThemselvesByTheirNumbers() throws {
        #expect("\(try #require(MeasureID(rawValue: 203_189_995_833)))" == "203189995833")
        #expect("\(try #require(ObservationID(rawValue: 42)))" == "42")
    }

    private func expect<ID: Codable & CodingKeyRepresentable & Hashable>(
        _ json: String,
        is counts: [ID: Int],
        and refused: [String]
    ) throws {
        #expect(String(decoding: try JSONEncoder().encode(counts), as: UTF8.self) == json)
        #expect(try JSONDecoder().decode([ID: Int].self, from: Data(json.utf8)) == counts)
        for name in refused {
            #expect(throws: DecodingError.self, "\(name)") {
                try JSONDecoder().decode([ID: Int].self, from: Data(#"{"\#(name)":3}"#.utf8))
            }
        }
    }
}
