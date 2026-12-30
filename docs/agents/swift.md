<!-- Copied from axiotypic/standards standards/shared/docs/swift.md at v0.2.0. Change it there; the check-agent-standards action fails on local edits. If docs/agents/guides/swift.md exists, read it too: it adds to this guide and wins where it is more specific. -->

# Swift repositories

Use this guide to start a repository of Swift packages for Apple devices, or to change how one builds, checks or
releases.

## Before the first commit

Create the repository with SHA-1 commit IDs, which have 40 characters. Swift Package Manager cannot fetch a repository
that uses SHA-256, and a repository cannot change its format later.

A package is a whole repository. Its libraries share one version, and a project that uses one library fetches
everything.

## Settings to share

| File | How a repository uses it |
| --- | --- |
| `.swift-format` | As it is. `swift format` finds it, and comes with Xcode |
| `.editorconfig` | The block has the same indent |

List the ones to copy in `eng/data/agent-standards.json`. If code breaks a rule, change the code. If the rule is wrong
for one line, put `// swift-format-ignore: <rule>` above it and say why.

## Compiler settings

Swift Package Manager has no way for a package to inherit settings. So put these in each `Package.swift`, and give them
to every target:

```swift
// swift-tools-version: 6.2

let settings: [SwiftSetting] = [
    .enableUpcomingFeature("ExistentialAny"),
    .enableUpcomingFeature("ImmutableWeakCaptures"),
    .enableUpcomingFeature("InferIsolatedConformances"),
    .enableUpcomingFeature("InternalImportsByDefault"),
    .enableUpcomingFeature("MemberImportVisibility"),
    .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
    .strictMemorySafety(),
    .treatAllWarnings(as: .error),
]
```

- Do not read the settings from a file. `Package.swift` can do that in its own repository, but it then fails in a
  project that fetches the package. Swift Package Manager runs it there before it checks out the other files.
- Set `swiftLanguageModes: [.v6]` on the package.
- Warnings are errors only in the repository itself. Swift Package Manager ignores that setting in a dependency.
- In a target of views, add `.defaultIsolation(MainActor.self)`. Leave it out of a library that does work of its own.

## Libraries

- Name each supported platform and its oldest version in `platforms`. Do not add code for a platform that nobody uses.
- Import a module with `public import` only if the public API uses its types.
- Describe each library in a DocC catalogue, `Sources/<name>/<name>.docc`. Xcode shows it to the people who use it.
- Commit `Package.resolved` if the package has dependencies. It fixes their versions for the repository alone.
- Before 1.0.0, tell people to depend on the package with `.upToNextMinor(from:)`. With `from:`, they also get a release
  that breaks their code.

## Workflows

- Run Swift jobs on the `xcode-27` label. Foundation on Linux is not the one on Apple devices, so a test there does not
  show that a library works. Run the other checks on Linux, which costs less in a private repository.
- Run `swift format lint --strict --recursive Package.swift Sources Tests`, then `swift test`.
- `swift test` runs on macOS. Compile for iOS too:
  `xcodebuild build -scheme <package>-Package -destination generic/platform=iOS`. That scheme exists only if the package
  has several libraries. `xcodebuild -list` shows the name of each scheme.
- End with one job that needs all the others and fails unless each one passed. Require only that job in the ruleset.

## Releases

A version is a Git tag, such as `v1.2.3`. There is no feed to publish to, so a version exists as soon as someone pushes
its tag.

- Release from a workflow that a person starts with the new version. It runs every check, and only then creates the tag.
- Never move or delete a version tag. Swift Package Manager remembers the commit of each version, and refuses one that
  changed. If a release is wrong, make another.
- Add a ruleset for tags that match `v*`, so that nobody can change or delete one.
