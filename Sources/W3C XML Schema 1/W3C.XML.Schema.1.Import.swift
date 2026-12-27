public import IETF_RFC_3987
import W3C_XML
import W3C_XML_Schema_2

extension W3C.XML.Schema.`1` {

    public struct Import: Sendable, Hashable {

        public var kind: Kind

        public var namespace: IETF.RFC.`3987`.IRI.Reference?

        public var location: String?

        public init(kind: Kind, namespace: IETF.RFC.`3987`.IRI.Reference?, location: String?) {
            self.kind = kind
            self.namespace = namespace
            self.location = location
        }
    }
}

extension W3C.XML.Schema.`1`.Import {

    init?(_ element: W3C.XML.Element) throws(W3C.XML.Schema.`2`.Error) {
        guard let kind = Kind(rawValue: element.name.local) else { return nil }
        self.init(
            kind: kind,
            namespace: try W3C.XML.Schema.`1`.namespace("namespace", of: element),
            location: element.attribute("schemaLocation")
        )
    }
}
