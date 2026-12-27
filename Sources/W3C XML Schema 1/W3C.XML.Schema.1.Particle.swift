import W3C_XML
public import W3C_XML_Schema_2

extension W3C.XML.Schema.`1` {

    public indirect enum Particle: Sendable, Hashable {

        case element(Element, Occurrence)

        case reference(W3C.XML.Schema.`2`.QName, Occurrence)

        case model(Compositor, [Particle], Occurrence)

        case group(W3C.XML.Schema.`2`.QName, Occurrence)

        case any(Wildcard, Occurrence)
    }
}

extension W3C.XML.Schema.`1`.Particle {

    init?(_ element: W3C.XML.Element, in scope: W3C.XML.Namespace.Scope) throws(W3C.XML.Schema.`2`.Error) {
        let inner = scope.entering(element)
        switch element.name.local {
        case "element":
            let occurrence = try W3C.XML.Schema.`1`.Occurrence(element)
            self =
                if let name = element.attribute("ref") {
                    .reference(try W3C.XML.Schema.`2`.QName(name, in: inner), occurrence)
                } else {
                    .element(try W3C.XML.Schema.`1`.Element(element, in: scope), occurrence)
                }

        case "group":
            guard let name = element.attribute("ref") else { throw .missing(attribute: "ref", of: element.name.local) }
            self = .group(try W3C.XML.Schema.`2`.QName(name, in: inner), try W3C.XML.Schema.`1`.Occurrence(element))

        case "any":
            self = .any(W3C.XML.Schema.`1`.Wildcard(element), try W3C.XML.Schema.`1`.Occurrence(element))

        case let name:
            guard let compositor = W3C.XML.Schema.`1`.Compositor(rawValue: name) else { return nil }
            var particles: [Self] = []
            for child in element.children {
                if let particle = try Self(child, in: inner) { particles.append(particle) }
            }
            self = .model(compositor, particles, try W3C.XML.Schema.`1`.Occurrence(element))
        }
    }

    static func first(of element: W3C.XML.Element, in scope: W3C.XML.Namespace.Scope) throws(W3C.XML.Schema.`2`.Error) -> Self? {
        for child in element.children {
            if let particle = try Self(child, in: scope) { return particle }
        }
        return nil
    }
}
