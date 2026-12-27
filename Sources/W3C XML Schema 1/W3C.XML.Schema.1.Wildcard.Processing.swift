extension W3C.XML.Schema.`1`.Wildcard {

    public enum Processing: String, Sendable, Hashable {

        case strict

        case lax

        case skip
    }
}
