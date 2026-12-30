// Written by eng/speech-sounds.ts from test-data/indelvi-dotnet/speech-sounds.json. Do not edit it.
//
// The symbols and their names are adapted from The Unicode Cookbook for Linguists. See THIRD-PARTY-NOTICES.txt.
import Foundation

/// A symbol of the International Phonetic Alphabet that a speech sound can have.
///
/// The raw value is its character. Another character that looks the same is not a symbol.
public enum SpeechSymbol: Unicode.Scalar, CaseIterable, Hashable, Sendable {
    /// `a`, U+0061.
    case openFrontUnrounded = "a"
    /// `æ`, U+00E6.
    case raisedOpenFrontUnrounded = "\u{E6}"
    /// `ɐ`, U+0250.
    case loweredSchwa = "\u{250}"
    /// `ɑ`, U+0251.
    case openBackUnrounded = "\u{251}"
    /// `ɒ`, U+0252.
    case openBackRounded = "\u{252}"
    /// `b`, U+0062.
    case voicedBilabialPlosive = "b"
    /// `ʙ`, U+0299.
    case voicedBilabialTrill = "\u{299}"
    /// `ɓ`, U+0253.
    case voicedBilabialImplosive = "\u{253}"
    /// `c`, U+0063.
    case voicelessPalatalPlosive = "c"
    /// `ç`, U+00E7.
    case voicelessPalatalFricative = "\u{E7}"
    /// `ɕ`, U+0255.
    case voicelessAlveoloPalatalFricative = "\u{255}"
    /// `d`, U+0064.
    case voicedAlveolarPlosive = "d"
    /// `ð`, U+00F0.
    case voicedDentalFricative = "\u{F0}"
    /// `ɖ`, U+0256.
    case voicedRetroflexPlosive = "\u{256}"
    /// `ɗ`, U+0257.
    case voicedDentalAlveolarImplosive = "\u{257}"
    /// `e`, U+0065.
    case closeMidFrontUnrounded = "e"
    /// `ə`, U+0259.
    case midCentralSchwa = "\u{259}"
    /// `ɛ`, U+025B.
    case openMidFrontUnrounded = "\u{25B}"
    /// `ɘ`, U+0258.
    case closeMidCentralUnrounded = "\u{258}"
    /// `ɜ`, U+025C.
    case openMidCentralUnrounded = "\u{25C}"
    /// `ɞ`, U+025E.
    case openMidCentralRounded = "\u{25E}"
    /// `f`, U+0066.
    case voicelessLabiodentalFricative = "f"
    /// `ɡ`, U+0261.
    case voicedVelarPlosive = "\u{261}"
    /// `ɢ`, U+0262.
    case voicedUvularPlosive = "\u{262}"
    /// `ɠ`, U+0260.
    case voicedVelarImplosive = "\u{260}"
    /// `ʛ`, U+029B.
    case voicedUvularImplosive = "\u{29B}"
    /// `ɤ`, U+0264.
    case closeMidBackUnrounded = "\u{264}"
    /// `ɣ`, U+0263.
    case voicedVelarFricative = "\u{263}"
    /// `h`, U+0068.
    case voicelessGlottalFricative = "h"
    /// `ħ`, U+0127.
    case voicelessPharyngealFricative = "\u{127}"
    /// `ʜ`, U+029C.
    case voicelessEpiglottalFricative = "\u{29C}"
    /// `ɦ`, U+0266.
    case voicedGlottalFricative = "\u{266}"
    /// `ɧ`, U+0267.
    case simultaneousVoicelessPostalveolarVelarFricative = "\u{267}"
    /// `ɥ`, U+0265.
    case voicedLabialPalatalApproximant = "\u{265}"
    /// `i`, U+0069.
    case closeFrontUnrounded = "i"
    /// `ɪ`, U+026A.
    case laxCloseFrontUnrounded = "\u{26A}"
    /// `ɨ`, U+0268.
    case closeCentralUnrounded = "\u{268}"
    /// `j`, U+006A.
    case voicedPalatalApproximant = "j"
    /// `ʝ`, U+029D.
    case voicedPalatalFricative = "\u{29D}"
    /// `ɟ`, U+025F.
    case voicedPalatalPlosive = "\u{25F}"
    /// `ʄ`, U+0284.
    case voicedPalatalImplosive = "\u{284}"
    /// `k`, U+006B.
    case voicelessVelarPlosive = "k"
    /// `l`, U+006C.
    case voicedAlveolarLateralApproximant = "l"
    /// `ʟ`, U+029F.
    case voicedVelarLateralApproximant = "\u{29F}"
    /// `ɬ`, U+026C.
    case voicelessAlveolarLateralFricative = "\u{26C}"
    /// `ɭ`, U+026D.
    case voicedRetroflexLateralApproximant = "\u{26D}"
    /// `ɮ`, U+026E.
    case voicedAlveolarLateralFricative = "\u{26E}"
    /// `ʎ`, U+028E.
    case voicedPalatalLateralApproximant = "\u{28E}"
    /// `m`, U+006D.
    case voicedBilabialNasal = "m"
    /// `ɱ`, U+0271.
    case voicedLabiodentalNasal = "\u{271}"
    /// `n`, U+006E.
    case voicedAlveolarNasal = "n"
    /// `ɴ`, U+0274.
    case voicedUvularNasal = "\u{274}"
    /// `ɲ`, U+0272.
    case voicedPalatalNasal = "\u{272}"
    /// `ɳ`, U+0273.
    case voicedRetroflexNasal = "\u{273}"
    /// `ŋ`, U+014B.
    case voicedVelarNasal = "\u{14B}"
    /// `o`, U+006F.
    case closeMidBackRounded = "o"
    /// `ø`, U+00F8.
    case closeMidFrontRounded = "\u{F8}"
    /// `œ`, U+0153.
    case openMidFrontRounded = "\u{153}"
    /// `ɶ`, U+0276.
    case openFrontRounded = "\u{276}"
    /// `ɔ`, U+0254.
    case openMidBackRounded = "\u{254}"
    /// `ɵ`, U+0275.
    case closeMidCentralRounded = "\u{275}"
    /// `p`, U+0070.
    case voicelessBilabialPlosive = "p"
    /// `ɸ`, U+0278.
    case voicelessBilabialFricative = "\u{278}"
    /// `q`, U+0071.
    case voicelessUvularPlosive = "q"
    /// `r`, U+0072.
    case voicedAlveolarTrill = "r"
    /// `ʀ`, U+0280.
    case voicedUvularTrill = "\u{280}"
    /// `ɹ`, U+0279.
    case voicedAlveolarApproximant = "\u{279}"
    /// `ɺ`, U+027A.
    case voicedAlveolarLateralFlap = "\u{27A}"
    /// `ɻ`, U+027B.
    case voicedRetroflexApproximant = "\u{27B}"
    /// `ɽ`, U+027D.
    case voicedRetroflexTap = "\u{27D}"
    /// `ɾ`, U+027E.
    case voicedAlveolarTap = "\u{27E}"
    /// `ʁ`, U+0281.
    case voicedUvularFricative = "\u{281}"
    /// `s`, U+0073.
    case voicelessAlveolarFricative = "s"
    /// `ʂ`, U+0282.
    case voicelessRetroflexFricative = "\u{282}"
    /// `ʃ`, U+0283.
    case voicelessPostalveolarFricative = "\u{283}"
    /// `t`, U+0074.
    case voicelessAlveolarPlosive = "t"
    /// `ʈ`, U+0288.
    case voicelessRetroflexPlosive = "\u{288}"
    /// `u`, U+0075.
    case closeBackRounded = "u"
    /// `ʉ`, U+0289.
    case closeCentralRounded = "\u{289}"
    /// `ɯ`, U+026F.
    case closeBackUnrounded = "\u{26F}"
    /// `ɰ`, U+0270.
    case voicedVelarApproximant = "\u{270}"
    /// `ʊ`, U+028A.
    case laxCloseBackRounded = "\u{28A}"
    /// `v`, U+0076.
    case voicedLabiodentalFricative = "v"
    /// `ʋ`, U+028B.
    case voicedLabiodentalApproximant = "\u{28B}"
    /// `ⱱ`, U+2C71.
    case voicedLabiodentalFlap = "\u{2C71}"
    /// `ʌ`, U+028C.
    case openMidBackUnrounded = "\u{28C}"
    /// `w`, U+0077.
    case voicedLabialVelarApproximant = "w"
    /// `ʍ`, U+028D.
    case voicelessLabialVelarFricative = "\u{28D}"
    /// `x`, U+0078.
    case voicelessVelarFricative = "x"
    /// `y`, U+0079.
    case closeFrontRounded = "y"
    /// `ʏ`, U+028F.
    case laxCloseFrontRounded = "\u{28F}"
    /// `z`, U+007A.
    case voicedAlveolarFricative = "z"
    /// `ʐ`, U+0290.
    case voicedRetroflexFricative = "\u{290}"
    /// `ʑ`, U+0291.
    case voicedAlveoloPalatalFricative = "\u{291}"
    /// `ʒ`, U+0292.
    case voicedPostalveolarFricative = "\u{292}"
    /// `ʔ`, U+0294.
    case voicelessGlottalPlosive = "\u{294}"
    /// `ʕ`, U+0295.
    case voicedPharyngealFricative = "\u{295}"
    /// `ʡ`, U+02A1.
    case epiglottalPlosive = "\u{2A1}"
    /// `ʢ`, U+02A2.
    case voicedEpiglottalFricative = "\u{2A2}"
    /// `ǀ`, U+01C0.
    case voicelessDentalClick = "\u{1C0}"
    /// `ǁ`, U+01C1.
    case voicelessAlveolarLateralClick = "\u{1C1}"
    /// `ǂ`, U+01C2.
    case voicelessPalatoalveolarClick = "\u{1C2}"
    /// `ǃ`, U+01C3.
    case voicelessPostalveolarClick = "\u{1C3}"
    /// `ʘ`, U+0298.
    case voicelessBilabialClick = "\u{298}"
    /// `β`, U+03B2.
    case voicedBilabialFricative = "\u{3B2}"
    /// `θ`, U+03B8.
    case voicelessDentalFricative = "\u{3B8}"
    /// `χ`, U+03C7.
    case voicelessUvularFricative = "\u{3C7}"
    /// `◌̴`, U+0334.
    case velarizedOrPharyngealized = "\u{334}"
    /// `◌̼`, U+033C.
    case linguolabial = "\u{33C}"
    /// `◌̪`, U+032A.
    case dental = "\u{32A}"
    /// `◌̻`, U+033B.
    case laminal = "\u{33B}"
    /// `◌̺`, U+033A.
    case apical = "\u{33A}"
    /// `◌̟`, U+031F.
    case advanced = "\u{31F}"
    /// `◌̠`, U+0320.
    case retracted = "\u{320}"
    /// `◌̝`, U+031D.
    case raised = "\u{31D}"
    /// `◌̞`, U+031E.
    case lowered = "\u{31E}"
    /// `◌̘`, U+0318.
    case advancedTongueRoot = "\u{318}"
    /// `◌̙`, U+0319.
    case retractedTongueRoot = "\u{319}"
    /// `◌̜`, U+031C.
    case lessRounded = "\u{31C}"
    /// `◌̹`, U+0339.
    case moreRounded = "\u{339}"
    /// `◌̬`, U+032C.
    case voiced = "\u{32C}"
    /// `◌̥`, U+0325.
    case voiceless = "\u{325}"
    /// `◌̰`, U+0330.
    case creakyVoiced = "\u{330}"
    /// `◌̤`, U+0324.
    case breathyVoiced = "\u{324}"
    /// `◌̩`, U+0329.
    case syllabic = "\u{329}"
    /// `◌̯`, U+032F.
    case nonSyllabic = "\u{32F}"
    /// `◌̃`, U+0303.
    case nasalized = "\u{303}"
    /// `◌̈`, U+0308.
    case centralized = "\u{308}"
    /// `◌̽`, U+033D.
    case midCentralized = "\u{33D}"
    /// `◌̆`, U+0306.
    case extraShort = "\u{306}"
    /// `◌̚`, U+031A.
    case noAudibleRelease = "\u{31A}"
    /// `˞`, U+02DE.
    case rhotacized = "\u{2DE}"
    /// `ˡ`, U+02E1.
    case lateralRelease = "\u{2E1}"
    /// `ⁿ`, U+207F.
    case nasalRelease = "\u{207F}"
    /// `ʷ`, U+02B7.
    case labialized = "\u{2B7}"
    /// `ʲ`, U+02B2.
    case palatalized = "\u{2B2}"
    /// `ˠ`, U+02E0.
    case velarized = "\u{2E0}"
    /// `ˤ`, U+02E4.
    case pharyngealized = "\u{2E4}"
    /// `ʰ`, U+02B0.
    case aspirated = "\u{2B0}"
    /// `ʼ`, U+02BC.
    case ejective = "\u{2BC}"
    /// `ː`, U+02D0.
    case long = "\u{2D0}"
    /// `ˑ`, U+02D1.
    case halfLong = "\u{2D1}"
    /// `◌͡`, U+0361.
    case tieBar = "\u{361}"
    /// `ˈ`, U+02C8.
    case primaryStress = "\u{2C8}"
    /// `ˌ`, U+02CC.
    case secondaryStress = "\u{2CC}"
    /// `˥`, U+02E5.
    case extraHighTone = "\u{2E5}"
    /// `˦`, U+02E6.
    case highTone = "\u{2E6}"
    /// `˧`, U+02E7.
    case midTone = "\u{2E7}"
    /// `˨`, U+02E8.
    case lowTone = "\u{2E8}"
    /// `˩`, U+02E9.
    case extraLowTone = "\u{2E9}"
    /// `ꜛ`, U+A71B.
    case upstep = "\u{A71B}"
    /// `ꜜ`, U+A71C.
    case downstep = "\u{A71C}"
    /// `↑`, U+2191.
    case globalRiseUp = "\u{2191}"
    /// `↓`, U+2193.
    case globalFallDown = "\u{2193}"
    /// `↗`, U+2197.
    case globalRiseUpRight = "\u{2197}"
    /// `↘`, U+2198.
    case globalFallDownRight = "\u{2198}"
    /// A space, U+0020.
    case wordBreak = " "
    /// `.`, U+002E.
    case syllableBreak = "."
    /// `|`, U+007C.
    case minorGroupBreakFoot = "|"
    /// `‖`, U+2016.
    case majorGroupBreakIntonation = "\u{2016}"
    /// `‿`, U+203F.
    case linkingAbsenceOfABreak = "\u{203F}"

