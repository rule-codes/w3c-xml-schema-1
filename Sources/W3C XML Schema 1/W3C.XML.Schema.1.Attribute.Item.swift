import W3C_XML
public import W3C_XML_Schema_2

extension W3C.XML.Schema.`1`.Attribute {

    public enum Item: Sendable, Hashable {

        case attribute(W3C.XML.Schema.`1`.Attribute)

        case reference(W3C.XML.Schema.`2`.QName, Use)

        case group(W3C.XML.Schema.`2`.QName)

        case any(W3C.XML.Schema.`1`.Wildcard)
    }
}

extension W3C.XML.Schema.`1`.Attribute.Item {

    static func items(
        of element: W3C.XML.Element,
        in scope: W3C.XML.Namespace.Scope
    ) throws(W3C.XML.Schema.`2`.Error) -> [Self] {
        var items: [Self] = []
        for child in element.children {
            let inner = scope.entering(child)
            switch child.name.local {
            case "attribute":
                if let name = child.attribute("ref") {
                    items.append(.reference(try W3C.XML.Schema.`2`.QName(name, in: inner), try W3C.XML.Schema.`1`.Attribute.Use(child)))
                } else {
                    items.append(.attribute(try W3C.XML.Schema.`1`.Attribute(child, in: scope)))
                }

            case "attributeGroup":
                guard let name = child.attribute("ref") else { throw .missing(attribute: "ref", of: child.name.local) }
                items.append(.group(try W3C.XML.Schema.`2`.QName(name, in: inner)))

            case "anyAttribute": items.append(.any(W3C.XML.Schema.`1`.Wildcard(child)))
            default: continue
            }
        }
        return items
    }
}
