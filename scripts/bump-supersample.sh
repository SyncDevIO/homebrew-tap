#!/usr/bin/env bash
set -euo pipefail

if [[ $# -lt 3 ]]; then
  echo "usage: $0 <version> <windows-sha256> <macos-sha256> [release-date YYYY-MM-DD]" >&2
  exit 2
fi

version=$1
windows_sha=$(printf '%s' "$2" | tr 'A-F' 'a-f')
macos_sha=$(printf '%s' "$3" | tr 'A-F' 'a-f')
release_date=${4:-$(date -u +%Y-%m-%d)}

[[ $version =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]] || { echo "version must be X.Y.Z, got '$version'" >&2; exit 2; }
for sha in "$windows_sha" "$macos_sha"; do
  [[ $sha =~ ^[0-9a-f]{64}$ ]] || { echo "not a SHA-256: '$sha'" >&2; exit 2; }
done
[[ $release_date =~ ^[0-9]{4}-[0-9]{2}-[0-9]{2}$ ]] || { echo "release date must be YYYY-MM-DD, got '$release_date'" >&2; exit 2; }

dashed=${version//./-}
windows_url="https://downloads.supersample.dev/$version/SuperSample-$dashed-Windows.exe"
windows_sha_upper=$(printf '%s' "$windows_sha" | tr 'a-f' 'A-F')
root=$(cd "$(dirname "$0")/.." && pwd)

export version windows_sha macos_sha release_date windows_url windows_sha_upper

perl -pi -e '
  s/^(\s*version\s+)"[^"]*"/$1"$ENV{version}"/;
  s/^(\s*sha256\s+)"[^"]*"/$1"$ENV{macos_sha}"/;
' "$root/Casks/supersample.rb"

perl -pi -e 's|<version>[^<]*</version>|<version>$ENV{version}</version>|' \
  "$root/chocolatey/supersample/supersample.nuspec"

perl -pi -e '
  s|^(\s*url64bit\s*=\s*)\x27[^\x27]*\x27|$1\x27$ENV{windows_url}\x27|;
  s|^(\s*checksum64\s*=\s*)\x27[^\x27]*\x27|$1\x27$ENV{windows_sha}\x27|;
' "$root/chocolatey/supersample/tools/chocolateyInstall.ps1"

perl -pi -e 's/^PackageVersion: .*/PackageVersion: $ENV{version}/' "$root"/winget/SyncAudio.SuperSample/*.yaml
perl -pi -e '
  s/^ReleaseDate: .*/ReleaseDate: $ENV{release_date}/;
  s|^(\s*InstallerUrl: ).*|$1$ENV{windows_url}|;
  s/^(\s*InstallerSha256: ).*/$1$ENV{windows_sha_upper}/;
' "$root/winget/SyncAudio.SuperSample/SyncAudio.SuperSample.installer.yaml"

for expected in \
  "Casks/supersample.rb:version \"$version\"" \
  "Casks/supersample.rb:sha256 \"$macos_sha\"" \
  "chocolatey/supersample/supersample.nuspec:<version>$version</version>" \
  "chocolatey/supersample/tools/chocolateyInstall.ps1:$windows_url" \
  "chocolatey/supersample/tools/chocolateyInstall.ps1:$windows_sha" \
  "winget/SyncAudio.SuperSample/SyncAudio.SuperSample.yaml:PackageVersion: $version" \
  "winget/SyncAudio.SuperSample/SyncAudio.SuperSample.locale.en-US.yaml:PackageVersion: $version" \
  "winget/SyncAudio.SuperSample/SyncAudio.SuperSample.installer.yaml:InstallerUrl: $windows_url" \
  "winget/SyncAudio.SuperSample/SyncAudio.SuperSample.installer.yaml:InstallerSha256: $windows_sha_upper"; do
  file=${expected%%:*}
  grep -qF -- "${expected#*:}" "$root/$file" || { echo "$file was not updated to ${expected#*:}" >&2; exit 1; }
done

echo "Packages now point at SuperSample $version"
