# The broken tape

**Part two of La Diosa de Cozumel, in Dinamic's edition for the MSX, cannot be finished.** An address has two of its digits swapped.

## What happens

Many scenes end with "press a key". In part two, whenever that comes up, you get **Error 103** and the game goes back to the start.

The first time is when you **light the lamp inside the temple**. You can get past that by turning the pictures off with TEXTO, but it happens again with the Palenque necklace, and without that necklace there is no going on.

## Why

The last file on each side carries seven bytes that are copied to 0xF975. It is a patch: to wait for the key, the game goes through there.

| | What it says | |
|---|---|---|
| Part one | `call 0C83Bh` | the routine that waits for the key |
| Part two | `call 0C38Bh` | the middle of the one that draws lines |

It is easy to see: **C83B** and **C38B**. Somebody mistyped an address when making the second side. The line routine takes the game's flags for a picture, runs off the screen, and hence the error.

## How to mend it

In an emulator, once part two is loaded, it is enough to write this into memory:

| Address | Values |
|---|---|
| 0xF976 | 3B C8 |

The screens, the GIFs and the solution of part two were made that way. With those two bytes the game can be played to the end.

## It came like that

We have looked at another copy of the same edition, a .cas, and at a disk made from it: they carry the same seven bytes. The IBSA reissue has another interpreter, which does not need the patch and waits for the key by itself. We have read that; we have not played it.

Nor have we tried it on a real MSX.
