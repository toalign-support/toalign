$ErrorActionPreference = 'Stop'
$server = '154.194.251.127'
$serverKey = 'QHOIcbAMTjWBecqXwsdwEpG7ucfJbbjjEODSQ0WVQME='

if (Test-Path -LiteralPath (Join-Path $PSScriptRoot 'ToAlign-A.exe')) {
    $appName = 'ToAlign-A'
} elseif (Test-Path -LiteralPath (Join-Path $PSScriptRoot 'ToAlign-B.exe')) {
    $appName = 'ToAlign-B'
} else {
    Write-Host 'ToAlign executable not found. Keep the extracted folder structure intact.'
    exit 1
}

if (Get-Process | Where-Object { $_.ProcessName -eq $appName }) {
    Write-Host "$appName is running. Exit it completely (including the tray icon), then run this script again."
    exit 2
}

$configDir = Join-Path $env:APPDATA "$appName\config"
$configPath = Join-Path $configDir "${appName}2.toml"
$desired = [ordered]@{
    'custom-rendezvous-server' = $server
    'relay-server'             = $server
    'key'                      = $serverKey
    'hide-help-cards'          = 'Y'
}
New-Item -ItemType Directory -Force -Path $configDir | Out-Null

if (-not (Test-Path -LiteralPath $configPath)) {
    $content = @(
        "rendezvous_server = '${server}:21116'"
        'nat_type = 1'
        'serial = 0'
        "unlock_pin = ''"
        ''
        '[options]'
        "custom-rendezvous-server = '$server'"
        "relay-server = '$server'"
        "key = '$serverKey'"
        "hide-help-cards = 'Y'"
    )
    [IO.File]::WriteAllLines($configPath, $content, [Text.UTF8Encoding]::new($false))
} else {
    $lines = [Collections.Generic.List[string]]::new()
    foreach ($line in [IO.File]::ReadAllLines($configPath)) { $lines.Add($line) }
    $seen = @{}
    for ($i = 0; $i -lt $lines.Count; $i++) {
        $trim = $lines[$i].Trim()
        foreach ($k in @($desired.Keys)) {
            if ($trim -match ('^' + [regex]::Escape($k) + '\s*=')) {
                $lines[$i] = "$k = '$($desired[$k])'"
                $seen[$k] = $true
                break
            }
        }
    }
    $insertAt = $lines.IndexOf('[options]')
    if ($insertAt -lt 0) {
        $lines.Add('')
        $lines.Add('[options]')
        $insertAt = $lines.Count - 1
    }
    foreach ($k in $desired.Keys) {
        if (-not $seen.ContainsKey($k)) {
            $insertAt++
            $lines.Insert($insertAt, "$k = '$($desired[$k])'")
        }
    }
    [IO.File]::WriteAllLines($configPath, $lines, [Text.UTF8Encoding]::new($false))
}

if ($appName -eq 'ToAlign-B') {
    $localPath = Join-Path $configDir "${appName}_local.toml"
    if (-not (Test-Path -LiteralPath $localPath)) {
        [IO.File]::WriteAllLines($localPath, @('[options]', "lang = 'en'"), [Text.UTF8Encoding]::new($false))
    } else {
        $lines = [Collections.Generic.List[string]]::new()
        foreach ($line in [IO.File]::ReadAllLines($localPath)) { $lines.Add($line) }
        $optStart = -1
        $optEnd = $lines.Count
        for ($i = 0; $i -lt $lines.Count; $i++) {
            $trim = $lines[$i].Trim()
            if ($trim -eq '[options]') {
                $optStart = $i
                for ($j = $i + 1; $j -lt $lines.Count; $j++) {
                    if ($lines[$j].Trim().StartsWith('[')) { $optEnd = $j; break }
                }
                break
            }
        }
        if ($optStart -lt 0) {
            $lines.Add('')
            $lines.Add('[options]')
            $optStart = $lines.Count - 1
            $optEnd = $lines.Count
        }
        $seenLang = $false
        for ($i = $optStart + 1; $i -lt $optEnd; $i++) {
            if ($lines[$i].Trim() -match '^lang\s*=') {
                $lines[$i] = "lang = 'en'"
                $seenLang = $true
                break
            }
        }
        if (-not $seenLang) { $lines.Insert($optEnd, "lang = 'en'") }
        [IO.File]::WriteAllLines($localPath, $lines, [Text.UTF8Encoding]::new($false))
    }
}

Write-Host "Server address and public key have been written for $appName to:"
Write-Host $configPath
Write-Host 'You can now start the application. Keep the executable filename unchanged.'
