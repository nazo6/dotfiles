$env:PATH = "$HOME\.local\bin;$HOME\.local\share\bob\nvim-bin;$HOME\.cargo\bin;" + $env:PATH
$env:EDITOR = 'nvim'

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

# --- ghq + fzf (gs function) ---
if ((Get-Command ghq -ErrorAction SilentlyContinue) -and (Get-Command fzf -ErrorAction SilentlyContinue)) {
    function gs {
        if ($args.Count -eq 0) {
            $repoPath = ghq list | fzf --height 40% --reverse
            if (-not [string]::IsNullOrWhiteSpace($repoPath)) {
                $ghqRoot = ghq root
                Set-Location (Join-Path $ghqRoot $repoPath)
            }
        } else {
            ghq @args
        }
    }
}

# --- External Tools Integrations ---
# mise
if (Get-Command mise -ErrorAction SilentlyContinue) {
    Invoke-Expression (& mise activate pwsh | Out-String)
}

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

