extension SpeechSymbol {
    /// What a symbol stands for.
    public enum Kind: Hashable, Sendable {
        /// A consonant, such as `p`.
        case consonant
        /// A vowel, such as `i`.
        case vowel
        /// A mark that changes a sound, such as `ʰ`.
        case diacritic
        /// Stress, length, tone or a break, such as `ˈ`.
        case suprasegmental
    }
}
