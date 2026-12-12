# Security Policy

## Supported versions

| Version | Supported |
|---|---|
| 2.0.x | Yes |
| < 2.0.0 | No |

## Reporting a vulnerability

Please report security issues privately by email to **support@wampdeck.com**.
Do not open a public issue for a suspected vulnerability. We aim to acknowledge
reports within a few business days and to publish a fix in a follow-up release.

Please include the WampDeck version, your Windows version, the steps to
reproduce, and the impact you observed.

## Security model notes

- WampDeck is a **local development stack**. Its services (nginx/Apache,
  MySQL, PHP FastCGI, Mailpit, Redis, Memcached) bind to `127.0.0.1` by
  default and are not meant to be exposed to a network.
- The panel and Pro tools are **100% offline**: no account, no login, no
  telemetry. The optional Share Preview tunnel is off by default and only
  starts when a user explicitly starts it.
- Installer packages never contain private keys, certificates or licence
  files. HTTPS is created locally per machine; private CA keys stay on the
  user's PC and are never redistributed.
- Optional add-on packs are downloaded directly from the vendor and their
  SHA-256 hash is verified on first install and pinned afterwards.
