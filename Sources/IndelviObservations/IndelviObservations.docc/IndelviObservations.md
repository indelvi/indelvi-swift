# ``IndelviObservations``

Types for the values that people record when they observe development.

## Overview

``BehaviorFrequency`` says how often a person shows a behavior.

```swift
import IndelviObservations

BehaviorFrequency.emerging.rawValue                       // 10
BehaviorFrequency(rawValue: 50)                           // .developing
BehaviorFrequency(rawValue: 7)                            // nil
BehaviorFrequency.emerging < BehaviorFrequency.developing // true
```

The JSON of a rating is its code. A decoder throws a `DecodingError` for a code that no rating has. A rating that is
missing or unknown is not the same as `never`, so handle it as `nil`.
