# w3c-xml-schema-1

An independent implementation of W3C XML Schema 1. Not affiliated with, endorsed by or certified by the W3C.

Use this package when you need to read a W3C XML Schema into Swift values: its elements, attributes, complex types, groups and imports.

Class: standard.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/w3c-xml-schema-1", branch: "main")`
- `.product(name: "W3C XML Schema 1", package: "w3c-xml-schema-1")`

## Products

- `W3C XML Schema 1` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Left out

The edition: XML Schema Part 1: Structures, second edition, W3C Recommendation of 28 October 2004. Of version 1.1, `override` is read as an import; its assertions, type alternatives and open content are not.

- Annotations, identity constraints (`key`, `keyref`, `unique`), notations and the `block` and `final` attributes are not kept.
- A document is not checked against a schema, and what a schema imports is named, not fetched.
