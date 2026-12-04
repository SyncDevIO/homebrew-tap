# Sync Audio packages

Homebrew, Chocolatey and winget package definitions for Sync Audio apps.

## SuperSample

[SuperSample](https://supersampleapp.com/) is a tray app that previews the audio file selected in Finder or Explorer when you press Space.

macOS, with [Homebrew](https://brew.sh/):

```sh
brew install --cask syncdevio/tap/supersample
```

Windows, with winget:

```powershell
winget install SyncAudio.SuperSample
```

Windows, with [Chocolatey](https://chocolatey.org/):

```powershell
choco install supersample
```

Installers can also be downloaded from [supersampleapp.com](https://supersampleapp.com/).

## Layout

Each app has one file or folder per package manager:

| Path | What it is |
|---|---|
| `Casks/<app>.rb` | The Homebrew cask |
| `chocolatey/<app>/` | The Chocolatey package published to community.chocolatey.org |
| `winget/<PackageIdentifier>/` | The manifests submitted to [microsoft/winget-pkgs](https://github.com/microsoft/winget-pkgs) |
| `scripts/bump-<app>.sh` | Points that app's packages at a new release |

Every release updates these files automatically. A published installer is never replaced: each version has its own download URL.
