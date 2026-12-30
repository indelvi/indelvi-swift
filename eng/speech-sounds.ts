// Writes Sources/IndelviSpeech/SpeechList.swift from the list of speech sounds that indelvi-dotnet shares.
//
// `pnpm test-data` runs this after it copies the list. With --check, it fails if the file isn't what it would write.
import { readFileSync, writeFileSync } from 'node:fs'
import { join } from 'node:path'

interface SpeechList {
  readonly symbols: readonly { symbol: string; name: string; kind?: string }[]
  readonly sounds: readonly { sound: string; type: string; name?: string }[]
  readonly phonemes: readonly { name: string; language: string; abstraction: string; allophones: readonly string[] }[]
}

const root = join(import.meta.dirname, '..')
const target = join(root, 'Sources/IndelviSpeech/SpeechList.swift')

export function writeSpeechList(): void {
  writeFileSync(target, swift())
}

function swift(): string {
  const list = JSON.parse(
    readFileSync(join(root, 'test-data/indelvi-dotnet/speech-sounds.json'), 'utf8'),
  ) as SpeechList
  if (list.phonemes.some(({ language }) => language !== 'en')) throw new Error('Only English phonemes are expected.')

  const symbols = new Map(list.symbols.map(({ symbol, name }) => [symbol, camelCase(name)]))
  const sounds = new Map(list.sounds.flatMap(({ sound, name }) => (name ? [[sound, camelCase(name)]] : [])))
  const kinds = Map.groupBy(list.symbols, ({ kind }) => kind)

  const newSound = (text: string): string =>
    `SpeechSound(${Array.from(text, (character) => `.${get(symbols, character)}`).join(', ')})`
  const constant = (text: string): string => {
    const line = `    public static let ${get(sounds, text)} = ${newSound(text)}`
    return line.length <= 120 ? line : line.replace(/\((.*)\)/, '(\n        $1\n    )')
  }
  const sound = (text: string): string => (sounds.has(text) ? `.${get(sounds, text)}` : newSound(text))

  return `// Written by eng/speech-sounds.ts from test-data/indelvi-dotnet/speech-sounds.json. Do not edit it.
//
// The symbols and their names are adapted from The Unicode Cookbook for Linguists. See THIRD-PARTY-NOTICES.txt.
import Foundation

/// A symbol of the International Phonetic Alphabet that a speech sound can have.
///
/// The raw value is its character. Another character that looks the same is not a symbol.
public enum SpeechSymbol: Unicode.Scalar, CaseIterable, Hashable, Sendable {
${list.symbols
  .map(({ symbol, name }) => `    /// ${show(symbol)}\n    case ${camelCase(name)} = ${literal(symbol)}\n`)
  .join('')}
    /// What the symbol stands for, or \`nil\` for the ejective mark, the tie bar and the word break.
    public var kind: Kind? {
        switch self {
${[...kinds]
  .map(([kind, members]) => {
    const names = members.map(({ name }) => `.${camelCase(name)}`).join(',\n            ')
    return `        case ${names}:\n            ${kind === undefined ? 'nil' : `.${camelCase(kind)}`}\n`
  })
  .join('')}        }
    }
}

extension SpeechSound {
${list.sounds
  .filter(({ name }) => name !== undefined)
  .map(
    ({ sound, type }) =>
      `    /// The ${type.toLowerCase()} \`${sound}\`.\n${constant(sound)}\n`,
  )
  .join('')}
    /// Every sound that has a name here, then the eight diphthongs of British English.
    ///
    /// An app can use other sounds too, such as \`pʰ\`.
    public static let all: [SpeechSound] = [
${list.sounds.map((entry) => `        ${sound(entry.sound)},\n`).join('')}    ]
}

extension Phoneme {
    /// The English phonemes, named by common spellings.
    public enum English {
${list.phonemes
  .map(({ name, language, abstraction, allophones }) => {
    const line = `            allophones: [${allophones.map(sound).join(', ')}]`
    const lines = allophones.map((text) => `                ${sound(text)},\n`).join('')
    return `        /// The phoneme /${abstraction}/.
        public static let ${camelCase(name)} = Phoneme(
            language: "${language}",
            abstraction: ${sound(abstraction)},
${line.length <= 120 ? line : `            allophones: [\n${lines}            ]`}
        )
`
  })
  .join('')}
        /// Every English phoneme, across accents.
        public static let all: [Phoneme] = [
${list.phonemes.map(({ name }) => `            ${camelCase(name)},\n`).join('')}        ]
    }
}
`
}

function camelCase(name: string): string {
  return name.charAt(0).toLowerCase() + name.slice(1)
}

function get(names: ReadonlyMap<string, string>, text: string): string {
  const name = names.get(text)
  if (name === undefined) throw new Error(`The list has no name for ${JSON.stringify(text)}.`)
  return name
}

function codePoint(symbol: string): string {
  return symbol.codePointAt(0)!.toString(16).toUpperCase()
}

function literal(symbol: string): string {
  return symbol < '\x7f' ? `"${symbol}"` : `"\\u{${codePoint(symbol)}}"`
}

function show(symbol: string): string {
  // A combining mark needs a circle to sit on.
  const shown = symbol === ' ' ? 'A space' : `\`${/\p{M}/u.test(symbol) ? '◌' : ''}${symbol}\``
  return `${shown}, U+${codePoint(symbol).padStart(4, '0')}.`
}

if (import.meta.main) {
  if (process.argv[2] !== '--check') writeSpeechList()
  else if (readFileSync(target, 'utf8') !== swift()) {
    console.error('Sources/IndelviSpeech/SpeechList.swift is not up to date. Run: node eng/speech-sounds.ts')
    process.exitCode = 1
  }
}
