# Optional code signing and checksums

WampDeck builds unsigned by default and still works. Signing is opt-in through
environment variables, so no certificate, thumbprint or password is stored in
the repository.

## One-command release build

```powershell
powershell -File scripts\build-installer.ps1
```

This compiles `installer\WampDeck.iss`, calls the optional signing hook, then
writes `dist\SHA256SUMS.txt`. The Pro equivalent is
`scripts\build-pro-installer.ps1` followed by `scripts\build-pro.ps1`; both
write to `dist\SHA256SUMS.txt`.

## Enable signing

Use a certificate in `CurrentUser\My` (recommended for EV hardware tokens):

```powershell
$env:WAMPDECK_SIGN_THUMBPRINT = '<certificate SHA1 thumbprint>'
```

Or use a PFX file:

```powershell
$env:WAMPDECK_SIGN_PFX = 'C:\secure\wampdeck.pfx'
$env:WAMPDECK_SIGN_PFX_PASS = '<password>'
```

Optional overrides:

```powershell
$env:WAMPDECK_SIGN_TOOL = 'C:\Program Files (x86)\Windows Kits\10\bin\10.0.22621.0\x64\signtool.exe'
$env:WAMPDECK_SIGN_TIMESTAMP = 'http://timestamp.digicert.com'
```

Then run the build script. If no signing variable is set, the hook prints
`Signing skipped` and exits successfully. The password is never printed and is
only passed to `signtool` for the duration of the call.

After a successful sign the script verifies the result with
`Get-AuthenticodeSignature` and fails the build if the status is not `Valid`.

## Verify a release

```powershell
Get-AuthenticodeSignature .\dist\WampDeck-Setup.exe | Select-Object Status, SignerCertificate
certutil -hashfile .\dist\WampDeck-Setup.exe SHA256
Get-Content .\dist\SHA256SUMS.txt
```
