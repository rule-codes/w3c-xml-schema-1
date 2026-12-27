public import W3C_XML
public import W3C_XML_Schema_2

extension W3C.XML.Schema.`1` {

    public struct Group: Sendable, Hashable {

        public var name: String

        public var particle: Particle?

        public init(name: String, particle: Particle?) {
            self.name = name
            self.particle = particle
        }
    }
}

extension W3C.XML.Schema.`1`.Group {

    public init(_ element: W3C.XML.Element, in scope: W3C.XML.Namespace.Scope) throws(W3C.XML.Schema.`2`.Error) {
        self.init(
            name: try W3C.XML.Schema.`1`.name(of: element),
            particle: try W3C.XML.Schema.`1`.Particle.first(of: element, in: scope.entering(element))
        )
    }
}
