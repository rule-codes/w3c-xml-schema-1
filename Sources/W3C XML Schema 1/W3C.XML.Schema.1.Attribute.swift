import Product_Macro
public import W3C_XML
public import W3C_XML_Schema_2

extension W3C.XML.Schema.`1` {

    @Memberwise
    public struct Attribute: Sendable, Hashable {

        public var name: String

        public var type: TypeDefinition?

        public var use: Use = .optional

        public var form: Form?

        public var `default`: String?

        public var fixed: String?
    }
}

extension W3C.XML.Schema.`1`.Attribute {

    public init(_ element: W3C.XML.Element, in scope: W3C.XML.Namespace.Scope) throws(W3C.XML.Schema.`2`.Error) {
        self.init(
            name: try W3C.XML.Schema.`1`.name(of: element),
            type: try W3C.XML.Schema.`1`.TypeDefinition(of: element, in: scope.entering(element)),
            use: try Use(element),
            form: try W3C.XML.Schema.`1`.form("form", of: element),
            default: element.attribute("default"),
            fixed: element.attribute("fixed")
        )
    }
}
