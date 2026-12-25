# Passcraft Desktop

> The first version is not out yet: the commands below work once it is.
> Die erste Version ist noch nicht erschienen, die Befehle funktionieren erst danach.

Post-quantum password manager for the Mac. It keeps your data on this Mac, in your own iCloud or on
your own server, always encrypted.

```sh
brew tap philipparndt/passcraft
brew trust philipparndt/passcraft
brew install --cask passcraft
```

- **Update:** `brew upgrade --cask passcraft`
- **Uninstall:** `brew uninstall --cask passcraft`. Your vault stays on the Mac, also with `--zap`.
- **Requires** macOS 26 or newer on Apple silicon.
- **Without Homebrew:** download the disk image from the
  [releases](https://github.com/philipparndt/homebrew-passcraft/releases/latest). It is signed with a
  Developer ID and notarized by Apple.

[Guide, help and privacy (German)](https://github.com/philipparndt/passcraft-info)

## Deutsch

Passwortmanager mit Post-Quanten-Verschlüsselung für den Mac. Deine Daten liegen auf diesem Mac, in
deinem eigenen iCloud oder auf deinem eigenen Server, immer verschlüsselt.

Installieren und aktualisieren wie oben. Beim Deinstallieren bleibt dein Tresor auf dem Mac, auch mit
`--zap`. Vorausgesetzt werden macOS 26 oder neuer und ein Mac mit Apple-Chip.
