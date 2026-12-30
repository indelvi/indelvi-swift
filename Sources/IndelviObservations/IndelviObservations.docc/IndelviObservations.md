# ``IndelviObservations``

Measures of development, and records of what people observe.

## Overview

A ``Measure`` asks a question, such as how clearly a person says a word. An ``ObservationRecord`` is an answer to it,
with the time and, for many measures, the word or other item that it is about.

```swift
import IndelviElements
import IndelviObservations

let received = try JSONDecoder().decode([IfKnown<Measure>].self, from: data)
let measures = received.compactMap(\.value)

let observation = try ObservationRecord(measure: measure, answer: .speechClarityWord(word, .clear))
let earlier = try ObservationRecord(measure: measure, answer: .speechClarityWord(word, .developing), time: yesterday)

switch observation.answer {
case .speechClarityWord(let word, let clarity): show(word, clarity)
default: break
}
```

The initializer throws an ``ObservationError`` if the measure takes another type of answer, or if the time isn't
possible.

## Types of answer

| Type | Answer | JSON |
| --- | --- | --- |
| `binary` | `Bool`: yes or no | `"0"`, `"1"` |
| `behaviorFrequency` | ``BehaviorFrequency``: `never`, `emerging`, `developing`, `achieved` | 0, 10, 50, 90 |
| `speechClarity` | ``SpeechClarity``: `unclear`, `developing`, `clear` | 10, 50, 90 |
| `completeness` | ``Completeness``: `partial`, `developing`, `complete` | 10, 50, 90 |
| `count` | `Int`, from 0 to 9007199254740991 | The number |
| `amount` | `Decimal`, from 0 to less than 1000000000000 | The number |

The first four can also be about an item. Add `SpeechSound`, `Word`, `Sentence` or `ChecklistItem` to the name, and give
the item first:

```swift
let answers: [ObservationRecord.Answer] = [
    .binary(true),
    .binarySentence(sentence, true),
    .completenessSpeechSound(.voicelessPostalveolarAffricate, .developing),
    .behaviorFrequencyChecklistItem(item, .emerging),
    .count(3),
]
```

The codes of a rating give its order. They are not measurements, so don't calculate an average from them. A rating that
is missing or unknown is not the same as the lowest one, so handle it as `nil`.

A server can have types that are newer than the app. ``IfKnown`` reads a list that has some of them.

## Amounts

- Write an amount that isn't a whole number as text: `Decimal(string: "3.133")`. Swift makes the literal `3.133` from a
  `Double`, which gives 3.132999999999999488.
- .NET keeps 28 or 29 digits, and Swift keeps more. An observation rounds an amount such as 100 / 60 to the digits that
  .NET keeps, so that the app and its server have the same one.
- Show the `unit` of the measure with an amount, if it has one.
- Add up the values of a measure only if its `isExtensive` is `true`. Its `level` says what else you can do with them.

## Times and identifiers

- For something that happens now, leave `time` out.
- For something that happened earlier, give its `time`. The observation then also has the current time as `recorded`.
- A time is cut to the millisecond. It can't be before the year 2000, or more than a minute after the time of recording.

Each new observation has a random `id`. Store the observation before you send it, and send the same one if you try
again, so that a server can tell a repeat from a new observation.

## Send observations

Sort the keys when you write an observation:

```swift
let encoder = JSONEncoder()
encoder.outputFormatting = .sortedKeys
let body = try encoder.encode(observations)
```

.NET refuses an observation if its type, `d`, isn't the first property. `JSONEncoder` otherwise changes the order each
time the app starts, so the error comes and goes.

## Differences from .NET

- **Names:** the .NET type is called `Observation`. A Swift type with that name breaks the `@Observable` macro in each
  file that imports it.
- **Reading:** `JSONDecoder` hides some things that .NET refuses: a property that occurs twice, a type that isn't the
  first property, and a whole number written as `1.0` or `-0`. The library writes none of them if you sort the keys.
- **Amounts:** .NET keeps a zero at the end, as in `1.50`. Swift writes `1.5`, which is the same amount.
- **Measures:** you can't write a measure as JSON, because its type wouldn't come first. To keep one, store the JSON
  that the server sent, or its properties.
- **Unknown types:** .NET refuses a list that has one. ``IfKnown`` leaves out only that item.

## Include the notice

This library uses `IndelviSpeech`, which has material under CC BY 4.0. If you share an app that uses either of them,
include the [notice](https://github.com/indelvi/indelvi-swift/blob/main/THIRD-PARTY-NOTICES.txt) with its other notices.
