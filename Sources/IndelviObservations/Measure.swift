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

    /// Creates a measure from what you stored about it.
    ///
    /// It returns `nil` if the name or statement is blank, or if the sequence number isn't from 0 to 4294967295.
    public init?(
        id: MeasureID,
        type: MeasureType,
        uri: String,
        level: MeasurementLevel,
        name: String,
        statement: String,
        sequence: Int = 0
    ) {
        guard !name.isBlank, !statement.isBlank, UInt32(exactly: sequence) != nil else { return nil }
        self.id = id
        self.type = type
        self.uri = uri
        self.level = level
        self.name = name
        self.statement = statement
        self.sequence = sequence
    }
}

extension Measure: Decodable {
    private enum CodingKeys: String, CodingKey {
        case id, type, uri, level, name, statement, sequence, unit, extensive
    }

    /// Reads a measure, and throws if .NET would refuse it.
    ///
    /// The error names the property at fault, and does not contain the data.
    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        let type = try container.decode(MeasureTypeNumber.self, forKey: .type).type
        guard let level = MeasurementLevel(json: try container.decode(String.self, forKey: .level)) else {
            throw Self.problem("Expected a level that the values of the measure support.", .level, container)
        }
        // Only a count or an amount can have these.
        if container.contains(.unit), try !container.decodeNil(forKey: .unit) {
            throw Self.problem("A measure of this type has no unit.", .unit, container)
        }
        if container.contains(.extensive), try container.decode(Bool.self, forKey: .extensive) {
            throw Self.problem("The values of a measure of this type don't add up.", .extensive, container)
        }
        var sequence = 0
        if container.contains(.sequence) {
            let number = try container.superDecoder(forKey: .sequence).singleValueContainer().wholeNumber()
            guard let number else { throw Self.problem("Expected a whole number.", .sequence, container) }
            sequence = number
        }
        let measure = Self(
            id: try container.decode(MeasureID.self, forKey: .id),
            type: type,
            uri: try container.decode(String.self, forKey: .uri),
            level: level,
            name: try container.decode(String.self, forKey: .name),
            statement: try container.decode(String.self, forKey: .statement),
            sequence: sequence
        )
        guard let measure else {
            let problem =
                "Expected a name and a statement that aren't blank, and a sequence number from 0 to 4294967295."
            throw DecodingError.dataCorrupted(.init(codingPath: decoder.codingPath, debugDescription: problem))
        }
        self = measure
    }

    private static func problem(
        _ description: String,
        _ key: CodingKeys,
        _ container: KeyedDecodingContainer<CodingKeys>
    ) -> DecodingError {
        .dataCorruptedError(forKey: key, in: container, debugDescription: description)
    }
}

extension String {
    /// Whether the text is empty or has only white space, as .NET decides it.
    fileprivate var isBlank: Bool {
        unicodeScalars.allSatisfy(\.properties.isWhitespace)
    }
}
