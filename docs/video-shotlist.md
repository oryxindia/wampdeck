# WampDeck video — exact shot list

Record each row as a separate clip. Keep browser tabs closed except the one being shown. Hide notifications. Do NOT show licence serial, machine-id, .lic contents, owner keys, or any token.

| # | Clip | On-screen action | Narration section (video-scripts.md) |
|---|---|---|---|
| 1 | Hook | XAMPP control panel (optional) -> WampDeck panel | Script 2 [0:00-0:30] |
| 2 | Install | WampDeck-Full-Setup.exe run -> panel opens (or show already installed) | Script 2 [0:30-1:15] |
| 3 | Portability | Explorer: C:\WampDeck folder; tray icon right-click menu | Script 2 [0:30-1:15] |
| 4 | Multi-PHP | Header card; project right-click -> PHP version 8.2; pinned * marker | Script 2 [1:15-2:00] |
| 5 | Web server | Stack menu -> switch Nginx/Apache | Script 2 [1:15-2:00] |
| 6 | URLs | Browser: demo.localhost -> demo.test | Script 2 [2:00-2:45] |
| 7 | HTTPS | https://demo.test, zoom on lock icon | Script 2 [2:00-2:45] |
| 8 | Terminal | Green Terminal button -> Cmder with PATH tools | Script 2 [2:45-3:30] |
| 9 | Tools | Tools tab -> Mailpit inbox, Adminer, phpinfo | Script 2 [2:45-3:30] |
| 10 | CMS | wampdeck cms install wordpress --name blog (or panel Install CMS) | Script 2 [2:45-3:30] |
| 11 | Doctor | wampdeck doctor output; show one failed check + fix command if available | Script 2 [3:30-4:15] |
| 12 | Snapshot | wampdeck snapshot blog --label before-upgrade | Script 2 [3:30-4:15] |
| 13 | Deploy check | wampdeck deploy blog -> read-only checklist | Script 2 [3:30-4:15] |
| 14 | Pro menu | Pro dropdown (starts at Health Dashboard, no More Pro Tools) | Script 2 [4:15-5:00] |
| 15 | API Studio | Select project -> Generate -> API Tester -> Send Request -> HTTP 200 | Script 2 [4:15-5:00] |
| 16 | Health + Packs | Health Dashboard grid; Service Packs list (sorted alphabetically) | Script 2 [4:15-5:00] |
| 17 | Languages | Settings -> Language -> Arabic/RTL (optional 20s clip) | Script 1 [0:48-1:00] |
| 18 | Closing | GitHub repo page + website (after hashes updated) | Script 2 [4:15-5:00] |

## Recording setup
- OBS Studio, 1920x1080, 30 fps, mic test 10s.
- Captions in Hindi/English. Background music low.
- Use docs/screenshots/*.png as B-roll if a live step fails.

## Do NOT show on camera
- pro\license.dat contents, serial, machine-id
- owner\keys\private.xml
- Env vars or tokens (WAMPDECK_LICENSE_PRIVATE_KEY, cloudflare/ngrok tokens)
- Real client emails/projects (use demo/mywordpress)
