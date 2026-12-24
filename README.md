# tools
A modular collection of Termux Bash tools, multi-language OCR utilities (`eng+ukr+rus`), alias managers, and add-ons.

## Structure
* `addons/` — Core scripts, Termux:Widget backups, and custom project suites ([View Addons](https://github.com))
  * `addons-manager.sh` — Scaffold new mini-scripts (`sh`, `py`, `pl`, `js`), full project suites, Termux:Widget buttons, fetch remote URLs, and push to GitHub.
  * `bash-aliases.sh` — Master `aliases` CLI with wildcard/regex search, GitHub `.bash_aliases` search, safe comment-out removal, and auto-updating cheatsheet.
  * `git-sync.sh` — Automated pull/commit/push sync script.
* `CHEATSHEET.md` — Auto-generated reference of active aliases and functions.
