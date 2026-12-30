/// How much the values of a measure say, from the least to the most.
public enum MeasurementLevel: String, CaseIterable, Hashable, Sendable {
    /// The values name categories, which have no order. You can count them.
    case nominal
    /// The values have an order, but the steps between them aren't equal. A median applies, and an average doesn't.
    case ordinal
    /// The steps between the values are equal, but zero doesn't mean none, as in degrees Celsius. An average applies.
    case interval
    /// Zero means none, as in minutes. You can also say that one value is twice another.
    case ratio
    /// The values need no unit, as in a count.
    case absolute

    /// Whether a measure at this level has a unit.
    var hasUnit: Bool { self == .interval || self == .ratio }
    /// Whether the values of a measure at this level can add up.
    var canAddUp: Bool { self == .ratio || self == .absolute }

    /// Finds the level that has a name in JSON.
    ///
    /// Eight of the names are retired, and .NET still reads them.
    init?(json name: String) {
        switch name {
        case "nominal", "binary", "cyclic_ratio": self = .nominal
        case "ordinal", "graded_membership", "log_interval": self = .ordinal
        case "interval": self = .interval
        case "ratio", "extensive_ratio", "derived_ratio", "amount": self = .ratio
        case "absolute", "count": self = .absolute
        default: return nil
        }
    }
}
