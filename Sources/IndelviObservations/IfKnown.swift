/// An ``ObservationRecord`` or a ``Measure``, or nothing if this version of the library doesn't know its type.
///
/// A server can send types that are newer than an app. Read a list of these, so that one unknown type doesn't stop the app
/// from reading the others:
///
/// ```swift
/// let received = try JSONDecoder().decode([IfKnown<ObservationRecord>].self, from: data)
/// let observations = received.compactMap(\.value)
/// ```
///
/// Anything else that is wrong with an item still throws.
public struct IfKnown<Value: Decodable>: Decodable {
    /// The item, or `nil` if its type is unknown.
    public let value: Value?

    /// Reads an item, and throws if it has a problem other than an unknown type.
    public init(from decoder: any Decoder) throws {
        do {
            value = try Value(from: decoder)
        } catch DecodingError.dataCorrupted(let context)
            where context.underlyingError is UnknownMeasureTypeError
            // The type is a property of the item itself, and not of something inside it.
            && context.codingPath.count == decoder.codingPath.count + 1
        {
            value = nil
        }
    }
}

extension IfKnown: Sendable where Value: Sendable {}
extension IfKnown: Equatable where Value: Equatable {}
extension IfKnown: Hashable where Value: Hashable {}
