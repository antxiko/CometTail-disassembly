# Comet Tail - commented disassembly

*(También [en español](README.es.md).)*

The commented disassembly of **Comet Tail** (ASCII, 1983) for the MSX, a 16 KB cartridge.

- **100 %** of the binary explained: 3,137 bytes of code and 13,247 of named data; not one byte unassigned.
- **56.3 %** of the instructions commented, 142 routines and labels.
- The listing reassembles into the dump **byte for byte** (`make verify`).
- The 50 scenes: [THE SCENES](docs/THE-SCENES.md).
- The password written in the walls and the credits nobody sees: [SECRETS AND BUGS](docs/SECRETS-AND-BUGS.md).
- Every picture and sound comes from reading the ROM or running it on an MSX emulated by us.

The site: <https://antxiko.github.io/CometTail-disassembly/>
(in Spanish: <https://antxiko.github.io/CometTail-disassembly/es/>).

## Rebuilding it

The image of the original is not distributed. Put yours in the root as `comettail.rom` (sha1 `a054ddea...`) and run `make`. The details are in [UNDER THE HOOD](docs/UNDER-THE-HOOD.md).

## Legal

The game belongs to its rights holders. The licence in `LICENSE` covers only the tools, comments, analysis and documentation here. See [LEGAL-NOTICE.md](LEGAL-NOTICE.md).
