$ErrorActionPreference = 'Stop'

[array]$keys = Get-UninstallRegistryKey -SoftwareName 'SuperSample*'

if ($keys.Count -eq 0) {
  Write-Warning "SuperSample is not listed in Apps & features, so there is nothing to uninstall."
  return
}

if ($keys.Count -gt 1) {
  Write-Warning "Found $($keys.Count) SuperSample entries in Apps & features; uninstall the extra ones from Settings."
  $keys | ForEach-Object { Write-Warning "- $($_.DisplayName)" }
  return
}

Uninstall-ChocolateyPackage -PackageName $env:ChocolateyPackageName `
  -FileType 'exe' `
  -SilentArgs '/VERYSILENT /SUPPRESSMSGBOXES /NORESTART' `
  -File ($keys[0].UninstallString -replace '"', '')
