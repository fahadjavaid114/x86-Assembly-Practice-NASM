# x86 Assembly Practice (NASM)

A collection of 53 standalone 16-bit x86 assembly practice programs from my Computer Organization and Assembly Language (COAL) coursework. The examples progress from register operations and arithmetic to arrays, procedures, text-mode graphics, string instructions, and BIOS/interrupts.

These are study exercises, not a single application. The original numbering is retained so the files remain recognizable alongside the course notes.

## Explore the collection

| Directory | Topics | Files |
| --- | --- | ---: |
| [01-registers-and-arithmetic](examples/01-registers-and-arithmetic) | Register and memory operations, loops, addition, factorial | 9 |
| [02-arrays-and-bitwise](examples/02-arrays-and-bitwise) | Arrays, sorting, minimum/maximum, shifts, bit counts | 10 |
| [03-stack-and-subroutines](examples/03-stack-and-subroutines) | Calling routines, stack/register preservation, local variables | 3 |
| [04-text-mode-graphics](examples/04-text-mode-graphics) | VGA text memory, screen clearing, number/string rendering, drawing | 10 |
| [05-string-operations](examples/05-string-operations) | String comparison, length, scrolling, reverse output, string instructions | 11 |
| [06-bios-and-interrupts](examples/06-bios-and-interrupts) | BIOS services, keyboard scancodes, interrupt handling | 6 |
| [07-assessment-practice](examples/07-assessment-practice) | Quiz, midterm and viva exercises | 4 |

## Build

Install [NASM](https://www.nasm.us/) and use a DOS-compatible emulator such as [DOSBox](https://www.dosbox.com/) for experimentation. The exercises use real-mode DOS `.COM` output, not modern native Windows executables.

From the repository root, assemble a single exercise:

```sh
nasm -f bin examples/01-registers-and-arithmetic/2.asm -o addition.com
```

Or assemble the whole collection with Python 3:

```sh
python3 scripts/build_all.py
```

This generates binaries under `build/` and reports any assembly errors. All 53 sources were successfully assembled using NASM 2.16.03. This is **assembly validation**, not a functional runtime test: the code is preserved as coursework, and some exercises may be incomplete or demonstrate incorrect behavior intentionally. Data-first examples may need to be stepped through in a debugger or adjusted to establish their intended entry point.

## Runtime safety

Run these exercises in an isolated DOS emulator, not on the host machine. In particular, the interrupt/PIC exercises manipulate interrupt vectors or keyboard behavior and may temporarily lock up a DOS session. Reset the emulator if needed. The batch build script assembles files but never executes the resulting programs.

## Credits and scope

Collected by Fahad Javaid during COAL practice. The collection includes classroom demonstrations and assessment practice alongside personal exercises; inclusion is not a claim that every classroom example is original. The original practice filenames are retained and the personal identifier in the viva example is replaced with a fictional placeholder.

The Ping Pong project is maintained separately at [PingPong-x86-Assembly](https://github.com/fahadjavaid114/PingPong-x86-Assembly). Third-party project copies, an empty file, executables, and toolchain binaries are not part of this repository.
