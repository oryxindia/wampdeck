# Changelog

All notable changes to the public WampDeck free core are documented here.

## 2.0.0 - 2026-11-23

- First stable public release for Windows 10 22H2+ and Windows 11 x64.
- Portable folder layout with no Windows services and no permanent admin rights for daily use.
- PHP 8.3.30 and 8.2.12 side-by-side with per-project version pinning; Nginx or Apache.
- MySQL 8.4.3, Mailpit, Redis and Memcached with optional startup.
- Automatic virtual hosts for every folder in `www\`, `.localhost` URLs and a managed `.test` hosts block.
- Local trusted HTTPS (`*.test`, `*.localhost`, `localhost`, `127.0.0.1`, `::1`).
- Native panel with Projects, Services, Tools and PHP Framework tabs, tray icon and bundled terminal.
- 12 one-click CMS recipes and 29 interface languages including Arabic RTL.
- CLI: `wampdeck status|list|start|stop|restart|new|cms|doctor|snapshot|export|import|deploy|hosts`.
- Background status polling with `logs\ui-watchdog.log`; no blocking I/O on the UI thread.
- GitHub About, topics, release notes and SHA-256 checksums aligned with the published artefacts.

## 1.x (pre-release)

- Internal beta builds, framework installer prototypes and Laragon-style panel experiments. Not published as stable.
