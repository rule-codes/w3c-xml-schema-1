public import W3C_XML
public import W3C_XML_Schema_2

extension W3C.XML.Schema.`1` {

    public struct Element: Sendable, Hashable {

        public var name: String

        public var type: TypeDefinition?

        public var form: Form?

        public var isNillable: Bool

        public var isAbstract: Bool

        public var substitutes: W3C.XML.Schema.`2`.QName?

        public var `default`: String?

        public var fixed: String?

        public init(
            name: String,
            type: TypeDefinition? = nil,
            form: Form? = nil,
            isNillable: Bool = false,
            isAbstract: Bool = false,
            substitutes: W3C.XML.Schema.`2`.QName? = nil,
            default: String? = nil,
            fixed: String? = nil
        ) {
            self.name = name
            self.type = type
            self.form = form
            self.isNillable = isNillable
            self.isAbstract = isAbstract
            self.substitutes = substitutes
            self.default = `default`
            self.fixed = fixed
        }
    }
}

extension W3C.XML.Schema.`1`.Element {

    public init(_ element: W3C.XML.Element, in scope: W3C.XML.Namespace.Scope) throws(W3C.XML.Schema.`2`.Error) {
        let scope = scope.entering(element)
        self.init(
            name: try W3C.XML.Schema.`1`.name(of: element),
            type: try W3C.XML.Schema.`1`.TypeDefinition(of: element, in: scope),
            form: try W3C.XML.Schema.`1`.form("form", of: element),
            isNillable: W3C.XML.Schema.`1`.isTrue("nillable", of: element),
            isAbstract: W3C.XML.Schema.`1`.isTrue("abstract", of: element),
            default: element.attribute("default"),
            fixed: element.attribute("fixed")
        )
        if let head = element.attribute("substitutionGroup") { substitutes = try W3C.XML.Schema.`2`.QName(head, in: scope) }
    }
}
