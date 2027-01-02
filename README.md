# w3c-xml-schema-1

An independent implementation of W3C XML Schema 1. Not affiliated with, endorsed by or certified by the W3C.

Use this package when you need to read a W3C XML Schema into Swift values: its elements, attributes, complex types, groups and imports.

Class: standard.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

Only this package's own tests cover it: no public test program and no public test data does.

## Install

- `.package(url: "https://github.com/rule-codes/w3c-xml-schema-1", branch: "main")`
- `.product(name: "W3C XML Schema 1", package: "w3c-xml-schema-1")`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `W3C XML Schema 1` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### W3C_XML_Schema_1

- `W3C.XML.Schema.1` (enum)
- `W3C.XML.Schema.1.Attribute` (struct)
- `W3C.XML.Schema.1.Attribute.Group` (struct)
- `W3C.XML.Schema.1.Attribute.Item` (enum)
- `W3C.XML.Schema.1.Attribute.Use` (enum)
- `W3C.XML.Schema.1.ComplexType` (struct)
- `W3C.XML.Schema.1.ComplexType.Content` (enum)
- `W3C.XML.Schema.1.Compositor` (enum)
- `W3C.XML.Schema.1.Derivation` (struct)
- `W3C.XML.Schema.1.Derivation.Method` (enum)
- `W3C.XML.Schema.1.Element` (struct)
- `W3C.XML.Schema.1.Form` (enum)
- `W3C.XML.Schema.1.Group` (struct)
- `W3C.XML.Schema.1.Import` (struct)
- `W3C.XML.Schema.1.Import.Kind` (enum)
- `W3C.XML.Schema.1.Occurrence` (struct)
- `W3C.XML.Schema.1.Particle` (enum)
- `W3C.XML.Schema.1.Schema` (struct)
- `W3C.XML.Schema.1.TypeDefinition` (enum)
- `W3C.XML.Schema.1.Wildcard` (struct)
- `W3C.XML.Schema.1.Wildcard.Processing` (enum)

## Left out

- The assertions, type alternatives and open content of XML Schema 1.1: the package reads XML Schema Part 1: Structures, second edition of 28 October 2004, and of version 1.1 only `override`, as an import
- Annotations, identity constraints (`key`, `keyref`, `unique`), notations and the `block` and `final` attributes: they are not kept
- Checking a document against a schema: the package reads a schema into values and validates nothing
- Fetching what a schema imports: an import is named, not fetched

## Notice

The notices of third-party material are in [NOTICE.md](NOTICE.md).
