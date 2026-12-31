# Contribute a change

For a bug, [open an issue](https://github.com/indelvi/indelvi-swift/issues/new/choose) or go straight to a pull
request. For a feature or a change to a public API, open an issue first and wait until a maintainer agrees. For a security
problem, follow the [security policy](SECURITY.md) instead.

## Set up

Install Xcode 27 or later on a Mac. Then:

| Command | What it does |
| --- | --- |
| `swift test` | Compiles the libraries and runs the tests |
| `swift format --in-place --recursive Package.swift Sources Tests` | Corrects the format of the Swift files |
| `swift format lint --strict --recursive Package.swift Sources Tests` | Checks the format and style, as CI does |
| `pnpm install`, then `pnpm lint` | Checks Markdown, spelling and the list of speech sounds. This needs Node.js 26 and [pnpm](https://pnpm.io/installation). |

CI runs these on macOS. It also builds the libraries for iOS, and runs the tests on an iPhone and an iPad simulator. To
use a simulator yourself, open the package in Xcode, choose the simulator and select **Product > Test**.

On Windows or Linux, you can compile and test in a container. This finds most mistakes, but the Foundation there is not
the one on Apple devices, so wait for CI too:

```shell
docker run --rm -v "${PWD}:/src" -w /src swift:6.4 swift test --scratch-path /tmp/build
```

## Rules

- **Platforms.** The libraries support Apple platforms only. Do not add code for another one.
- **Public API.** Each public declaration needs a documentation comment. Import a module with `public import` only if
  the public API uses its types.
- **Same behavior as the services.** A type has the same values and the same JSON as in
  [indelvi-dotnet](https://github.com/indelvi/indelvi-dotnet). It refuses a value that it does not know, and never gives
  a missing one a meaning.
- **Compiler settings.** Every target uses the `settings` in `Package.swift`. Warnings are errors here, but not in a
  project that uses the package.
- **Dependencies.** A library has none but the libraries of
  [axiotypic-swift](https://github.com/axiotypic/axiotypic-swift) unless a maintainer agrees.
- **Errors.** A message says where a problem is. It never contains the data, which can be personal.
- **Tests.** A bug fix needs a test that fails without it.
- **Commits and pull requests.** Use [Conventional Commits](https://www.conventionalcommits.org/en/v1.0.0/), with the
  library as the scope, such as `fix(observations): …`. Mark a breaking change with `!` and explain it in the body. If AI
  wrote any of a pull request, say so in its description.

`docs/agents`, the skills and some files at the root are copies from
[axiotypic/standards](https://github.com/axiotypic/standards), which a check in CI protects. Change them there.

## Test data from .NET

`test-data/indelvi-dotnet` holds files from indelvi-dotnet, and `source.json` names them and the commit. Both
repositories test them. To change a case, change it there first. After it merges, copy the files from a clone:

```shell
pnpm test-data ../indelvi-dotnet origin/main
```

This also writes `Sources/IndelviSpeech/SpeechList.swift` from `speech-sounds.json`. Do not edit that file by hand. To
change what is written, change `eng/speech-sounds.ts` and run `node eng/speech-sounds.ts`.

## Add a library

1. Add a target, a test target and a product to `Package.swift`. Start the names with `Indelvi`.
2. Describe the library in `Sources/<name>/<name>.docc/<name>.md`, and add it to the table in [README.md](README.md).

## Release

A maintainer runs the [release workflow](https://github.com/indelvi/indelvi-swift/actions/workflows/release.yml) on
`main` with the new version. It runs every check, then creates the tag and the GitHub release.

Swift packages have no feed. Swift Package Manager takes a version from its Git tag, and remembers the commit. So never
create, move or delete a version tag by hand. If a release is wrong, fix it in a new one. A rule on GitHub refuses a
version tag for a commit that has not passed the release workflow.

Every library shares the version, which follows [Semantic Versioning](https://semver.org). Before 1.0.0, a breaking change
or a feature raises the second number, and a fix raises the third.
