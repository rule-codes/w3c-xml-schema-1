import Testing
import W3C_XML
import W3C_XML_Schema_1
import W3C_XML_Schema_2

@Suite
struct `W3C.XML.Schema.1.Schema Tests` {

    typealias QName = W3C.XML.Schema.`2`.QName

    private static func read(_ text: String, _ attributes: String = "") throws -> W3C.XML.Schema.`1`.Schema {
        try W3C.XML.Schema.`1`.Schema(
            try W3C.XML.Document(
                #"<xs:schema xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns="urn:shop" targetNamespace="urn:shop" \#(attributes)>\#(text)</xs:schema>"#
            ).root
        )
    }

    private static func shop(_ local: String) throws -> QName { .init(namespace: try .init("urn:shop"), local: local) }

    @Test
    func `a schema states its namespace, its forms and what it takes in`() throws {
        let schema = try Self.read(
            #"<xs:import namespace="urn:other" schemaLocation="other.xsd"/><xs:include schemaLocation="part.xsd"/>"#,
            #"elementFormDefault="qualified""#
        )
        #expect(schema.target?.value == "urn:shop")
        #expect(schema.elementForm == .qualified)
        #expect(schema.attributeForm == .unqualified)
        #expect(
            schema.imports == [
                .init(kind: .import, namespace: try .init("urn:other"), location: "other.xsd"),
                .init(kind: .include, namespace: nil, location: "part.xsd"),
            ]
        )
    }

    @Test
    func `a sequence holds elements, references, choices, groups and wildcards in order`() throws {
        let schema = try Self.read(
            """
            <xs:complexType name="Order"><xs:annotation><xs:documentation>words</xs:documentation></xs:annotation><xs:sequence>
            <xs:element name="Line" type="Line" maxOccurs="unbounded"/><xs:element ref="Note" minOccurs="0"/>
            <xs:choice><xs:element name="Card" type="xs:string" form="unqualified" nillable="true"/><xs:group ref="Bank"/></xs:choice>
            <xs:any namespace="##other urn:x" processContents="lax" minOccurs="0" maxOccurs="3"/>
            </xs:sequence><xs:attribute name="id" type="xs:int" use="required"/><xs:attribute ref="lang"/><xs:attributeGroup ref="Marks"/><xs:anyAttribute/></xs:complexType>
            """
        )
        let type = try #require(schema.complexTypes.first)
        #expect(type.name == "Order")
        #expect(
            type.content
                == .particle(
                    .model(
                        .sequence,
                        [
                            .element(.init(name: "Line", type: .named(try Self.shop("Line"))), .init(minimum: 1, maximum: nil)),
                            .reference(try Self.shop("Note"), .init(minimum: 0, maximum: 1)),
                            .model(
                                .choice,
                                [
                                    .element(.init(name: "Card", type: .named(.init(.string)), form: .unqualified, isNillable: true), .once),
                                    .group(try Self.shop("Bank"), .once),
                                ],
                                .once
                            ),
                            .any(.init(namespaces: ["##other", "urn:x"], processing: .lax), .init(minimum: 0, maximum: 3)),
                        ],
                        .once
                    )
                )
        )
        #expect(
            type.attributes == [
                .attribute(.init(name: "id", type: .named(.init(.int)), use: .required)), .reference(try Self.shop("lang"), .optional),
                .group(try Self.shop("Marks")), .any(.init()),
            ]
        )
    }

    @Test
    func `simple and complex content derive from their base`() throws {
        let schema = try Self.read(
            """
            <xs:complexType name="Price"><xs:simpleContent><xs:extension base="xs:decimal"><xs:attribute name="currency" type="xs:token"/></xs:extension></xs:simpleContent></xs:complexType>
            <xs:complexType name="Gift"><xs:complexContent mixed="true"><xs:extension base="Order"><xs:sequence/></xs:extension></xs:complexContent></xs:complexType>
            <xs:complexType name="Short"><xs:simpleContent><xs:restriction base="Price"><xs:maxLength value="3"/></xs:restriction></xs:simpleContent></xs:complexType>
            <xs:complexType name="Empty" abstract="true"/>
            """
        )
        #expect(schema.complexTypes.map(\.isMixed) == [false, true, false, false])
        #expect(schema.complexTypes.map(\.isAbstract) == [false, false, false, true])
        #expect(
            schema.complexTypes.map(\.content) == [
                .simple(.init(method: .extension, base: .init(.decimal))),
                .complex(.init(method: .extension, base: try Self.shop("Order"), particle: .model(.sequence, [], .once))),
                .simple(.init(method: .restriction, base: try Self.shop("Price"), facets: [.maxLength("3")])),
                .empty,
            ]
        )
        #expect(schema.complexTypes[0].attributes == [.attribute(.init(name: "currency", type: .named(.init(.token))))])
    }

    @Test
    func `global components are kept by kind`() throws {
        let schema = try Self.read(
            """
            <xs:element name="Order" abstract="true"/><xs:element name="Gift" substitutionGroup="Order"><xs:complexType/></xs:element>
            <xs:element name="Size"><xs:simpleType><xs:restriction base="xs:int"/></xs:simpleType></xs:element>
            <xs:attribute name="lang" default="nl"/><xs:simpleType name="Code"><xs:restriction base="xs:string"/></xs:simpleType>
            <xs:group name="Bank"><xs:all><xs:element name="Iban"/></xs:all></xs:group><xs:attributeGroup name="Marks"><xs:attribute name="a" fixed="1"/></xs:attributeGroup>
            """
        )
        #expect(schema.elements.map(\.name) == ["Order", "Gift", "Size"])
        #expect(schema.elements[0].isAbstract)
        #expect(schema.elements[1].substitutes == (try Self.shop("Order")))
        #expect(schema.elements[1].type == .complex(.init()))
        #expect(schema.elements[2].type == .simple(.init(variety: .restriction(of: .named(.init(.int)), facets: []))))
        #expect(schema.attributes == [.init(name: "lang", default: "nl")])
        #expect(schema.simpleTypes.map(\.name) == ["Code"])
        #expect(schema.groups == [.init(name: "Bank", particle: .model(.all, [.element(.init(name: "Iban"), .once)], .once))])
        #expect(schema.attributeGroups == [.init(name: "Marks", attributes: [.attribute(.init(name: "a", fixed: "1"))])])
    }

    @Test
    func `what the schema states wrongly is refused with its place`() throws {
        let wrong: [(String, W3C.XML.Schema.`2`.Error)] = [
            (#"<xs:element/>"#, .missing(attribute: "name", of: "element")),
            (#"<xs:element name="a" form="x"/>"#, .value("x", attribute: "form", of: "element")),
            (#"<xs:element name="a" type="q:b"/>"#, .prefix("q:b")),
            (#"<xs:attribute name="a" use="x"/>"#, .value("x", attribute: "use", of: "attribute")),
            (#"<xs:complexType><xs:sequence><xs:any maxOccurs="x"/></xs:sequence></xs:complexType>"#, .value("x", attribute: "maxOccurs", of: "any")),
            (#"<xs:complexType><xs:sequence><xs:group/></xs:sequence></xs:complexType>"#, .missing(attribute: "ref", of: "group")),
            (#"<xs:complexType><xs:simpleContent/></xs:complexType>"#, .missing(attribute: "extension or restriction", of: "simpleContent")),
        ]
        for (text, error) in wrong { #expect(throws: error) { try Self.read(text) } }
        #expect(throws: W3C.XML.Schema.`2`.Error.unexpected(element: "a", in: "a schema document")) { try W3C.XML.Schema.`1`.Schema(.init(name: "a")) }
    }
}
