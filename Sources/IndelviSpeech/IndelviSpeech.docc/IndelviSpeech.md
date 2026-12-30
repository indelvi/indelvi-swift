# ``IndelviSpeech``

Speech sounds in the International Phonetic Alphabet, and the phonemes of English.

## Overview

| Type | What it holds |
| --- | --- |
| ``SpeechSound`` | One to eight symbols, such as `t͡ʃ` |
| ``SpeechSymbol`` | One character of the alphabet: a consonant, a vowel or a mark |
| ``Phoneme`` | The sound that stands for a phoneme, and the other sounds that people pronounce it with |

```swift
import IndelviSpeech

let vowels = SpeechSound.all.filter { $0.type == .vowel }
let labels = vowels.map { "\($0)" }                 // "i", "y", "ɪ" and so on

let sound = SpeechSound("t͡ʃ")
sound == .voicelessPostalveolarAffricate            // true
sound?.symbols.count                                // 3
sound?.type                                         // .consonant

Phoneme.English.p.allophones.map { "\($0)" }        // ["pʰ"]
```

The lists are the ones in the .NET package `Indelvi.Speech`. A sound does not have to be in ``SpeechSound/all``: any one
to eight symbols make a sound.

## Text from a keyboard

Many symbols look like another character. The initializer returns `nil` for a character that is not a symbol, and does
not guess which one it stands for:

| Not a symbol | The symbol |
| --- | --- |
| `g`, U+0067 | `ɡ`, U+0261 |
| `:`, U+003A | `ː`, U+02D0 |
| `'`, U+0027 | `ʼ`, U+02BC |
| `ʧ`, U+02A7 | `t͡ʃ`, three symbols |

It splits a letter from its accent if that gives symbols. So `ã` becomes `a` and a tilde, but `é` returns `nil`, because
the alphabet writes a high tone as `˦`.

## Compare and store sounds

Compare sounds and not their text. Swift counts two texts as equal if they differ only in the order of their marks, or
in whether an accent is a character of its own. .NET and ``SpeechSound`` do not.

The JSON of a sound is its text. In a dictionary such as `[SpeechSound: Int]`, it is the name of a property. Swift's
encoder keeps only one of two sounds there that differ only in the order of their marks. To keep both, use an array.

An error for a sound doesn't contain its text. But any error inside a dictionary contains the names of the properties
that lead to it, and here those are sounds. If they can say something about a person, don't log it.

## Include the notice

The symbols and their names are adapted from *The Unicode Cookbook for Linguists*, under CC BY 4.0. If you share an app
that uses this library or `IndelviObservations`, include the
[notice](https://github.com/indelvi/indelvi-swift/blob/main/THIRD-PARTY-NOTICES.txt) with its other notices.
