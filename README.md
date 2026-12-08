<p align="center">
    <img src="./banner.png" alt="FTL: Advanced Edition II" width="100%">
</p>

 <p align="center">
    <strong>Beyond the Advanced Edition.</strong>
    <br>
    An unofficial expansion for FTL: Faster Than Light.
</p>

<p align="center">
    <img src="https://img.shields.io/badge/Status-In_Development-orange">
    <img src="https://img.shields.io/badge/Platform-Windows-blue">
    <img src="https://img.shields.io/badge/Engine-Hyperspace-purple">
    <img src="https://img.shields.io/github/last-commit/LuckyJojo11/FTL-Advanced-Edition-2">
    <img src="https://img.shields.io/github/issues/LuckyJojo11/FTL-Advanced-Edition-2">
</p>

---

## About

**FTL: Advanced Edition II (AEII)** is an unofficial fan-made expansion mod for **FTL: Faster Than Light**.

The project aims to expand the original game with new content,
mechanics and possibilities while preserving the atmosphere,
gameplay and identity of FTL.

Unlike a traditional content mod, AEII also extends the underlying
game engine through a customized version of FTL Hyperspace,
allowing for features beyond conventional XML and Lua modding.

## Planned Features

- New events and encounters
- New sectors and exploration opportunities
- New player and enemy ships
- New weapons, drones and augmentations
- Expanded gameplay mechanics
- Additional strategic decisions
- Custom event choice types
- Native engine extensions
- Improved modding capabilities
- A dedicated project wiki

More features will be announced as development progresses.

## Custom Hyperspace Engine

AEII uses its own fork of FTL Hyperspace to implement native
gameplay and engine extensions.

The engine is developed in a separate repository:

[FTL-Hyperspace-AEII](https://github.com/LuckyJojo11/FTL-Hyperspace-AEII)

### Custom Choice Types

One of the first native engine extensions introduces
XML-configurable event choice types.

This allows developers to define custom colors and availability
for event options.

```xml
<choiceTypes>
    <type color="#FFFFFF" valid="true">0</type>
    <type color="#969696" valid="false">1</type>
    <type color="#00C3FF" valid="true">2</type>
    <type color="#FF5555" valid="true">3</type>
</choiceTypes>
```

These types can be used directly inside event definitions:

```xml
<choice type="3">
    <text>Accept the challenge.</text>
    <event/>
</choice>
```

This feature is currently undergoing testing.

## Development Status

AEII is currently in early development.

| Component | Status |
| --- | --- |
| Project infrastructure | Operational |
| Custom Hyperspace build pipeline | Operational |
| Custom Choice Types | In Testing |
| Event expansion | In Development |
| Sector expansion | Planned |
| Ship expansion | Planned |
| Weapon expansion | Planned |
| Project Wiki | In Development |
| Public Release | Not Yet Available |

Features, mechanics and technical implementations may change
significantly during development.

## Project Structure

```text
FTL-Advanced-Edition-2/
├── AE2/
│   └── data/
│       ├── scripts/
│       ├── events.xml.append
│       ├── events_aeii.xml
│       ├── events_ships.xml.append
│       ├── hyperspace.xml.append
│       ├── newEvents.xml.append
│       └── sector_data.xml.append
├── build.bat
├── test.bat
├── banner.png
├── .gitignore
└── README.md
```

The original game, external development tools and local test
installations are not included in this repository.

## Installation

AEII is not yet ready for public installation.

Installation instructions, compatible game versions and
required dependencies will be documented once a playable
release becomes available.

## Contributing

Suggestions, feedback and bug reports are welcome.

Please use the GitHub Issues section to report problems or
suggest new features.

When reporting a bug, please include:

- AEII version or commit
- Hyperspace version
- Steps to reproduce the issue
- Expected and actual behavior
- Relevant logs or screenshots

## Related Projects

| Project | Description |
| --- | --- |
| [FTL: Advanced Edition II](https://github.com/LuckyJojo11/FTL-Advanced-Edition-2) | Main mod repository |
| [AEII Hyperspace](https://github.com/LuckyJojo11/FTL-Hyperspace-AEII) | Custom engine extensions |
| [FTL Hyperspace](https://github.com/FTL-Hyperspace/FTL-Hyperspace) | Original Hyperspace project |
| [Slipstream Mod Manager](https://github.com/Vhati/Slipstream-Mod-Manager) | FTL mod installation tool |

## Credits

- **LuckyJojo11** — AEII development
- **Subset Games** — FTL: Faster Than Light
- **FTL Hyperspace Team** — Hyperspace modding framework
- **FTL Modding Community** — Tools, documentation and inspiration

## Disclaimer

FTL: Advanced Edition II is an unofficial fan-made project.

It is not affiliated with, endorsed by or developed by
Subset Games.

FTL: Faster Than Light and its original assets belong to
their respective copyright holders.

A legitimate copy of FTL: Faster Than Light is required
to play this modification.

---

<p align="center">
    <strong>FTL: Advanced Edition II</strong>
    <br>
    The journey continues.
    <br><br>
    Developed by
    <a href="https://github.com/LuckyJojo11">LuckyJojo11</a>
</p>
