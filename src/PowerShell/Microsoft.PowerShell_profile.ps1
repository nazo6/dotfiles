# --- mise (activate early so env/PATH are available to the rest of the profile) ---
if (Get-Command mise -ErrorAction SilentlyContinue) {
    Invoke-Expression (& mise activate pwsh | Out-String)
}

# --- PSReadLine & History Settings ---
if (Get-Module -ListAvailable -Name PSReadLine) {
    Import-Module PSReadLine
    Set-PSReadLineOption -HistorySaveStyle SaveIncrementally
    Set-PSReadLineOption -MaximumHistoryCount 10000
    Set-PSReadLineOption -HistoryNoDuplicates
    Set-PSReadLineKeyHandler -Key Tab -Function MenuComplete

    # Autosuggestions (prediction) if supported by terminal
    try {
        Set-PSReadLineOption -PredictionSource History -ErrorAction SilentlyContinue
        Set-PSReadLineOption -PredictionViewStyle InlineView -ErrorAction SilentlyContinue
    } catch {}
}

# --- Aliases ---
Set-Alias n nvim -ErrorAction SilentlyContinue
Set-Alias lg lazygit -ErrorAction SilentlyContinue

if (Get-Command eza -ErrorAction SilentlyContinue) {
    Remove-Item Alias:ls -ErrorAction SilentlyContinue
    Set-Alias ls eza
    function ll { eza -la @args }
} else {
    function ll { Get-ChildItem -Force @args }
}

function reload {
    . $PROFILE
    Write-Host "PowerShell profile reloaded." -ForegroundColor Green
}

# --- dotfiles helper ---
function dot {
    $script = Join-Path $HOME '.config\shell\dot.mjs'
    if ($args.Count -eq 0 -or $args[0] -eq 'cd') {
        $dir = & node $script path
        if ($LASTEXITCODE -eq 0 -and $dir) {
            Set-Location $dir
        }
    } else {
        & node $script @args
    }
}

# --- ghq + fzf (gs function) ---
function gs {
    if ($args.Count -gt 0) {
        ghq @args
        return
    }

    $script = Join-Path $HOME '.config\shell\gs.mjs'
    $dir = & node $script
    if ($LASTEXITCODE -eq 0 -and -not [string]::IsNullOrWhiteSpace($dir)) {
        Set-Location $dir
    }
}

# --- External Tools Integrations ---
# Starship prompt
if (Get-Command starship -ErrorAction SilentlyContinue) {
    Invoke-Expression (& starship init powershell | Out-String)
}

# zoxide
if (Get-Command zoxide -ErrorAction SilentlyContinue) {
    Invoke-Expression (& zoxide init powershell | Out-String)
}

# atuin (if installed)
if (Get-Command atuin -ErrorAction SilentlyContinue) {
    Invoke-Expression (& atuin init powershell | Out-String)
}

