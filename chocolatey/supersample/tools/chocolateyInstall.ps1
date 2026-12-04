$ErrorActionPreference = 'Stop'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'exe'
  url64bit       = 'https://downloads.supersample.dev/1.0.4/SuperSample-1-0-4-Windows.exe'
  checksum64     = '44905957fbadcf5542884921aa9d6179199e17e625ded7276a1aef4f34a48752'
  checksumType64 = 'sha256'
  silentArgs     = '/VERYSILENT /SUPPRESSMSGBOXES /NORESTART /SP-'
  validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
