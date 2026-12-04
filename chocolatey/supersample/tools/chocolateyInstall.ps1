$ErrorActionPreference = 'Stop'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'exe'
  url64bit       = 'https://downloads.supersample.dev/1.0.3/SuperSample-1-0-3-Windows.exe'
  checksum64     = '3818f807387abf89a5d8d23713f8c221f66b6983209301aa074c61b0cd785648'
  checksumType64 = 'sha256'
  silentArgs     = '/VERYSILENT /SUPPRESSMSGBOXES /NORESTART /SP-'
  validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
