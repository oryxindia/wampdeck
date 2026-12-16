# Contributing to WampDeck

Thanks for helping improve the free, portable PHP development stack for Windows.

## Ground rules

- The free core stays 100% free, offline and usable without an account.
- Pro code, licences, keys and binaries are **not** accepted here; Pro is a separate private add-on.
- Do not commit binaries, generated configs, database data, logs, personal projects or secrets.

## Development setup

1. Fork the repo and clone your fork.
2. Run `setup.cmd` once on a Windows 10 22H2+ / Windows 11 x64 machine to validate the bundled tools and write configs.
3. Start the stack with `start.cmd`, then open `WampDeck.exe` or run `panel.ps1` directly for errors.
4. Make a small, focused change. Keep the permanent window-size rule (940 x 668 client area) for every panel/dialog.

## Before opening a pull request

- `wampdeck doctor` passes.
- Test the exact flow you changed in the panel and, where relevant, from the CLI.
- No UI-thread blocking work in timers or button handlers (status polling happens in the background runspace).
- Screenshots for PRs go in `docs/screenshots/` only if they are intentional public documentation.

## Reporting problems

Use the bug report template and include `wampdeck doctor` output. Remove passwords, tokens, machine ids and client project names before attaching logs.

## Licence

Source is publicly visible under a proprietary, source-available licence; all rights remain with Oryx India. Contributing does not change that licence.
