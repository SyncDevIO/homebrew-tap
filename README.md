# SuperSample packages

Package definitions for [SuperSample](https://supersampleapp.com/), a tray app that previews the audio file selected in Finder or Explorer when you press Space.

## Install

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

## Contents

| Path | What it is |
|---|---|
| `Casks/supersample.rb` | The Homebrew cask |
| `chocolatey/supersample/` | The Chocolatey package published to community.chocolatey.org |
| `winget/` | The manifests submitted to [microsoft/winget-pkgs](https://github.com/microsoft/winget-pkgs) |
| `scripts/bump-version.sh` | Points all of the above at a new release |

Every release updates these files automatically. Installers are served from `downloads.supersample.dev`, one folder per version, and a file is never replaced once published.