    /// What the symbol stands for, or `nil` for the ejective mark, the tie bar and the word break.
    public var kind: Kind? {
        switch self {
        case .openFrontUnrounded,
            .raisedOpenFrontUnrounded,
            .loweredSchwa,
            .openBackUnrounded,
            .openBackRounded,
            .closeMidFrontUnrounded,
            .midCentralSchwa,
            .openMidFrontUnrounded,
            .closeMidCentralUnrounded,
            .openMidCentralUnrounded,
            .openMidCentralRounded,
            .closeMidBackUnrounded,
            .closeFrontUnrounded,
            .laxCloseFrontUnrounded,
            .closeCentralUnrounded,
            .closeMidBackRounded,
            .closeMidFrontRounded,
            .openMidFrontRounded,
            .openFrontRounded,
            .openMidBackRounded,
            .closeMidCentralRounded,
            .closeBackRounded,
            .closeCentralRounded,
            .closeBackUnrounded,
            .laxCloseBackRounded,
            .openMidBackUnrounded,
            .closeFrontRounded,
            .laxCloseFrontRounded:
            .vowel
        case .voicedBilabialPlosive,
            .voicedBilabialTrill,
            .voicedBilabialImplosive,
            .voicelessPalatalPlosive,
            .voicelessPalatalFricative,
            .voicelessAlveoloPalatalFricative,
            .voicedAlveolarPlosive,
            .voicedDentalFricative,
            .voicedRetroflexPlosive,
            .voicedDentalAlveolarImplosive,
            .voicelessLabiodentalFricative,
            .voicedVelarPlosive,
            .voicedUvularPlosive,
            .voicedVelarImplosive,
            .voicedUvularImplosive,
            .voicedVelarFricative,
            .voicelessGlottalFricative,
            .voicelessPharyngealFricative,
            .voicelessEpiglottalFricative,
            .voicedGlottalFricative,
            .simultaneousVoicelessPostalveolarVelarFricative,
            .voicedLabialPalatalApproximant,
            .voicedPalatalApproximant,
            .voicedPalatalFricative,
            .voicedPalatalPlosive,
            .voicedPalatalImplosive,
            .voicelessVelarPlosive,
            .voicedAlveolarLateralApproximant,
            .voicedVelarLateralApproximant,
            .voicelessAlveolarLateralFricative,
            .voicedRetroflexLateralApproximant,
            .voicedAlveolarLateralFricative,
            .voicedPalatalLateralApproximant,
            .voicedBilabialNasal,
            .voicedLabiodentalNasal,
            .voicedAlveolarNasal,
            .voicedUvularNasal,
            .voicedPalatalNasal,
            .voicedRetroflexNasal,
            .voicedVelarNasal,
            .voicelessBilabialPlosive,
            .voicelessBilabialFricative,
            .voicelessUvularPlosive,
            .voicedAlveolarTrill,
            .voicedUvularTrill,
            .voicedAlveolarApproximant,
            .voicedAlveolarLateralFlap,
            .voicedRetroflexApproximant,
            .voicedRetroflexTap,
            .voicedAlveolarTap,
            .voicedUvularFricative,
            .voicelessAlveolarFricative,
            .voicelessRetroflexFricative,
            .voicelessPostalveolarFricative,
            .voicelessAlveolarPlosive,
            .voicelessRetroflexPlosive,
            .voicedVelarApproximant,
            .voicedLabiodentalFricative,
            .voicedLabiodentalApproximant,
            .voicedLabiodentalFlap,
            .voicedLabialVelarApproximant,
            .voicelessLabialVelarFricative,
            .voicelessVelarFricative,
            .voicedAlveolarFricative,
            .voicedRetroflexFricative,
            .voicedAlveoloPalatalFricative,
            .voicedPostalveolarFricative,
            .voicelessGlottalPlosive,
            .voicedPharyngealFricative,
            .epiglottalPlosive,
            .voicedEpiglottalFricative,
            .voicelessDentalClick,
            .voicelessAlveolarLateralClick,
            .voicelessPalatoalveolarClick,
            .voicelessPostalveolarClick,
            .voicelessBilabialClick,
            .voicedBilabialFricative,
            .voicelessDentalFricative,
            .voicelessUvularFricative:
            .consonant
        case .velarizedOrPharyngealized,
            .linguolabial,
            .dental,
            .laminal,
            .apical,
            .advanced,
            .retracted,
            .raised,
            .lowered,
            .advancedTongueRoot,
            .retractedTongueRoot,
            .lessRounded,
            .moreRounded,
            .voiced,
            .voiceless,
            .creakyVoiced,
            .breathyVoiced,
            .syllabic,
            .nonSyllabic,
            .nasalized,
            .centralized,
            .midCentralized,
            .noAudibleRelease,
            .rhotacized,
            .lateralRelease,
            .nasalRelease,
            .labialized,
            .palatalized,
            .velarized,
            .pharyngealized,
            .aspirated:
            .diacritic
        case .extraShort,
            .long,
            .halfLong,
            .primaryStress,
            .secondaryStress,
            .extraHighTone,
            .highTone,
            .midTone,
            .lowTone,
            .extraLowTone,
            .upstep,
            .downstep,
            .globalRiseUp,
            .globalFallDown,
            .globalRiseUpRight,
            .globalFallDownRight,
            .syllableBreak,
            .minorGroupBreakFoot,
            .majorGroupBreakIntonation,
            .linkingAbsenceOfABreak:
            .suprasegmental
        case .ejective,
            .tieBar,
            .wordBreak:
            nil
        }
    }
}

