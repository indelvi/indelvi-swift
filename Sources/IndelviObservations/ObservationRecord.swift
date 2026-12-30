public import Foundation

/// What someone observed, and when.
///
/// It is the `Observation` of .NET. In Swift, a type with that name breaks the `@Observable` macro in every file that
/// imports it.
public struct ObservationRecord: Hashable, Identifiable, Sendable {
    /// Tells the observation from the others that have the same source.
    public let id: ObservationID
    /// The measure that the observation answers.
    public let measureID: MeasureID
    /// What someone observed.
    public let answer: Answer

    private let timeNumber: UnixMilliseconds
    private let recordedNumber: UnixMilliseconds?

    /// When someone observed it, to the millisecond.
    public var time: Date { timeNumber.date }
    /// When someone recorded it, to the millisecond, or `nil` if that was at the same time.
    public var recorded: Date? { recordedNumber?.date }

    /// Records an answer to the question of a measure.
    ///
    /// - Parameters:
    ///   - measure: The measure, which must take this type of answer.
    ///   - answer: What someone observed.
    ///   - time: When someone observed it, if that was earlier. The observation then has `now` as its time of recording.
    ///   - now: The current time.
    /// - Throws: An ``ObservationError`` if the measure takes another type of answer, if a count or an amount is out of
    ///   range, if `time` is more than a minute after `now`, or if either is before the year 2000.
    public init(measure: Measure, answer: Answer, time: Date? = nil, now: Date = .now) throws(ObservationError) {
        guard measure.type == answer.type else { throw .wrongMeasure }
        try self.init(
            id: ObservationID(),
            measureID: measure.id,
            answer: answer,
            time: time ?? now,
            recorded: time == nil ? nil : now
        )
    }

    /// Creates an observation from what you stored about it.
    ///
    /// Parts of a millisecond are cut off.
    ///
    /// - Throws: An ``ObservationError`` if a count or an amount is out of range, or if `time` is before the year 2000 or
    ///   more than a minute after `recorded`.
    public init(
        id: ObservationID,
        measureID: MeasureID,
        answer: Answer,
        time: Date,
        recorded: Date? = nil
    ) throws(ObservationError) {
        guard let timeNumber = UnixMilliseconds(time) else { throw .timeOutOfRange }
        var recordedNumber: UnixMilliseconds?
        if let recorded {
            recordedNumber = UnixMilliseconds(recorded)
            guard recordedNumber != nil else { throw .timeOutOfRange }
        }
        try self.init(id, measureID, answer, timeNumber, recordedNumber)
    }

    private init(
        _ id: ObservationID,
        _ measureID: MeasureID,
        _ answer: Answer,
        _ time: UnixMilliseconds,
        _ recorded: UnixMilliseconds?
    ) throws(ObservationError) {
        guard let answer = answer.stored else { throw .valueOutOfRange }
        // The start of the year 2000.
        guard time.number >= 946_684_800_000 else { throw .timeOutOfRange }
        // Two clocks can differ, so an observation can seem to come a little after its recording.
        if let recorded, time.number - recorded.number > 60_000 { throw .timeAfterRecording }
        self.id = id
        self.measureID = measureID
        self.answer = answer
        timeNumber = time
        recordedNumber = recorded
    }
}

/// A reason that an observation can't exist.
public enum ObservationError: Error, Hashable {
    /// The measure takes another type of answer.
    case wrongMeasure
    /// A count isn't from 0 to 9007199254740991, or an amount isn't from 0 to less than 1000000000000.
    case valueOutOfRange
    /// A time is before the year 2000 or after the year 9999.
    case timeOutOfRange
    /// The time is more than a minute after the time of recording.
    case timeAfterRecording
}

extension ObservationRecord: Codable {
    enum CodingKeys: String, CodingKey {
        case type = "d"
        case id = "i"
        case time = "t"
        case recorded = "r"
        case measureID = "m"
        case parameter = "p"
        case value = "v"
    }

    /// Reads an observation from its compact JSON, and throws if it isn't valid or has a type that this version of the
    /// library doesn't know.
    ///
    /// The error names the property at fault, and does not contain the data. To read a list that can have other types, use
    /// ``IfKnown``.
    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        let type = try container.decode(MeasureTypeNumber.self, forKey: .type).type
        let answer = try Answer(type: type, from: container)
        let id = try container.decode(ObservationID.self, forKey: .id)
        let measureID = try container.decode(MeasureID.self, forKey: .measureID)
        let time = try container.decode(UnixMilliseconds.self, forKey: .time)
        let recorded = try container.decodeIfPresent(UnixMilliseconds.self, forKey: .recorded)
        do {
            try self.init(id, measureID, answer, time, recorded)
        } catch .valueOutOfRange {
            let problem = "Expected a count or an amount that isn't negative or too large."
            throw DecodingError.dataCorruptedError(forKey: .value, in: container, debugDescription: problem)
        } catch {
            let problem =
                "Expected a time from the year 2000 on, and no more than a minute after the time of recording."
            throw DecodingError.dataCorruptedError(forKey: .time, in: container, debugDescription: problem)
        }
    }

    /// Writes the compact JSON of an observation.
    ///
    /// - Important: Use a `JSONEncoder` whose `outputFormatting` has `.sortedKeys`. .NET refuses an observation if its type
    ///   doesn't come first, and without that setting the order changes each time an app starts.
    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(MeasureTypeNumber(answer.type), forKey: .type)
        try container.encode(id, forKey: .id)
        try container.encode(timeNumber, forKey: .time)
        try container.encodeIfPresent(recordedNumber, forKey: .recorded)
        try container.encode(measureID, forKey: .measureID)
        try answer.encode(to: &container)
    }
}
