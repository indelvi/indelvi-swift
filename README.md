# indelvi-swift

Indelvi's open-source Swift libraries for apps on Apple devices. An app uses them to share data with Indelvi's services.

| Library | What it does |
| --- | --- |
| [`IndelviElements`](Sources/IndelviElements/IndelviElements.docc/IndelviElements.md) | Identifiers of the words, sentences and checklist items that people observe |
| [`IndelviObservations`](Sources/IndelviObservations/IndelviObservations.docc/IndelviObservations.md) | Measures of development, and records of what people observe |
| [`IndelviSpeech`](Sources/IndelviSpeech/IndelviSpeech.docc/IndelviSpeech.md) | Speech sounds in the International Phonetic Alphabet, and the phonemes of English |

The libraries have not reached version 1.0.0, so a new release can change an API. The
[release notes](https://github.com/indelvi/indelvi-swift/releases) describe each breaking change.

## Use a library

In Xcode, choose **File > Add Package Dependencies** and enter `https://github.com/indelvi/indelvi-swift`. Or add it
to a `Package.swift`:

```swift
dependencies: [
    .package(url: "https://github.com/indelvi/indelvi-swift", .upToNextMinor(from: "0.1.0"))
],
targets: [
    .target(
        name: "MyLibrary",
        dependencies: [.product(name: "IndelviObservations", package: "indelvi-swift")]
    )
]
```

Use `.upToNextMinor`, or **Up to Next Minor Version** in Xcode, because a release such as 0.2.0 can break your code. Until
version 0.1.0 is released, use `branch: "main"` instead.

All libraries share one version. Only the latest release is supported.

## What the libraries need

- iOS 26 or macOS 26, or later
- Xcode 26 or later

They have no dependencies. [axiotypic-swift](https://github.com/axiotypic/axiotypic-swift) has the libraries for data
frames, dates and times.

## Contribute

See the [contributor guide](CONTRIBUTING.md) and the [security policy](SECURITY.md). The code has the
[MIT license](LICENSE). `IndelviSpeech`, which `IndelviObservations` uses, also has material under another license, as
the [notices](THIRD-PARTY-NOTICES.txt) say.
