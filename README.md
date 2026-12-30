# Daiku template

A counter as a start for your own design. Everything runs in a dev container: open this directory in Visual
Studio Code and choose "Reopen in Container".

## First start

1. Open the project in the dev container.
2. Visual Studio Code asks whether missing packages should be downloaded. Choose "Always", or run `dub fetch` in the terminal.
3. When the download is finished, press Ctrl+Shift+P and run "Developer: Reload Window".

The last step is only necessary once. The language server does not find packages which are downloaded after its start, so
there is no completion for `daiku` before.

## Commands

| Command | Result |
|---|---|
| `dub run` | writes the SystemVerilog code to `build/counter.sv` |
| `dub test` | runs the `unittest` blocks |
| `test/simulate.sh` | simulates the counter, and writes the waveform to `build/counter.vcd` |
| `dub run daiku-doc` | writes the documentation to `build/doc/index.html` |

The design is in `src/counter.d`, the test bench in `test/counter.cpp`. To read the documentation in Visual Studio Code,
right-click `build/doc/index.html` and choose "Show Preview".

Names which are not valid in SystemVerilog are encoded, for example `value$reg` as `DkN5valueP3reg`. This writes a copy
with the original names. It is only for reading:

```sh
dub run -q -y daiku-demangle < build/counter.sv > build/counter.demangle.sv
```

GitHub runs the tests for every commit, and publishes the documentation of the branch `main` using GitHub Pages, see the
[documentation of this template](https://daiku-lang.github.io/daiku-template/). Enable this once in the settings of your
repository: choose "GitHub Actions" as the source in the section "Pages".

This template is in the public domain (CC0), so you can use it without any conditions. Replace `LICENSE.txt` with the
license of your own design.
