/// How much the values of a measure say.
///
/// The types of measure in this version of the library have one of these two levels.
public enum MeasurementLevel: String, CaseIterable, Hashable, Sendable {
    /// The values name categories, which have no order. You can count them.
    case nominal
    /// The values have an order, but the steps between them aren't equal. A median applies, and an average doesn't.
    case ordinal

    /// Finds the level that has a name in JSON.
    ///
    /// Four of the names are retired, and .NET still reads them.
    init?(json name: String) {
        switch name {
        case "nominal", "binary", "cyclic_ratio": self = .nominal
        case "ordinal", "graded_membership", "log_interval": self = .ordinal
        default: return nil
        }
    }
}
