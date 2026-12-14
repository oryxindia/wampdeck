# WampDeck 2.0 — Ready-to-record video scripts

Language: Hinglish. Read aloud as written. Three versions: Shorts (60s), Main (5 min), Deep dive (10 min).

Website note: https://wampdeck.com is live, but its displayed hashes were outdated at the time these scripts were written. Use the GitHub link in the description as primary, or update the site first with `docs/website-update.txt`.

---

## SCRIPT 1 — 60 second Short (YouTube Shorts / Reel)

[0:00–0:05] Screen: black -> WampDeck panel
"Windows par PHP development setup karna hai? XAMPP install karo, services configure karo, admin rights lo… ya ek folder kholo aur bas chalao."

[0:05–0:12] Projects tab (demo + mywordpress)
"Ye WampDeck hai. Portable. No Windows service. No permanent admin. Saara stack ek folder me."

[0:12–0:20] PHP card + right-click -> PHP version
"Ek saath PHP 8.3 aur 8.2. Har project apna PHP version pin kar sakta hai."

[0:20–0:28] https://demo.test, lock icon
".test URL, trusted local HTTPS — browser me red warning nahi. .localhost to bina kuch kiye chalta hai."

[0:28–0:38] Tools tab -> Mailpit, Adminer, Terminal
"Terminal, HeidiSQL, Mailpit, Adminer, Redis, Memcached — sab bundled."

[0:38–0:48] Pro menu -> API & Code Studio -> Send Request
"Pro me API Studio: code generator, local API tester, vault token — Postman ki zarurat khatam."

[0:48–0:60] 29 languages + pro\ guarantee + website
"29 languages, Arabic RTL. Pro delete karo to free core waisa hi chal jata hai. WampDeck — portable PHP stack for Windows. Link description me."

---

## SCRIPT 2 — 5 minute Main Video (recommended)

[0:00–0:30] HOOK — XAMPP panel -> WampDeck panel
"Agar aap Windows par PHP develop karte hain, aapne XAMPP ya Laragon use kiya hoga. Lekin har jagah ek problem hoti hai — services, admin rights, ek PHP version, HTTPS setup, aur client ko local site dikhana. Aaj main WampDeck dikata hoon — ek portable PHP stack jo XAMPP ki tarah server, Laragon ki tarah panel, aur usse zyada deta hai. Sab kuch offline, bina login ke."

[0:30–1:15] INSTALL & PORTABILITY — Full Setup -> panel -> tray
"Naya user ko sirf ek setup chahiye — WampDeck Full Setup. Free core aur Pro dono ek saath install. Do exe nahi, do steps nahi. Koi Windows service nahi banti. Roz chalane ke liye admin ki zarurat nahi. Reinstall karein to projects, database, logs safe. Uninstall karein to bhi data aur www nahi mite. WampDeck.exe 17KB launcher hai — console flash nahi, already open ho to purani window front me aa jati hai."

[1:15–2:00] STACK & MULTI-PHP — header cards -> Services -> switch PHP -> Nginx/Apache
"Upar cards me status: PHP workers, web server, MySQL, optional services. PHP 8.3 aur 8.2 dono installed. Stack default badlo ya project ke right-click se us project ko 8.2 pin karo — doosra 8.3 par rahega. Purane WordPress/Laravel projects naye PHP se nahi tootte. Web server bhi Nginx aur Apache ke beech switch hota hai — configs automatically regenerate."

[2:00–2:45] URLS + HTTPS — demo.localhost -> demo.test -> https://demo.test
"Har folder www\ ke andar apne aap virtual host ban jata hai. .localhost bina hosts entry ke chalta hai. .test ke liye WampDeck ek marked hosts block likhta hai — aapke doosre entries safe. HTTPS enable karo, ek Windows dialog accept karo — bas. https://project.test trusted hai. CA sirf current user ke liye."

[2:45–3:30] TERMINAL + TOOLS + CMS — Terminal button -> Tools -> cms install
"Green Terminal button Cmder kholta hai www\ me — PHP, Composer, Git, Node, Python, MySQL sab PATH me. Tools tab me HeidiSQL, Mailpit, Adminer, phpinfo, Notepad++, Cronical, ngrok. 12 CMS recipes: WordPress, Drupal, Joomla, TYPO3, ProcessWire, Concrete, Grav, Winter, Twill, Craft, Statamic, October. Ek command aur admin URL, user, password mil jata hai. Password logs me redact."

[3:30–4:15] DOCTOR + SNAPSHOTS + DEPLOY CHECK
"Doctor command ports, configs, PHP pools, MySQL, database, HTTP, hosts, SSL, supervisor — sab check karta hai. Fail ho to fix command bhi batata hai. CI ke liye --json. Snapshot se pehle ka DB save; restore se pehle purana data auto-backup. Export/Import se poora project doosre PC par. Deploy pre-check upload nahi karta — sirf read-only VPS checklist."

[4:15–5:00] PRO + CLOSING
"Pro offline license se chalta hai — login nahi, server nahi. Health Dashboard, API & Code Studio — code generator, local API tester, vault token, collections. Service Packs me Node 24, PHP 8.5, MariaDB, PostgreSQL, Stripe CLI jaise 16 tools on-demand. Sabse important: pro\ folder delete karo to free core waisa hi chal jata hai. Free kabhi paywall nahi. 29 languages aur Arabic RTL. WampDeck — Windows ke liye portable PHP stack. Website aur GitHub link description me. Like aur subscribe."

---

## SCRIPT 3 — 10 minute Deep Dive (chapter narration)

Use chapters in `docs/video-chapters.txt`. For each chapter, expand the matching section from Script 2 and add these live demos:

- `wampdeck status`, `wampdeck list`, `wampdeck doctor`
- `ssl.cmd -Enable`, `hosts.cmd -Sync`
- `wampdeck cms install wordpress --name blog`
- `wampdeck snapshot blog --label before-upgrade`
- Pro: `wampdeck-pro health`, API Studio -> Send Request -> HTTP 200

Closing line: "Windows-first today; macOS next, Linux last — same core, same pro\ separation."
