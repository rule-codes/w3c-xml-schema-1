import Testing
import W3C_XML_Schema_1

@Suite
struct `W3C.XML.Schema.1.Occurrence Tests` {

    typealias Occurrence = W3C.XML.Schema.`1`.Occurrence

    @Test
    func `a particle is optional when it may be left out, and repeated when it may occur more than once`() {
        #expect(!Occurrence.once.isOptional)
        #expect(!Occurrence.once.isRepeated)
        #expect(Occurrence(minimum: 0, maximum: 1).isOptional)
        #expect(!Occurrence(minimum: 0, maximum: 1).isRepeated)
        #expect(Occurrence(minimum: 1, maximum: 2).isRepeated)
        #expect(Occurrence(minimum: 0, maximum: nil).isRepeated)
    }
}