extension SpeechSound {
    /// The consonant `p`.
    public static let voicelessBilabialPlosive = SpeechSound(.voicelessBilabialPlosive)
    /// The consonant `b`.
    public static let voicedBilabialPlosive = SpeechSound(.voicedBilabialPlosive)
    /// The consonant `m`.
    public static let voicedBilabialNasal = SpeechSound(.voicedBilabialNasal)
    /// The consonant `ʙ`.
    public static let voicedBilabialTrill = SpeechSound(.voicedBilabialTrill)
    /// The consonant `ɸ`.
    public static let voicelessBilabialFricative = SpeechSound(.voicelessBilabialFricative)
    /// The consonant `β`.
    public static let voicedBilabialFricative = SpeechSound(.voicedBilabialFricative)
    /// The consonant `ɱ`.
    public static let voicedLabiodentalNasal = SpeechSound(.voicedLabiodentalNasal)
    /// The consonant `ⱱ`.
    public static let voicedLabiodentalFlap = SpeechSound(.voicedLabiodentalFlap)
    /// The consonant `f`.
    public static let voicelessLabiodentalFricative = SpeechSound(.voicelessLabiodentalFricative)
    /// The consonant `v`.
    public static let voicedLabiodentalFricative = SpeechSound(.voicedLabiodentalFricative)
    /// The consonant `ʋ`.
    public static let voicedLabiodentalApproximant = SpeechSound(.voicedLabiodentalApproximant)
    /// The consonant `t`.
    public static let voicelessAlveolarPlosive = SpeechSound(.voicelessAlveolarPlosive)
    /// The consonant `d`.
    public static let voicedAlveolarPlosive = SpeechSound(.voicedAlveolarPlosive)
    /// The consonant `n`.
    public static let voicedAlveolarNasal = SpeechSound(.voicedAlveolarNasal)
    /// The consonant `r`.
    public static let voicedAlveolarTrill = SpeechSound(.voicedAlveolarTrill)
    /// The consonant `ɾ`.
    public static let voicedAlveolarTap = SpeechSound(.voicedAlveolarTap)
    /// The consonant `θ`.
    public static let voicelessDentalFricative = SpeechSound(.voicelessDentalFricative)
    /// The consonant `ð`.
    public static let voicedDentalFricative = SpeechSound(.voicedDentalFricative)
    /// The consonant `s`.
    public static let voicelessAlveolarFricative = SpeechSound(.voicelessAlveolarFricative)
    /// The consonant `z`.
    public static let voicedAlveolarFricative = SpeechSound(.voicedAlveolarFricative)
    /// The consonant `ʃ`.
    public static let voicelessPostalveolarFricative = SpeechSound(.voicelessPostalveolarFricative)
    /// The consonant `t͡ʃ`.
    public static let voicelessPostalveolarAffricate = SpeechSound(
        .voicelessAlveolarPlosive, .tieBar, .voicelessPostalveolarFricative
    )
    /// The consonant `ʒ`.
    public static let voicedPostalveolarFricative = SpeechSound(.voicedPostalveolarFricative)
    /// The consonant `ɹ̠`.
    public static let voicedPostalveolarApproximant = SpeechSound(.voicedAlveolarApproximant, .retracted)
    /// The consonant `d͡ʒ`.
    public static let voicedPostalveolarAffricate = SpeechSound(
        .voicedAlveolarPlosive, .tieBar, .voicedPostalveolarFricative
    )
    /// The consonant `ɬ`.
    public static let voicelessAlveolarLateralFricative = SpeechSound(.voicelessAlveolarLateralFricative)
    /// The consonant `ɮ`.
    public static let voicedAlveolarLateralFricative = SpeechSound(.voicedAlveolarLateralFricative)
    /// The consonant `ɹ`.
    public static let voicedAlveolarApproximant = SpeechSound(.voicedAlveolarApproximant)
    /// The consonant `l`.
    public static let voicedAlveolarLateralApproximant = SpeechSound(.voicedAlveolarLateralApproximant)
    /// The consonant `ʈ`.
    public static let voicelessRetroflexPlosive = SpeechSound(.voicelessRetroflexPlosive)
    /// The consonant `ɖ`.
    public static let voicedRetroflexPlosive = SpeechSound(.voicedRetroflexPlosive)
    /// The consonant `ɳ`.
    public static let voicedRetroflexNasal = SpeechSound(.voicedRetroflexNasal)
    /// The consonant `ɽ`.
    public static let voicedRetroflexTap = SpeechSound(.voicedRetroflexTap)
    /// The consonant `ʂ`.
    public static let voicelessRetroflexFricative = SpeechSound(.voicelessRetroflexFricative)
    /// The consonant `ʐ`.
    public static let voicedRetroflexFricative = SpeechSound(.voicedRetroflexFricative)
    /// The consonant `ɻ`.
    public static let voicedRetroflexApproximant = SpeechSound(.voicedRetroflexApproximant)
    /// The consonant `ɭ`.
    public static let voicedRetroflexLateralApproximant = SpeechSound(.voicedRetroflexLateralApproximant)
    /// The consonant `c`.
    public static let voicelessPalatalPlosive = SpeechSound(.voicelessPalatalPlosive)
    /// The consonant `ɟ`.
    public static let voicedPalatalPlosive = SpeechSound(.voicedPalatalPlosive)
    /// The consonant `ɲ`.
    public static let voicedPalatalNasal = SpeechSound(.voicedPalatalNasal)
    /// The consonant `ç`.
    public static let voicelessPalatalFricative = SpeechSound(.voicelessPalatalFricative)
    /// The consonant `ʝ`.
    public static let voicedPalatalFricative = SpeechSound(.voicedPalatalFricative)
    /// The consonant `j`.
    public static let voicedPalatalApproximant = SpeechSound(.voicedPalatalApproximant)
    /// The consonant `ʎ`.
    public static let voicedPalatalLateralApproximant = SpeechSound(.voicedPalatalLateralApproximant)
    /// The consonant `k`.
    public static let voicelessVelarPlosive = SpeechSound(.voicelessVelarPlosive)
    /// The consonant `ɡ`.
    public static let voicedVelarPlosive = SpeechSound(.voicedVelarPlosive)
    /// The consonant `ŋ`.
    public static let voicedVelarNasal = SpeechSound(.voicedVelarNasal)
    /// The consonant `x`.
    public static let voicelessVelarFricative = SpeechSound(.voicelessVelarFricative)
    /// The consonant `ɣ`.
    public static let voicedVelarFricative = SpeechSound(.voicedVelarFricative)
    /// The consonant `w`.
    public static let voicedLabialVelarApproximant = SpeechSound(.voicedLabialVelarApproximant)
    /// The consonant `ʍ`.
    public static let voicelessLabialVelarFricative = SpeechSound(.voicelessLabialVelarFricative)
    /// The consonant `ɰ`.
    public static let voicedVelarApproximant = SpeechSound(.voicedVelarApproximant)
    /// The consonant `ʟ`.
    public static let voicedVelarLateralApproximant = SpeechSound(.voicedVelarLateralApproximant)
    /// The consonant `q`.
    public static let voicelessUvularPlosive = SpeechSound(.voicelessUvularPlosive)
    /// The consonant `ɢ`.
    public static let voicedUvularPlosive = SpeechSound(.voicedUvularPlosive)
    /// The consonant `ɴ`.
    public static let voicedUvularNasal = SpeechSound(.voicedUvularNasal)
    /// The consonant `ʀ`.
    public static let voicedUvularTrill = SpeechSound(.voicedUvularTrill)
    /// The consonant `χ`.
    public static let voicelessUvularFricative = SpeechSound(.voicelessUvularFricative)
    /// The consonant `ʁ`.
    public static let voicedUvularFricative = SpeechSound(.voicedUvularFricative)
    /// The consonant `ħ`.
    public static let voicelessPharyngealFricative = SpeechSound(.voicelessPharyngealFricative)
    /// The consonant `ʕ`.
    public static let voicedPharyngealFricative = SpeechSound(.voicedPharyngealFricative)
    /// The consonant `ʔ`.
    public static let voicelessGlottalPlosive = SpeechSound(.voicelessGlottalPlosive)
    /// The consonant `h`.
    public static let voicelessGlottalFricative = SpeechSound(.voicelessGlottalFricative)
    /// The consonant `ɦ`.
    public static let voicedGlottalFricative = SpeechSound(.voicedGlottalFricative)
    /// The vowel `i`.
    public static let closeFrontUnroundedVowel = SpeechSound(.closeFrontUnrounded)
    /// The vowel `y`.
    public static let closeFrontRoundedVowel = SpeechSound(.closeFrontRounded)
    /// The vowel `ɪ`.
    public static let nearCloseNearFrontUnrounded = SpeechSound(.laxCloseFrontUnrounded)
    /// The vowel `ʏ`.
    public static let nearCloseNearFrontRounded = SpeechSound(.laxCloseFrontRounded)
    /// The vowel `e`.
    public static let closeMidFrontUnroundedVowel = SpeechSound(.closeMidFrontUnrounded)
    /// The vowel `ø`.
    public static let closeMidFrontRoundedVowel = SpeechSound(.closeMidFrontRounded)
    /// The vowel `ɛ`.
    public static let openMidFrontUnroundedVowel = SpeechSound(.openMidFrontUnrounded)
    /// The vowel `œ`.
    public static let openMidFrontRoundedVowel = SpeechSound(.openMidFrontRounded)
    /// The vowel `æ`.
    public static let nearOpenFrontUnroundedVowel = SpeechSound(.raisedOpenFrontUnrounded)
    /// The vowel `a`.
    public static let openFrontUnroundedVowel = SpeechSound(.openFrontUnrounded)
    /// The vowel `ɶ`.
    public static let openFrontRoundedVowel = SpeechSound(.openFrontRounded)
    /// The vowel `ɨ`.
    public static let closeCentralUnroundedVowel = SpeechSound(.closeCentralUnrounded)
    /// The vowel `ʉ`.
    public static let closeCentralRoundedVowel = SpeechSound(.closeCentralRounded)
    /// The vowel `ɘ`.
    public static let closeMidCentralUnroundedVowel = SpeechSound(.closeMidCentralUnrounded)
    /// The vowel `ɵ`.
    public static let closeMidCentralRoundedVowel = SpeechSound(.closeMidCentralRounded)
    /// The vowel `ə`.
    public static let midCentralVowel = SpeechSound(.midCentralSchwa)
    /// The vowel `ɜ`.
    public static let openMidCentralUnroundedVowel = SpeechSound(.openMidCentralUnrounded)
    /// The vowel `ɞ`.
    public static let openMidCentralRoundedVowel = SpeechSound(.openMidCentralRounded)
    /// The vowel `ɐ`.
    public static let nearOpenCentralUnroundedVowel = SpeechSound(.loweredSchwa)
    /// The vowel `ä`.
    public static let openCentralUnroundedVowel = SpeechSound(.openFrontUnrounded, .centralized)
    /// The vowel `ɯ`.
    public static let closeBackUnroundedVowel = SpeechSound(.closeBackUnrounded)
    /// The vowel `u`.
    public static let closeBackRoundedVowel = SpeechSound(.closeBackRounded)
    /// The vowel `ʊ`.
    public static let nearCloseNearBackRoundedVowel = SpeechSound(.laxCloseBackRounded)
    /// The vowel `ɤ`.
    public static let closeMidBackUnroundedVowel = SpeechSound(.closeMidBackUnrounded)
    /// The vowel `o`.
    public static let closeMidBackRoundedVowel = SpeechSound(.closeMidBackRounded)
    /// The vowel `ʌ`.
    public static let openMidBackUnroundedVowel = SpeechSound(.openMidBackUnrounded)
    /// The vowel `ɔ`.
    public static let openMidBackRoundedVowel = SpeechSound(.openMidBackRounded)
    /// The vowel `ɑ`.
    public static let openBackUnroundedVowel = SpeechSound(.openBackUnrounded)
    /// The vowel `ɒ`.
    public static let openBackRoundedVowel = SpeechSound(.openBackRounded)

