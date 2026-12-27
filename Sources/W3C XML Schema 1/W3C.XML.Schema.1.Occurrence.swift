import W3C_XML
import W3C_XML_Schema_2

extension W3C.XML.Schema.`1` {

    public struct Occurrence: Sendable, Hashable {

        public var minimum: UInt

        public var maximum: UInt?

        public init(minimum: UInt, maximum: UInt?) {
            self.minimum = minimum
            self.maximum = maximum
        }
    }
}

extension W3C.XML.Schema.`1`.Occurrence {

    public static let once = Self(minimum: 1, maximum: 1)

    public var isOptional: Bool { minimum == 0 }

    public var isRepeated: Bool { maximum.map { $0 > 1 } ?? true }

    init(_ element: W3C.XML.Element) throws(W3C.XML.Schema.`2`.Error) {
        let isUnbounded = element.attribute("maxOccurs") == "unbounded"
        self.init(
            minimum: try Self.count("minOccurs", of: element),
            maximum: isUnbounded ? nil : try Self.count("maxOccurs", of: element)
        )
    }

    private static func count(_ attribute: String, of element: W3C.XML.Element) throws(W3C.XML.Schema.`2`.Error) -> UInt {
        guard let text = element.attribute(attribute) else { return 1 }
        guard let count = UInt(text) else { throw .value(text, attribute: attribute, of: element.name.local) }
        return count
    }
}
