# La Diosa de Cozumel - commented disassembly

*(También [en español](README.es.md).)*

The commented disassembly of **La Diosa de Cozumel** (Aventuras AD / Dinamic, 1990) for the MSX, a two-sided tape.

- **100 %** of the binary explained: 8,238 bytes of code and 104,359 of named data; not one byte unassigned.
- **41.5 %** of the instructions commented, 646 routines and labels.
- The listing reassembles into the dump **byte for byte** (`make verify`).
- **A map of each part to move around**, with every screen: [PART ONE](https://antxiko.github.io/LaDiosaDeCozumel-disassembly/PART-ONE.html) and [PART TWO](https://antxiko.github.io/LaDiosaDeCozumel-disassembly/PART-TWO.html).
- **The second tape cannot be finished**: it has two digits swapped. Why, and how to mend it: [THE BROKEN TAPE](docs/THE-BROKEN-TAPE.md).
- The whole solution, played order by order by the tests: [THE SOLUTION](docs/THE-SOLUTION.md).
- Every picture comes from running the tape on our own emulator.

The site: <https://antxiko.github.io/LaDiosaDeCozumel-disassembly/>
(in Spanish: <https://antxiko.github.io/LaDiosaDeCozumel-disassembly/es/>).

## Rebuilding it

The image of the original is not distributed. Put yours in the root as `cozumel_a.tsx` (sha1 `6d293e2f...`) and run `make`. The details are in [UNDER THE HOOD](docs/UNDER-THE-HOOD.md).

## Legal

The game belongs to its rights holders. The licence in `LICENSE` covers only the tools, comments, analysis and documentation here. See [LEGAL-NOTICE.md](LEGAL-NOTICE.md).
