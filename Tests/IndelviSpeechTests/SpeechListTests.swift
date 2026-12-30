import Foundation
import IndelviSpeech
import SharedCases
import Testing

/// Compares each list in the library with the one that .NET tests.
struct SpeechListTests {
    @Test func hasTheSymbolsOfNET() {
        let expected = SpeechList.all.symbols.map { [hex($0.symbol), firstLetterLowercased($0.name), kind($0.kind)] }
        let actual = SpeechSymbol.allCases.map { [hex(String($0.rawValue)), "\($0)", kind($0.kind)] }
        #expect(!expected.isEmpty)
        #expect(actual == expected)
    }

    @Test func hasTheSoundsOfNET() {
        let expected = SpeechList.all.sounds.map { [hex($0.sound), $0.type] }
        let actual = SpeechSound.all.map { [hex("\($0)"), typeName($0)] }
        #expect(!expected.isEmpty)
        #expect(actual == expected)
        #expect(Set(SpeechSound.all).count == expected.count)
    }

    @Test func hasTheEnglishPhonemesOfNET() {
        let expected = SpeechList.all.phonemes.map {
            [$0.language, hex($0.abstraction), $0.type] + $0.allophones.map(hex)
        }
        let actual = Phoneme.English.all.map {
            [$0.language.identifier, hex("\($0.abstraction)"), typeName($0.abstraction)]
                + $0.allophones.map { hex("\($0)") }
        }
        #expect(!expected.isEmpty)
        #expect(actual == expected)
    }

    @Test func readsTheTextOfEachSound() {
        let phonemes = Phoneme.English.all.flatMap { [$0.abstraction] + $0.allophones }
        for sound in SpeechSound.all + phonemes {
            #expect(SpeechSound("\(sound)") == sound)
        }
    }

    @Test func namesSoundsAndPhonemes() {
        #expect(SpeechSound.voicelessPostalveolarAffricate == SpeechSound("t\u{361}\u{283}"))
        #expect(SpeechSound.openCentralUnroundedVowel == SpeechSound("a\u{308}"))
        #expect(Phoneme.English.ch.abstraction == .voicelessPostalveolarAffricate)
        #expect(Phoneme.English.kh.abstraction == .voicelessVelarFricative)
        #expect(Phoneme.English.p.allophones == [SpeechSound("p\u{2B0}")])
    }

    private func firstLetterLowercased(_ name: String) -> String {
        name.prefix(1).lowercased() + name.dropFirst()
    }

    private func kind(_ name: String?) -> String { name ?? "none" }

    private func kind(_ kind: SpeechSymbol.Kind?) -> String {
        switch kind {
        case .consonant: "Consonant"
        case .vowel: "Vowel"
        case .diacritic: "Diacritic"
        case .suprasegmental: "Suprasegmental"
        case nil: "none"
        }
    }
}
