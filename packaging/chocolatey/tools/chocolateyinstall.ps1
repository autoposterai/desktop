$ErrorActionPreference = 'Stop'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'msi'
  url64bit       = 'https://github.com/autoposterai/desktop/releases/download/v1.0.1/AutoPosterAI_1.0.1_x64_en-US.msi'
  checksum64     = '2463e49fdfd466dd42c1a2cc6c211a03c0c893493f5f154f09f2837ade2ac49c'
  checksumType64 = 'sha256'
  softwareName   = 'Auto Poster AI*'
  silentArgs     = '/qn /norestart'
  validExitCodes = @(0, 3010, 1641)
}

Install-ChocolateyPackage @packageArgs