    /// Every sound that has a name here, then the eight diphthongs of British English.
    ///
    /// An app can use other sounds too, such as `pʰ`.
    public static let all: [SpeechSound] = [
        .voicelessBilabialPlosive,
        .voicedBilabialPlosive,
        .voicedBilabialNasal,
        .voicedBilabialTrill,
        .voicelessBilabialFricative,
        .voicedBilabialFricative,
        .voicedLabiodentalNasal,
        .voicedLabiodentalFlap,
        .voicelessLabiodentalFricative,
        .voicedLabiodentalFricative,
        .voicedLabiodentalApproximant,
        .voicelessAlveolarPlosive,
        .voicedAlveolarPlosive,
        .voicedAlveolarNasal,
        .voicedAlveolarTrill,
        .voicedAlveolarTap,
        .voicelessDentalFricative,
        .voicedDentalFricative,
        .voicelessAlveolarFricative,
        .voicedAlveolarFricative,
        .voicelessPostalveolarFricative,
        .voicelessPostalveolarAffricate,
        .voicedPostalveolarFricative,
        .voicedPostalveolarApproximant,
        .voicedPostalveolarAffricate,
        .voicelessAlveolarLateralFricative,
        .voicedAlveolarLateralFricative,
        .voicedAlveolarApproximant,
        .voicedAlveolarLateralApproximant,
        .voicelessRetroflexPlosive,
        .voicedRetroflexPlosive,
        .voicedRetroflexNasal,
        .voicedRetroflexTap,
        .voicelessRetroflexFricative,
        .voicedRetroflexFricative,
        .voicedRetroflexApproximant,
        .voicedRetroflexLateralApproximant,
        .voicelessPalatalPlosive,
        .voicedPalatalPlosive,
        .voicedPalatalNasal,
        .voicelessPalatalFricative,
        .voicedPalatalFricative,
        .voicedPalatalApproximant,
        .voicedPalatalLateralApproximant,
        .voicelessVelarPlosive,
        .voicedVelarPlosive,
        .voicedVelarNasal,
        .voicelessVelarFricative,
        .voicedVelarFricative,
        .voicedLabialVelarApproximant,
        .voicelessLabialVelarFricative,
        .voicedVelarApproximant,
        .voicedVelarLateralApproximant,
        .voicelessUvularPlosive,
        .voicedUvularPlosive,
        .voicedUvularNasal,
        .voicedUvularTrill,
        .voicelessUvularFricative,
        .voicedUvularFricative,
        .voicelessPharyngealFricative,
        .voicedPharyngealFricative,
        .voicelessGlottalPlosive,
        .voicelessGlottalFricative,
        .voicedGlottalFricative,
        .closeFrontUnroundedVowel,
        .closeFrontRoundedVowel,
        .nearCloseNearFrontUnrounded,
        .nearCloseNearFrontRounded,
        .closeMidFrontUnroundedVowel,
        .closeMidFrontRoundedVowel,
        .openMidFrontUnroundedVowel,
        .openMidFrontRoundedVowel,
        .nearOpenFrontUnroundedVowel,
        .openFrontUnroundedVowel,
        .openFrontRoundedVowel,
        .closeCentralUnroundedVowel,
        .closeCentralRoundedVowel,
        .closeMidCentralUnroundedVowel,
        .closeMidCentralRoundedVowel,
        .midCentralVowel,
        .openMidCentralUnroundedVowel,
        .openMidCentralRoundedVowel,
        .nearOpenCentralUnroundedVowel,
        .openCentralUnroundedVowel,
        .closeBackUnroundedVowel,
        .closeBackRoundedVowel,
        .nearCloseNearBackRoundedVowel,
        .closeMidBackUnroundedVowel,
        .closeMidBackRoundedVowel,
        .openMidBackUnroundedVowel,
        .openMidBackRoundedVowel,
        .openBackUnroundedVowel,
        .openBackRoundedVowel,
        SpeechSound(.openFrontUnrounded, .laxCloseFrontUnrounded),
        SpeechSound(.openFrontUnrounded, .laxCloseBackRounded),
        SpeechSound(.openMidBackRounded, .laxCloseFrontUnrounded),
        SpeechSound(.closeMidFrontUnrounded, .laxCloseFrontUnrounded),
        SpeechSound(.midCentralSchwa, .laxCloseBackRounded),
        SpeechSound(.laxCloseFrontUnrounded, .midCentralSchwa),
        SpeechSound(.closeMidFrontUnrounded, .midCentralSchwa),
        SpeechSound(.laxCloseBackRounded, .midCentralSchwa),
    ]
}

