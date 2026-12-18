# low-spec-toolkit

A collection of lightweight scripts, config tweaks, and honest notes for squeezing solid performance and clean aesthetics out of older, budget, and low-spec PCs.

## What's Inside
* **Scripts:** Quick system diagnostics, cleanup tools, and lightweight helper utilities.
* **Configs & Tweaks:** Minimalist desktop setups, dotfiles, and OS optimization notes.
* **Benchmarks:** Real-world testing notes on what actually improves responsiveness—and what doesn't.

Goals
Keep resource overhead minimal (RAM and CPU friendly).

Document practical fixes without bloated dependencies.

Share tested configs across Linux and Windows environments.

Roadmap
[x] Initial repository setup

[x] Add system info / quick health check script

[ ] Add lightweight desktop theme / dotfile tweaks

[ ] Add initial benchmark and optimization notes

## Disclaimer
Always review scripts and config files before running them on your own machine.
## Usage

### Windows
* **Easy (Recommended):** Download/clone the repo and double-click `run-windows.bat`. It will automatically ask for Administrator privileges and launch the diagnostic & quick-optimize menu.
* **Manual (PowerShell):** Open PowerShell in the repo folder and run:
  ```powershell
  powershell -ExecutionPolicy Bypass -File .\sys-check.ps1
### Linux
Run: "chmod +x sys-check.sh
./sys-check.sh" in your terminal
Disclaimer
Always review scripts and config files before running them on your own machine.


Once you commit that, your **low-spec-toolkit** repo is officially live with both Windows and Linux support.
