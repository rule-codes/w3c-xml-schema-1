public import W3C_XML
public import W3C_XML_Schema_2

extension W3C.XML.Schema.`1`.Attribute {

    public struct Group: Sendable, Hashable {

        public var name: String

        public var attributes: [Item]

        public init(name: String, attributes: [Item]) {
            self.name = name
            self.attributes = attributes
        }
    }
}

extension W3C.XML.Schema.`1`.Attribute.Group {

    public init(_ element: W3C.XML.Element, in scope: W3C.XML.Namespace.Scope) throws(W3C.XML.Schema.`2`.Error) {
        self.init(
            name: try W3C.XML.Schema.`1`.name(of: element),
            attributes: try W3C.XML.Schema.`1`.Attribute.Item.items(of: element, in: scope.entering(element))
        )
    }
}
