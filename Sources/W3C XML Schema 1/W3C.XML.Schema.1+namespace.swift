import IETF_RFC_3987
import W3C_XML
import W3C_XML_Schema_2

extension W3C.XML.Schema.`1` {

    static func namespace(
        _ attribute: String,
        of element: W3C.XML.Element
    ) throws(W3C.XML.Schema.`2`.Error) -> IETF.RFC.`3987`.IRI.Reference? {
        guard let text = element.attribute(attribute) else { return nil }
        do throws(IETF.RFC.`3987`.IRI.Error) {
            return try IETF.RFC.`3987`.IRI.Reference(text)
        } catch {
            throw .value(text, attribute: attribute, of: element.name.local)
        }
    }

    static func form(_ attribute: String, of element: W3C.XML.Element) throws(W3C.XML.Schema.`2`.Error) -> Form? {
        guard let text = element.attribute(attribute) else { return nil }
        guard let form = Form(rawValue: text) else { throw .value(text, attribute: attribute, of: element.name.local) }
        return form
    }

    static func isTrue(_ attribute: String, of element: W3C.XML.Element) -> Bool {
        ["true", "1"].contains(element.attribute(attribute))
    }

    static func name(of element: W3C.XML.Element) throws(W3C.XML.Schema.`2`.Error) -> String {
        guard let name = element.attribute("name") else { throw .missing(attribute: "name", of: element.name.local) }
        return name
    }
}
