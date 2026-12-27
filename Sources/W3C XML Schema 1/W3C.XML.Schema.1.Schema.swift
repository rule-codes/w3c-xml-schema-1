public import IETF_RFC_3987
public import W3C_XML
public import W3C_XML_Schema_2

extension W3C.XML.Schema.`1` {

    public struct Schema: Sendable, Hashable {

        public var target: IETF.RFC.`3987`.IRI.Reference?

        public var elementForm: Form

        public var attributeForm: Form

        public var imports: [Import] = []

        public var elements: [Element] = []

        public var attributes: [Attribute] = []

        public var simpleTypes: [W3C.XML.Schema.`2`.SimpleType] = []

        public var complexTypes: [ComplexType] = []

        public var groups: [Group] = []

        public var attributeGroups: [Attribute.Group] = []

        public init(
            target: IETF.RFC.`3987`.IRI.Reference? = nil,
            elementForm: Form = .unqualified,
            attributeForm: Form = .unqualified
        ) {
            self.target = target
            self.elementForm = elementForm
            self.attributeForm = attributeForm
        }
    }
}

extension W3C.XML.Schema.`1`.Schema {

    public init(_ element: W3C.XML.Element, in scope: W3C.XML.Namespace.Scope = .init()) throws(W3C.XML.Schema.`2`.Error) {
        try self.init(empty: element)
        let scope = scope.entering(element)
        for child in element.children { try add(child, in: scope) }
    }

    public init(empty element: W3C.XML.Element) throws(W3C.XML.Schema.`2`.Error) {
        guard element.name.local == "schema" else { throw .unexpected(element: element.name.qualified, in: "a schema document") }
        self.init(
            target: try W3C.XML.Schema.`1`.namespace("targetNamespace", of: element),
            elementForm: try W3C.XML.Schema.`1`.form("elementFormDefault", of: element) ?? .unqualified,
            attributeForm: try W3C.XML.Schema.`1`.form("attributeFormDefault", of: element) ?? .unqualified
        )
    }

    public mutating func add(_ component: W3C.XML.Element, in scope: W3C.XML.Namespace.Scope) throws(W3C.XML.Schema.`2`.Error) {
        switch component.name.local {
        case "element": elements.append(try W3C.XML.Schema.`1`.Element(component, in: scope))
        case "attribute": attributes.append(try W3C.XML.Schema.`1`.Attribute(component, in: scope))
        case "simpleType": simpleTypes.append(try W3C.XML.Schema.`2`.SimpleType(component, in: scope))
        case "complexType": complexTypes.append(try W3C.XML.Schema.`1`.ComplexType(component, in: scope))
        case "group": groups.append(try W3C.XML.Schema.`1`.Group(component, in: scope))
        case "attributeGroup": attributeGroups.append(try W3C.XML.Schema.`1`.Attribute.Group(component, in: scope))
        default: if let other = try W3C.XML.Schema.`1`.Import(component) { imports.append(other) }
        }
    }
}
