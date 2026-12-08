# Julia study workflow cheat sheet

## Starting a session

Run Julia from the `jda` folder so the book's package environment and your startup file load:

```
cd ~/edu/ds/jda
julia --project=.
```

- The banner with the progress bar confirms `jda/startup.jl` loaded. It is pulled in by `~/.julia/config/startup.jl`.
- `Base.active_project()` prints which environment is active. It should end in `jda/Project.toml`.
- Keep one session open while you work. Startup and the first call of each function are slow; later calls are fast.
- Quit with `exit()` or ctrl-D.

## REPL modes and keys

One keystroke at an empty `julia>` prompt switches mode. Backspace on an empty line returns to `julia>`.

| Key | Mode | Use it for |
| --- | --- | --- |
| `]` | Package (`(jda) pkg>`) | Adding, removing and updating packages |
| `?` | Help | `?chapter!` shows a docstring; paste a symbol such as ⚡ to learn how to type it |
| `;` | Shell | One shell command, e.g. `zed -a startup.jl` to open a file in the current Zed window |

| Key or name | What it does |
| --- | --- |
| `ans` | Holds the last result, so `df = ans` captures it |
| Trailing `;` | Runs the line without printing the result |
| Tab | Completes names; `\alpha` then Tab gives α, `\:zap:` then Tab gives ⚡ |
| Up arrow, ctrl-R | Previous commands, and search through history |
| ctrl-C | Interrupts a running computation |
| ctrl-L | Clears the screen |

## Running code from Zed

There are two separate Julia sessions, and they do not share variables: the inline kernel in the editor, and the REPL in Zed's terminal.

- **Inline, one line or a selection:** put the cursor on the line in a `.jl` file and run `repl: run` from the command palette (ctrl-shift-enter by default on macOS). Output appears under the line. This uses the Jupyter kernel that IJulia provides.
- **Kernel housekeeping:** `repl: sessions` lists running kernels, `repl: clear outputs` removes inline results, and `repl: refresh kernelspecs` finds the Julia kernel again if Zed reports none.
- **A whole file, in the terminal REPL:** `include("solutions/exercises03.jl")` runs it top to bottom.
- **Your own functions, reloaded on save:** `using Revise` then `includet("file.jl")`. This needs Revise installed, and it tracks function definitions only, not top-level script lines.
- **Markdown:** open a `.md` file and run `markdown: open preview` to read the exercise sheets.

## Package commands

Type these after pressing `]`. They act on the active environment, shown in the prompt as `(jda)`.

| Command | What it does |
| --- | --- |
| `st` | Lists installed packages and versions |
| `st --outdated` | Lists packages behind their latest release, and what holds them back |
| `up` | Updates everything to the newest compatible versions |
| `add Name` / `rm Name` | Adds or removes a package |
| `add Name@1.3` | Forces a version; the error names any conflicting package |
| `undo` | Reverts the last package change |
| `instantiate` | Installs exactly what `Manifest.toml` lists, for a fresh clone or new machine |
| `precompile` | Compiles everything now, so load errors show up front |

- `Project.toml` lists which packages the project depends on. `Manifest.toml` records the exact versions resolved. Both are committed.
- This environment differs from the book's: RCall is removed, and JSON replaces JSON3. Book code that calls `JSON3.read` needs porting to JSON.jl.

## Chapter routine

1. Read the chapter and run the book's code from `chNN.jl`, line by line, inline in Zed.
2. Open `practice/exercisesNN.md` in Markdown preview for the problems. The solutions are not in that file.
3. Write answers in `solutions/exercisesNN.jl`, with explanations as comments above the code.
4. Check one answer at a time by clicking its `Solution` link, which opens `practice/answers/NN-MM.md`.
5. Run `chapter!(n)` in the terminal REPL when you move on, then commit to the `jda` branch.

The `exercises/` folder holds the book's original files, with solutions visible in the source. It is left unmodified so pulling from upstream never conflicts.

## Helpers in jda/startup.jl

These are defined in every session started in the `jda` project, including the inline kernel. The banner prints only in the terminal REPL.

| Helper | Result |
| --- | --- |
| `w"Alice Bob Clyde"` | `["Alice", "Bob", "Clyde"]`, like Elixir's `~w()` |
| `wa"foo bar"` | `[:foo, :bar]`, like `~w()a` |
| `chapter!(3)` | Saves the current chapter to `.progress` and updates the banner |
| `current_chapter()` | Returns the saved chapter number |

Two snippets that are not in the startup file but came up:

- `show(df; truncate=0, allcols=true)` prints a data frame without cutting long cells or hiding columns.
- A string placed directly above a function becomes its documentation, shown by `?name`.

## Messages that look like problems but are not

- **"Manifest resolved with a different julia version":** expected after a Julia upgrade. Running `up` rewrites the manifest and clears it.
- **"Method definition overwritten" in chapter files:** the book redefines functions as it goes, as you would in a REPL. Julia uses the newest definition.
- **`LoadError:` in front of an inline error:** a wrapper added when code runs from a file or a kernel cell. The real error is the one named after it.
- **A variable defined inline is missing in the terminal REPL, or the reverse:** they are separate sessions.
