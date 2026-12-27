import W3C_XML
public import W3C_XML_Schema_2

extension W3C.XML.Schema.`1` {

    public struct Derivation: Sendable, Hashable {

        public var method: Method

        public var base: W3C.XML.Schema.`2`.QName

        public var particle: Particle?

        public var facets: [W3C.XML.Schema.`2`.Facet]

        public init(
            method: Method,
            base: W3C.XML.Schema.`2`.QName,
            particle: Particle? = nil,
            facets: [W3C.XML.Schema.`2`.Facet] = []
        ) {
            self.method = method
            self.base = base
            self.particle = particle
            self.facets = facets
        }
    }
}

extension W3C.XML.Schema.`1`.Derivation {

    init(_ element: W3C.XML.Element, as method: Method, in scope: W3C.XML.Namespace.Scope) throws(W3C.XML.Schema.`2`.Error) {
        guard let base = element.attribute("base") else { throw .missing(attribute: "base", of: element.name.local) }
        var facets: [W3C.XML.Schema.`2`.Facet] = []
        for child in element.children {
            if let facet = try W3C.XML.Schema.`2`.Facet(child) { facets.append(facet) }
        }
        self.init(
            method: method,
            base: try W3C.XML.Schema.`2`.QName(base, in: scope),
            particle: try W3C.XML.Schema.`1`.Particle.first(of: element, in: scope),
            facets: facets
        )
    }
}
