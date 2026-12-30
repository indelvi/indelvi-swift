import Foundation
import IndelviObservations
import Testing

typealias Rating = CaseIterable & Codable & Comparable & Hashable & RawRepresentable<Int> & Sendable

enum RatingKind: CaseIterable {
    case behaviorFrequency, speechClarity, completeness

    var type: any Rating.Type {
        switch self {
        case .behaviorFrequency: BehaviorFrequency.self
        case .speechClarity: SpeechClarity.self
        case .completeness: Completeness.self
        }
    }

    var codes: [Int] {
        switch self {
        case .behaviorFrequency: [0, 10, 50, 90]
        case .speechClarity, .completeness: [10, 50, 90]
        }
    }
}

/// Runs each test for all the ratings, which must behave alike.
struct RatingTests {
    @Test(arguments: RatingKind.allCases)
    func readsAndWritesThePublishedCodes(_ kind: RatingKind) throws {
        try expectCodes(kind.codes, as: kind.type)
    }

    @Test(arguments: RatingKind.allCases)
    func refusesEveryOtherCode(_ kind: RatingKind) {
        for code in -1...256 where !kind.codes.contains(code) {
            refuse("[\(code)]", as: kind.type)
        }
    }

    @Test(arguments: RatingKind.allCases)
    func refusesOtherJSON(_ kind: RatingKind) {
        let values = [
            "null", #""10""#, "10.5", "true", "10.0000000000000001", "9.9999999999999999999", "1e-400",
        ]
        for value in values {
            refuse("[\(value)]", as: kind.type)
        }
    }

    @Test(arguments: RatingKind.allCases)
    func readsAndWritesPropertyLists(_ kind: RatingKind) throws {
        try expectPropertyList(as: kind.type)
    }

    @Test(arguments: RatingKind.allCases)
    func keepsTheCodeOutOfErrors(_ kind: RatingKind) {
        let error = #expect(throws: DecodingError.self) { try read("[4242]", as: kind.type) }
        #expect(!String(describing: error).contains("4242"))
    }

    private func read<R: Rating>(_ json: String, as _: R.Type) throws -> [Int] {
        try JSONDecoder().decode([R].self, from: Data(json.utf8)).map(\.rawValue)
    }

    private func refuse(_ json: String, as type: any Rating.Type) {
        #expect(throws: DecodingError.self, "\(json)") { try read(json, as: type) }
    }

    private func expectCodes<R: Rating>(_ codes: [Int], as _: R.Type) throws {
        let json = Data("[\(codes.map(String.init).joined(separator: ","))]".utf8)
        let ratings = try JSONDecoder().decode([R].self, from: json)
        #expect(ratings.map(\.rawValue) == codes)
        #expect(try JSONEncoder().encode(ratings) == json)
        #expect(R.allCases.shuffled().sorted() == ratings)
    }

    private func expectPropertyList<R: Rating>(as _: R.Type) throws {
        let ratings = Array(R.allCases)
        #expect(try PropertyListDecoder().decode([R].self, from: PropertyListEncoder().encode(ratings)) == ratings)
        #expect(throws: DecodingError.self) {
            try PropertyListDecoder().decode([R].self, from: PropertyListEncoder().encode([10.5]))
        }
    }
}
