# 🌸 Haiku Machine

Een macOS menubar-app die via Claude (OpenRouter) een Nederlandse haiku genereert over elk onderwerp.

## Wat het doet

- Zit in je menubar als 🌸
- Klik → popover opent
- Typ een onderwerp, druk op Enter
- Claude genereert een haiku in het Nederlands (5-7-5)
- Kopieer met één klik

## Setup in Xcode

### Optie A — XcodeGen (aanbevolen)
```bash
brew install xcodegen
cd haiku-machine
xcodegen generate
open HaikuMachine.xcodeproj
```

### Optie B — Handmatig
1. Xcode → File → New → Project → macOS → App
2. Product Name: `HaikuMachine`, Interface: SwiftUI, Language: Swift
3. Vervang de gegenereerde bestanden door de 3 bestanden in `/HaikuMachine/`
4. Voeg aan de target toe: `Info.plist` en `HaikuMachine.entitlements`
5. In Build Settings: zet `INFOPLIST_FILE` naar het juiste pad

### API key
Staat al ingebakken in `ClaudeService.swift` (OpenRouter, jouw key).
Model: `anthropic/claude-3-haiku` — snel en goedkoop.

## Run
`⌘R` in Xcode → 🌸 verschijnt in je menubar.
