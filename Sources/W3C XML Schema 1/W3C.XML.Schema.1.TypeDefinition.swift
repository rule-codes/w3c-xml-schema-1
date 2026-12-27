import W3C_XML
public import W3C_XML_Schema_2

extension W3C.XML.Schema.`1` {

    public enum TypeDefinition: Sendable, Hashable {

        case named(W3C.XML.Schema.`2`.QName)

        case simple(W3C.XML.Schema.`2`.SimpleType)

        indirect case complex(ComplexType)
    }
}

extension W3C.XML.Schema.`1`.TypeDefinition {

    init?(of element: W3C.XML.Element, in scope: W3C.XML.Namespace.Scope) throws(W3C.XML.Schema.`2`.Error) {
        if let name = element.attribute("type") {
            self = .named(try W3C.XML.Schema.`2`.QName(name, in: scope))
            return
        }
        for child in element.children {
            switch child.name.local {
            case "simpleType":
                self = .simple(try W3C.XML.Schema.`2`.SimpleType(child, in: scope))
                return

            case "complexType":
                self = .complex(try W3C.XML.Schema.`1`.ComplexType(child, in: scope))
                return

            default: continue
            }
        }
        return nil
    }
}
