extension W3C.XML.Schema.`1`.Import {

    public enum Kind: String, Sendable, Hashable {

        case `import`

        case include

        case redefine

        case override
    }
}
