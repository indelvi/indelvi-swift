# Agent instructions

<!-- BEGIN axiotypic/standards agents:shared v0.2.0 -->
## Shared conventions

Edit this synced block at its [source](https://github.com/axiotypic/standards/tree/main/standards/shared).
`check-agent-standards` rejects local edits. More specific repository instructions take precedence.

- **GitHub writing.** Before writing a commit message, issue, PR or comment, read
  [docs/agents/conventions.md](docs/agents/conventions.md). Before triaging, read
  [docs/agents/triage-labels.md](docs/agents/triage-labels.md).
- **Parallel work.** In a linked Git worktree or alongside other agents, use your own browser
  session and stop only processes you started. Change shared tools only when asked. Keep secrets
  and local settings in their original checkout.
- **Workflow pins.** Pin external `uses:` references to a full commit ID, of 40 or 64 characters,
  with the release in a comment, for example `owner/repo@<commit ID> # v1.2.3`.
  `check-agent-standards` reads the release of these standards from that comment.
- **Commit IDs.** They have 40 characters in some repositories and 64 in others. A script, check or
  record that reads one accepts both. Git cannot fetch or merge between the two formats, so compare
  files by their content.
- **pnpm.** Install pnpm itself, at the version `packageManager` names, and run `pnpm`. Do not use
  Corepack, which Node 26 does not include.
- **Code owners.** Name a person or a team that exists in `CODEOWNERS`. GitHub asks nobody to review
  for a name it does not know.
<!-- END axiotypic/standards agents:shared -->

This repository is public. Never add a private feed, package, repository name, URL, issue link or internal
identifier, and never commit a secret.

Read [CONTRIBUTING.md](CONTRIBUTING.md) first. It has the commands and the rules for code.

- **Check your work:** run `swift test`, then `swift format lint --strict --recursive Package.swift Sources Tests`. Run
  `pnpm lint` if you changed any other file.
- **Platforms:** the libraries support Apple platforms only. You can compile and test them in the `swift` container on
  another system, but only CI on macOS shows that they work.
- **Public API:** give each public declaration a documentation comment. Import a module with `public import` only if the
  public API uses its types.
- **Same behavior as the services:** a type here has the same values and the same JSON as in
  [indelvi-dotnet](https://github.com/indelvi/indelvi-dotnet). Never give a missing or unknown value a meaning, such as
  the lowest rating. Test it with data from there, in `test-data/`. Do not edit those files here, or
  `Sources/IndelviSpeech/SpeechList.swift`, which a script writes from them.
- **Dependencies:** a library has none but the libraries of
  [axiotypic-swift](https://github.com/axiotypic/axiotypic-swift) unless a maintainer agrees.
- **Releases:** never create, move or delete a version tag. The tag is the release, and the release workflow makes it.
- **Git format:** commit IDs here have 40 characters. Do not move the repository to SHA-256, which Swift Package Manager
  cannot fetch.
- **Spelling:** use US English. Add a correct word to `cspell.yaml` rather than reword to avoid it.
- **Commits and pull requests:** use Conventional Commits, `type(scope): description`, with the library as the scope.
  Open pull requests as drafts.
- **AI authorship:** disclose it in pull requests and issues, never in files. Keep authorship credit.
  Before committing or posting on GitHub, remove AI session links, IDs and session trailers, including
  `Claude-Session`. Check pull requests, issues, comments, reviews, replies and quoted text.
