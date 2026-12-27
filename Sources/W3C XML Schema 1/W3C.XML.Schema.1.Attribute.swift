public import W3C_XML
public import W3C_XML_Schema_2

extension W3C.XML.Schema.`1` {

    public struct Attribute: Sendable, Hashable {

        public var name: String

        public var type: TypeDefinition?

        public var use: Use

        public var form: Form?

        public var `default`: String?

        public var fixed: String?

        public init(
            name: String,
            type: TypeDefinition? = nil,
            use: Use = .optional,
            form: Form? = nil,
            default: String? = nil,
            fixed: String? = nil
        ) {
            self.name = name
            self.type = type
            self.use = use
            self.form = form
            self.default = `default`
            self.fixed = fixed
        }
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
