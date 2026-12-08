$ErrorActionPreference = 'Stop'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'exe'
  url64bit       = 'https://downloads.supersample.dev/1.0.5/SuperSample-1-0-5-Windows.exe'
  checksum64     = '74aaaae4fa097f40147c45fe3f3d5b8202a8bf9ed2909a0eba119cc8c9538b6b'
  checksumType64 = 'sha256'
  silentArgs     = '/VERYSILENT /SUPPRESSMSGBOXES /NORESTART /SP-'
  validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
