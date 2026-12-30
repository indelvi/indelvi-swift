public import Foundation

/// A sound that tells one word from another in a language, such as the first sounds of "pin" and "bin".
public struct Phoneme: Hashable, Sendable {
    /// The language that has the phoneme.
    public let language: Locale.LanguageCode
    /// The sound that stands for the phoneme.
    public let abstraction: SpeechSound
    /// The sounds that people also pronounce the phoneme with, in the order of their code points.
    public let allophones: [SpeechSound]
}
