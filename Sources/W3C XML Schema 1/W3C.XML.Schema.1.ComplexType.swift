import Product_Macro
public import W3C_XML
public import W3C_XML_Schema_2

extension W3C.XML.Schema.`1` {

    @Memberwise
    public struct ComplexType: Sendable, Hashable {

        public var name: String?

        public var content: Content = .empty

        public var attributes: [Attribute.Item] = []

        public var isMixed: Bool = false

        public var isAbstract: Bool = false
    }
}

extension W3C.XML.Schema.`1`.ComplexType {

    public init(_ element: W3C.XML.Element, in scope: W3C.XML.Namespace.Scope) throws(W3C.XML.Schema.`2`.Error) {
        let scope = scope.entering(element)
        self.init(
            name: element.attribute("name"),
            isMixed: W3C.XML.Schema.`1`.isTrue("mixed", of: element),
            isAbstract: W3C.XML.Schema.`1`.isTrue("abstract", of: element)
        )
        for child in element.children where ["simpleContent", "complexContent"].contains(child.name.local) {
            isMixed = isMixed || W3C.XML.Schema.`1`.isTrue("mixed", of: child)
            let scope = scope.entering(child)
            for step in child.children {
                guard let method = W3C.XML.Schema.`1`.Derivation.Method(rawValue: step.name.local) else { continue }
                let inner = scope.entering(step)
                let derivation = try W3C.XML.Schema.`1`.Derivation(step, as: method, in: inner)
                content = child.name.local == "simpleContent" ? .simple(derivation) : .complex(derivation)
                attributes = try W3C.XML.Schema.`1`.Attribute.Item.items(of: step, in: inner)
                return
            }
            throw .missing(attribute: "extension or restriction", of: child.name.local)
        }
        content = try W3C.XML.Schema.`1`.Particle.first(of: element, in: scope).map(Content.particle) ?? .empty
        attributes = try W3C.XML.Schema.`1`.Attribute.Item.items(of: element, in: scope)
    }
}
