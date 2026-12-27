import W3C_XML
import W3C_XML_Schema_2

extension W3C.XML.Schema.`1`.Attribute {

    public enum Use: String, Sendable, Hashable {

        case optional

        case required

        case prohibited
    }
}

extension W3C.XML.Schema.`1`.Attribute.Use {

    init(_ element: W3C.XML.Element) throws(W3C.XML.Schema.`2`.Error) {
        let text = element.attribute("use") ?? Self.optional.rawValue
        guard let use = Self(rawValue: text) else { throw .value(text, attribute: "use", of: element.name.local) }
        self = use
    }
}
