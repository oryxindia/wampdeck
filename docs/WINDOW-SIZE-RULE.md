# Permanent window-size rule

DO NOT CHANGE WITHOUT OWNER APPROVAL.

Every top-level WampDeck window must be exactly the same client size as the
main panel: **940 x 668** (outer window 956 x 707 with the standard title bar
and border). No window may be bigger or smaller than the main window.

The single source of truth is `lib/ui-size.ps1`:

- `Get-WampDeckMainSize` returns the canonical size.
- `Set-WampDeckFormSize -Form $form` applies it.

Rules for future work:

1. Never set `Size` or `ClientSize` directly on a new form. Always call
   `Set-WampDeckFormSize -Form $form` after creating it.
2. Do not add `MinimumSize` or `MaximumSize` constraints; they change the client
   area and break the equality.
3. Do not enlarge a window to fit a table. Make the content fit the canonical
   size (smaller fonts, tighter columns, scrolling) instead.
4. Apply the rule to the main panel, Pro feature windows, the Pro hub, the Pro
   GUI and the first-run language picker.
5. After adding any new window, verify with `GetWindowRect` that its outer size
   matches the main panel exactly (956 x 707 at 100% scaling).

`wampdeck-pro-windows.ps1` applies the rule inside `New-ProWindow`, so all Pro
windows inherit it automatically.
