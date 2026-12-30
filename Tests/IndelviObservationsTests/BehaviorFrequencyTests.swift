import Foundation
import IndelviObservations
import Testing

struct BehaviorFrequencyTests {
    @Test func readsAndWritesThePublishedCodes() throws {
        let json = "[0,10,50,90]"
        let ratings = try JSONDecoder().decode([BehaviorFrequency].self, from: Data(json.utf8))
        #expect(ratings == [.never, .emerging, .developing, .achieved])
        #expect(String(decoding: try JSONEncoder().encode(ratings), as: UTF8.self) == json)
    }

    @Test func refusesEveryOtherCode() {
        let codes = Set(BehaviorFrequency.allCases.map(\.rawValue))
        for code in -1...256 where !codes.contains(code) {
            #expect(BehaviorFrequency(rawValue: code) == nil)
            #expect(throws: DecodingError.self) { try read("[\(code)]") }
        }
    }

    @Test func readsAndWritesPropertyLists() throws {
        let data = try PropertyListEncoder().encode(BehaviorFrequency.allCases)
        #expect(try PropertyListDecoder().decode([BehaviorFrequency].self, from: data) == BehaviorFrequency.allCases)
        #expect(throws: DecodingError.self) {
            try PropertyListDecoder().decode([BehaviorFrequency].self, from: PropertyListEncoder().encode([10.5]))
        }
    }

    @Test(arguments: [
        "[null]", #"["10"]"#, "[10.5]", "[true]", "[10.0000000000000001]", "[9.9999999999999999999]", "[1e-400]",
    ])
    func refusesOtherJSON(_ json: String) {
        #expect(throws: DecodingError.self) { try read(json) }
    }

    @Test func keepsTheCodeOutOfErrors() {
        let error = #expect(throws: DecodingError.self) { try read("[4242]") }
        #expect(!String(describing: error).contains("4242"))
    }

    @Test func ordersRatingsFromTheLowest() {
        #expect(BehaviorFrequency.allCases.shuffled().sorted() == [.never, .emerging, .developing, .achieved])
    }

    private func read(_ json: String) throws -> [BehaviorFrequency] {
        try JSONDecoder().decode([BehaviorFrequency].self, from: Data(json.utf8))
    }
}
