extension W3C.XML.Schema.`1`.ComplexType {

    public enum Content: Sendable, Hashable {

        case empty

        case particle(W3C.XML.Schema.`1`.Particle)

        case simple(W3C.XML.Schema.`1`.Derivation)

        case complex(W3C.XML.Schema.`1`.Derivation)
    }
}
