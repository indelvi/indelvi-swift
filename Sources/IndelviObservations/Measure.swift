import IndelviElements

/// A question that observations answer, such as how clearly a person says a word.
///
/// You can read a measure from JSON but not write one. .NET needs the type to come first, and `JSONEncoder` can't do that.
public struct Measure: Hashable, Identifiable, Sendable {
    /// The identifier of the measure, which its observations have too.
    public let id: MeasureID
    /// The kind of answer that the measure takes, and what the answer is about.
    public let type: MeasureType
    /// The address that names the measure, exactly as its JSON has it.
    ///
    /// The library doesn't check that it is a valid address.
    public let uri: String
    /// How much the values of the measure say.
    public let level: MeasurementLevel
    /// The name of the measure.
    public let name: String
    /// What the measure is about, in a sentence.
    public let statement: String
    /// The place of the measure when you show several, with the lowest first.
    public let sequence: Int
    /// The unit of the values as a UCUM code, such as `min`, or `nil` if the measure states none.
    ///
    /// Only a count or an amount can have one, at the interval or ratio level.
    public let unit: String?
    /// Whether the values add up, as minutes of practice do.
    ///
    /// Don't show a total of other values.
    public let isExtensive: Bool

    /// Creates a measure from what you stored about it.
    ///
    /// It returns `nil` if .NET would refuse the measure:
    ///
    /// - The name or statement is blank.
    /// - The sequence number isn't from 0 to 4294967295.
    /// - The level says more than the values do. A count can have any level, an amount any but `absolute`, and the other
    ///   types only `nominal` or `ordinal`.
    /// - There is a unit, but the level isn't `interval` or `ratio`, or the unit isn't 1 to 64 ASCII characters without
    ///   spaces.
    /// - The values add up, but the level isn't `ratio` or `absolute`.
    public init?(
        id: MeasureID,
        type: MeasureType,
        uri: String,
        level: MeasurementLevel,
        name: String,
        statement: String,
        sequence: Int = 0,
        unit: String? = nil,
        isExtensive: Bool = false
    ) {
        self.id = id
        self.type = type
        self.uri = uri
        self.level = level
        self.name = name
        self.statement = statement
        self.sequence = sequence
        self.unit = unit
        self.isExtensive = isExtensive
        guard problem == nil else { return nil }
    }
}

extension Measure: Decodable {
    private enum CodingKeys: String, CodingKey {
        case id, type, uri, level, name, statement, sequence, unit
        case isExtensive = "extensive"
    }

    /// Reads a measure, and throws if .NET would refuse it.
    ///
    /// The error names the property at fault, and does not contain the data.
    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        func refuse(_ key: CodingKeys, _ description: String) -> DecodingError {
            .dataCorruptedError(forKey: key, in: container, debugDescription: description)
        }
        type = try container.decode(MeasureTypeNumber.self, forKey: .type).type
        id = try container.decode(MeasureID.self, forKey: .id)
        uri = try container.decode(String.self, forKey: .uri)
        guard let level = MeasurementLevel(json: try container.decode(String.self, forKey: .level)) else {
            throw refuse(.level, "Expected the name of a level.")
        }
        self.level = level
        name = try container.decode(String.self, forKey: .name)
        statement = try container.decode(String.self, forKey: .statement)
        if container.contains(.sequence) {
            let number = try container.superDecoder(forKey: .sequence).singleValueContainer().wholeNumber()
            guard let number else { throw refuse(.sequence, "Expected a whole number.") }
            sequence = number
        } else {
            sequence = 0
        }
        unit = try container.decodeIfPresent(String.self, forKey: .unit)
        isExtensive = container.contains(.isExtensive) ? try container.decode(Bool.self, forKey: .isExtensive) : false
        if let problem { throw refuse(problem.key, problem.description) }
    }

    /// The first rule of .NET that the measure breaks, or `nil` if there is none.
    private var problem: (key: CodingKeys, description: String)? {
        if name.isBlank { return (.name, "Expected a name that isn't blank.") }
        if statement.isBlank { return (.statement, "Expected a statement that isn't blank.") }
        if UInt32(exactly: sequence) == nil { return (.sequence, "Expected a number from 0 to 4294967295.") }
        if !type.levels.contains(level) { return (.level, "Expected a level that the values of the measure support.") }
        if let unit {
            if !level.hasUnit { return (.unit, "Expected no unit at this level.") }
            // The printable characters of ASCII, except for the space.
            if !(1...64).contains(unit.utf8.count) || !unit.utf8.allSatisfy({ (0x21...0x7E).contains($0) }) {
                return (.unit, "Expected 1 to 64 ASCII characters without spaces.")
            }
        }
        if isExtensive, !level.canAddUp { return (.isExtensive, "Values at this level don't add up.") }
        return nil
    }
}

extension String {
    /// Whether the text is empty or has only white space, as .NET decides it.
    fileprivate var isBlank: Bool {
        unicodeScalars.allSatisfy(\.properties.isWhitespace)
    }
}