extension Phoneme {
    /// The English phonemes, named by common spellings.
    public enum English {
        /// The phoneme /m/.
        public static let m = Phoneme(
            language: "en",
            abstraction: .voicedBilabialNasal,
            allophones: [.voicedLabiodentalNasal]
        )
        /// The phoneme /p/.
        public static let p = Phoneme(
            language: "en",
            abstraction: .voicelessBilabialPlosive,
            allophones: [SpeechSound(.voicelessBilabialPlosive, .aspirated)]
        )
        /// The phoneme /b/.
        public static let b = Phoneme(
            language: "en",
            abstraction: .voicedBilabialPlosive,
            allophones: [SpeechSound(.voicedBilabialPlosive, .voiceless)]
        )
        /// The phoneme /f/.
        public static let f = Phoneme(
            language: "en",
            abstraction: .voicelessLabiodentalFricative,
            allophones: [.voicelessBilabialFricative]
        )
        /// The phoneme /v/.
        public static let v = Phoneme(
            language: "en",
            abstraction: .voicedLabiodentalFricative,
            allophones: [SpeechSound(.voicedLabiodentalFricative, .voiceless), .voicedBilabialFricative]
        )
        /// The phoneme /θ/.
        public static let th = Phoneme(
            language: "en",
            abstraction: .voicelessDentalFricative,
            allophones: [SpeechSound(.voicelessAlveolarPlosive, .dental, .aspirated)]
        )
        /// The phoneme /ð/.
        public static let dh = Phoneme(
            language: "en",
            abstraction: .voicedDentalFricative,
            allophones: []
        )
        /// The phoneme /n/.
        public static let n = Phoneme(
            language: "en",
            abstraction: .voicedAlveolarNasal,
            allophones: []
        )
        /// The phoneme /t/.
        public static let t = Phoneme(
            language: "en",
            abstraction: .voicelessAlveolarPlosive,
            allophones: [SpeechSound(.voicelessAlveolarPlosive, .aspirated)]
        )
        /// The phoneme /d/.
        public static let d = Phoneme(
            language: "en",
            abstraction: .voicedAlveolarPlosive,
            allophones: [SpeechSound(.voicedAlveolarPlosive, .voiceless), .voicedAlveolarTap]
        )
        /// The phoneme /s/.
        public static let s = Phoneme(
            language: "en",
            abstraction: .voicelessAlveolarFricative,
            allophones: []
        )
        /// The phoneme /z/.
        public static let z = Phoneme(
            language: "en",
            abstraction: .voicedAlveolarFricative,
            allophones: []
        )
        /// The phoneme /l/.
        public static let l = Phoneme(
            language: "en",
            abstraction: .voicedAlveolarLateralApproximant,
            allophones: [.voicelessAlveolarLateralFricative]
        )
        /// The phoneme /t͡ʃ/.
        public static let ch = Phoneme(
            language: "en",
            abstraction: .voicelessPostalveolarAffricate,
            allophones: [SpeechSound(.voicelessAlveolarPlosive, .voicelessPostalveolarFricative)]
        )
        /// The phoneme /d͡ʒ/.
        public static let j = Phoneme(
            language: "en",
            abstraction: .voicedPostalveolarAffricate,
            allophones: [SpeechSound(.voicedAlveolarPlosive, .voicedPostalveolarFricative)]
        )
        /// The phoneme /ʃ/.
        public static let sh = Phoneme(
            language: "en",
            abstraction: .voicelessPostalveolarFricative,
            allophones: []
        )
        /// The phoneme /ʒ/.
        public static let zh = Phoneme(
            language: "en",
            abstraction: .voicedPostalveolarFricative,
            allophones: []
        )
        /// The phoneme /ɹ̠/.
        public static let r = Phoneme(
            language: "en",
            abstraction: .voicedPostalveolarApproximant,
            allophones: [
                .voicedAlveolarTrill,
                .voicedAlveolarApproximant,
                .voicedRetroflexApproximant,
                .voicedAlveolarTap,
                .voicedUvularFricative,
            ]
        )
        /// The phoneme /j/.
        public static let y = Phoneme(
            language: "en",
            abstraction: .voicedPalatalApproximant,
            allophones: []
        )
        /// The phoneme /ŋ/.
        public static let ng = Phoneme(
            language: "en",
            abstraction: .voicedVelarNasal,
            allophones: []
        )
        /// The phoneme /k/.
        public static let k = Phoneme(
            language: "en",
            abstraction: .voicelessVelarPlosive,
            allophones: [SpeechSound(.voicelessVelarPlosive, .aspirated)]
        )
        /// The phoneme /ɡ/.
        public static let g = Phoneme(
            language: "en",
            abstraction: .voicedVelarPlosive,
            allophones: []
        )
        /// The phoneme /x/.
        public static let kh = Phoneme(
            language: "en",
            abstraction: .voicelessVelarFricative,
            allophones: []
        )
        /// The phoneme /w/.
        public static let w = Phoneme(
            language: "en",
            abstraction: .voicedLabialVelarApproximant,
            allophones: [
                SpeechSound(.voicelessGlottalFricative, .voicedLabialVelarApproximant),
                .voicelessLabialVelarFricative,
            ]
        )
        /// The phoneme /ʍ/.
        public static let hw = Phoneme(
            language: "en",
            abstraction: .voicelessLabialVelarFricative,
            allophones: [SpeechSound(.voicelessGlottalFricative, .voicedLabialVelarApproximant)]
        )
        /// The phoneme /h/.
        public static let h = Phoneme(
            language: "en",
            abstraction: .voicelessGlottalFricative,
            allophones: []
        )
        /// The phoneme /ɪ/.
        public static let i = Phoneme(
            language: "en",
            abstraction: .nearCloseNearFrontUnrounded,
            allophones: []
        )
        /// The phoneme /ɛ/.
        public static let e = Phoneme(
            language: "en",
            abstraction: .openMidFrontUnroundedVowel,
            allophones: [SpeechSound(.openMidFrontUnrounded, .long)]
        )
        /// The phoneme /æ/.
        public static let a = Phoneme(
            language: "en",
            abstraction: .nearOpenFrontUnroundedVowel,
            allophones: [.openFrontUnroundedVowel]
        )
        /// The phoneme /iː/.
        public static let ee = Phoneme(
            language: "en",
            abstraction: SpeechSound(.closeFrontUnrounded, .long),
            allophones: [.closeFrontUnroundedVowel]
        )
        /// The phoneme /ə/.
        public static let uh = Phoneme(
            language: "en",
            abstraction: .midCentralVowel,
            allophones: [.nearOpenCentralUnroundedVowel, SpeechSound(.midCentralSchwa, .voicedAlveolarTrill)]
        )
        /// The phoneme /ʊ/.
        public static let uu = Phoneme(
            language: "en",
            abstraction: .nearCloseNearBackRoundedVowel,
            allophones: []
        )
        /// The phoneme /ʌ/.
        public static let u = Phoneme(
            language: "en",
            abstraction: .openMidBackUnroundedVowel,
            allophones: []
        )
        /// The phoneme /uː/.
        public static let oo = Phoneme(
            language: "en",
            abstraction: SpeechSound(.closeBackRounded, .long),
            allophones: []
        )
        /// The phoneme /ɔː/.
        public static let aw = Phoneme(
            language: "en",
            abstraction: SpeechSound(.openMidBackRounded, .long),
            allophones: [.openBackUnroundedVowel, .openMidBackRoundedVowel]
        )
        /// The phoneme /ɒ/.
        public static let o = Phoneme(
            language: "en",
            abstraction: .openBackRoundedVowel,
            allophones: []
        )
        /// The phoneme /ɑː/.
        public static let ah = Phoneme(
            language: "en",
            abstraction: SpeechSound(.openBackUnrounded, .long),
            allophones: [.nearOpenFrontUnroundedVowel]
        )
        /// The phoneme /eɪ/.
        public static let ay = Phoneme(
            language: "en",
            abstraction: SpeechSound(.closeMidFrontUnrounded, .laxCloseFrontUnrounded),
            allophones: []
        )
        /// The phoneme /aɪ/.
        public static let igh = Phoneme(
            language: "en",
            abstraction: SpeechSound(.openFrontUnrounded, .laxCloseFrontUnrounded),
            allophones: [
                .openFrontUnroundedVowel,
                SpeechSound(.openFrontUnrounded, .laxCloseFrontUnrounded),
                SpeechSound(.loweredSchwa, .laxCloseFrontUnrounded),
                SpeechSound(.openBackUnrounded, .laxCloseFrontUnrounded),
            ]
        )
        /// The phoneme /oʊ/.
        public static let oh = Phoneme(
            language: "en",
            abstraction: SpeechSound(.closeMidBackRounded, .laxCloseBackRounded),
            allophones: [SpeechSound(.midCentralSchwa, .laxCloseBackRounded)]
        )
        /// The phoneme /ɔɪ/.
        public static let oy = Phoneme(
            language: "en",
            abstraction: SpeechSound(.openMidBackRounded, .laxCloseFrontUnrounded),
            allophones: []
        )
        /// The phoneme /aʊ/.
        public static let ow = Phoneme(
            language: "en",
            abstraction: SpeechSound(.openFrontUnrounded, .laxCloseBackRounded),
            allophones: []
        )
        /// The phoneme /ɜː/.
        public static let ur = Phoneme(
            language: "en",
            abstraction: SpeechSound(.openMidCentralUnrounded, .long),
            allophones: [
                SpeechSound(.openMidCentralUnrounded, .voicedAlveolarTrill),
                SpeechSound(.openMidCentralUnrounded, .long, .voicedAlveolarTrill),
                SpeechSound(.openMidCentralUnrounded, .rhotacized),
            ]
        )
        /// The phoneme /ɑːr/.
        public static let ar = Phoneme(
            language: "en",
            abstraction: SpeechSound(.openBackUnrounded, .long, .voicedAlveolarTrill),
            allophones: [
                SpeechSound(.openBackUnrounded, .voicedAlveolarTrill),
                SpeechSound(.openBackUnrounded, .long),
                SpeechSound(.openBackUnrounded, .rhotacized),
            ]
        )
        /// The phoneme /ɔːr/.
        public static let or = Phoneme(
            language: "en",
            abstraction: SpeechSound(.openMidBackRounded, .long, .voicedAlveolarTrill),
            allophones: [SpeechSound(.closeMidBackRounded, .laxCloseBackRounded, .voicedAlveolarTrill)]
        )
        /// The phoneme /ɛː/.
        public static let air = Phoneme(
            language: "en",
            abstraction: SpeechSound(.openMidFrontUnrounded, .long),
            allophones: [
                SpeechSound(.closeMidFrontUnrounded, .midCentralSchwa),
                SpeechSound(.closeMidFrontUnrounded, .midCentralSchwa, .voicedAlveolarApproximant),
                SpeechSound(.closeMidFrontUnrounded, .voicedAlveolarApproximant),
                SpeechSound(.openMidFrontUnrounded, .voicedAlveolarTrill),
                SpeechSound(.openMidFrontUnrounded, .midCentralSchwa),
                SpeechSound(.openMidFrontUnrounded, .midCentralSchwa, .voicedAlveolarApproximant),
                SpeechSound(.openMidFrontUnrounded, .voicedAlveolarApproximant),
                SpeechSound(.openMidFrontUnrounded, .long, .voicedAlveolarTrill),
            ]
        )
        /// The phoneme /ɪə/.
        public static let eer = Phoneme(
            language: "en",
            abstraction: SpeechSound(.laxCloseFrontUnrounded, .midCentralSchwa),
            allophones: [
                SpeechSound(.closeFrontUnrounded, .midCentralSchwa),
                SpeechSound(.closeFrontUnrounded, .voicedAlveolarApproximant),
                SpeechSound(.laxCloseFrontUnrounded, .voicedAlveolarTrill),
                SpeechSound(.laxCloseFrontUnrounded, .midCentralSchwa, .voicedAlveolarTrill),
            ]
        )
        /// The phoneme /ʊər/.
        public static let oor = Phoneme(
            language: "en",
            abstraction: SpeechSound(.laxCloseBackRounded, .midCentralSchwa, .voicedAlveolarTrill),
            allophones: []
        )
        /// The phoneme /ər/.
        public static let er = Phoneme(
            language: "en",
            abstraction: SpeechSound(.midCentralSchwa, .voicedAlveolarTrill),
            allophones: []
        )
        /// The phoneme /juː/.
        public static let yoo = Phoneme(
            language: "en",
            abstraction: SpeechSound(.voicedPalatalApproximant, .closeBackRounded, .long),
            allophones: []
        )

        /// Every English phoneme, across accents.
        public static let all: [Phoneme] = [
            m,
            p,
            b,
            f,
            v,
            th,
            dh,
            n,
            t,
            d,
            s,
            z,
            l,
            ch,
            j,
            sh,
            zh,
            r,
            y,
            ng,
            k,
            g,
            kh,
            w,
            hw,
            h,
            i,
            e,
            a,
            ee,
            uh,
            uu,
            u,
            oo,
            aw,
            o,
            ah,
            ay,
            igh,
            oh,
            oy,
            ow,
            ur,
            ar,
            or,
            air,
            eer,
            oor,
            er,
            yoo,
        ]
    }
}
