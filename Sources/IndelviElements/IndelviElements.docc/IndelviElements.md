# ``IndelviElements``

Identifiers of the words, sentences and checklist items that people observe.

## Overview

| Type | What it identifies |
| --- | --- |
| ``WordID`` | A word in one language with one meaning |
| ``SentenceID`` | A sentence in one language with one meaning |
| ``ChecklistItemID`` | An item on a checklist |

An identifier is a whole number from 100000000001 to 999999999999. An initializer returns `nil` for any other number.

```swift
import IndelviElements

let word = WordID(rawValue: 819_665_079_228)
word?.rawValue                  // 819665079228
WordID(rawValue: 0)             // nil
word.map { "/words/\($0)" }     // "/words/819665079228"
```

Each type is separate, so the compiler refuses a sentence where a word belongs. They can have the same number, so store
what a number identifies beside it.

The JSON of an identifier is its number. In a dictionary such as `[WordID: Int]`, it is the name of a property:
`{"819665079228": 3}`. A decoder throws a `DecodingError` for a number that no identifier has.

The error for an identifier doesn't contain its number. But any error inside a dictionary contains the names of the
properties that lead to it, and here those are identifiers. If they can say something about a person, don't log it.

The types can't make an identifier from the text of a word or a sentence. Use the one that a server sends.
