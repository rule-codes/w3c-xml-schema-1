import W3C_XML

extension W3C.XML.Schema.`1` {

    public struct Wildcard: Sendable, Hashable {

        public var namespaces: [String]

        public var processing: Processing

        public init(namespaces: [String] = ["##any"], processing: Processing = .strict) {
            self.namespaces = namespaces
            self.processing = processing
        }
    }
}

extension W3C.XML.Schema.`1`.Wildcard {

    init(_ element: W3C.XML.Element) {
        self.init(
            namespaces: (element.attribute("namespace") ?? "##any").split(whereSeparator: \.isWhitespace).map(String.init),
            processing: element.attribute("processContents").flatMap(Processing.init) ?? .strict
        )
    }
}
