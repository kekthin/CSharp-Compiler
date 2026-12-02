# C# Compiler | discord: @horrorzor - updater
#
# Update to the newest version (paste into PowerShell):
#   irm https://raw.githubusercontent.com/kekthin/CSharp-Compiler/main/update.ps1 | iex
#
# Reinstall even if you are up to date:
#   $env:HZ_FORCE = 1; irm https://raw.githubusercontent.com/kekthin/CSharp-Compiler/main/update.ps1 | iex

function Update-CSharpCompiler {
    [CmdletBinding()]
    param(
        [switch]$Force,
        [string]$Repo
    )

    $ErrorActionPreference = 'Stop'
    $ProgressPreference = 'SilentlyContinue'
    if (-not $Repo) { $Repo = if ($env:HZ_REPO) { $env:HZ_REPO } else { 'kekthin/CSharp-Compiler' } }
    [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
    $raw = "https://raw.githubusercontent.com/$Repo/main"

    Write-Host ''
    Write-Host '  C# Compiler | discord: @horrorzor' -ForegroundColor Magenta
    Write-Host '  ---------------------------------' -ForegroundColor DarkMagenta

    $installed = $null
    $uninstallKey = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Uninstall\HorrorzorCSharpCompiler'
    if (Test-Path $uninstallKey) { $installed = (Get-ItemProperty $uninstallKey).DisplayVersion }
    if ($installed) { Write-Host "  Installed version: $installed" } else { Write-Host '  Not installed yet - this will install it.' }

    $info = Invoke-RestMethod -UseBasicParsing -Uri "$raw/version.json?nocache=$([DateTime]::UtcNow.Ticks)"
    $latest = $info.version
    Write-Host "  Newest version:    $latest"
    if ($installed -and -not $Force) {
        try {
            if ([version]$installed -ge [version]$latest) {
                Write-Host ''
                Write-Host '  You already have the newest version. (Set $env:HZ_FORCE = 1 to reinstall.)' -ForegroundColor Green
                return
            }
        } catch { }
    }

    $setup = Join-Path $env:TEMP "CSharpCompiler-Setup-$latest.exe"
    # Every version is a GitHub Release with the installer attached: the exact version first, then the newest release,
    # then a copy inside the repo (?t= asks GitHub's cache for a fresh copy).
    $urls = @(
        "https://github.com/$Repo/releases/download/v$latest/CSharpCompiler-Setup.exe",
        "https://github.com/$Repo/releases/latest/download/CSharpCompiler-Setup.exe"
    )
    if ($info.installer -and $info.installer -notmatch '://') { $urls += "$raw/$($info.installer)?t=$([DateTime]::UtcNow.Ticks)" }
    $downloaded = $false
    foreach ($url in $urls) {
        try {
            Write-Host "  Downloading $url ..."
            Invoke-WebRequest -UseBasicParsing -Uri $url -OutFile $setup
            if ($info.sha256) {
                $hash = (Get-FileHash $setup -Algorithm SHA256).Hash
                if ($hash -ne $info.sha256) { throw 'the download is damaged (checksum mismatch)' }
                Write-Host '  Checksum OK.'
            }
            $downloaded = $true
            break
        } catch {
            Remove-Item $setup -Force -ErrorAction SilentlyContinue
            Write-Host "  (failed: $($_.Exception.Message))" -ForegroundColor DarkYellow
        }
    }
    if (-not $downloaded) { throw 'Could not download the installer. Check your internet connection and try again.' }

    Write-Host '  Installing...'
    # Start the installer from the temp folder: it must not be "standing in" the install folder it replaces.
    $process = Start-Process -FilePath $setup -ArgumentList '/silent', '/launch' -WorkingDirectory ([IO.Path]::GetTempPath()) -Wait -PassThru
    if ($process.ExitCode -ne 0) {
        throw "Setup failed (exit code $($process.ExitCode)). See $env:TEMP\HorrorzorCSharpCompiler-setup.log"
    }
    Write-Host ''
    Write-Host '  Done! C# Compiler is up to date and starting.' -ForegroundColor Green
}

Update-CSharpCompiler -Force:([bool]$env:HZ_FORCE)
