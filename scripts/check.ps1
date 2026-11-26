#requires -Version 7.0
param(
    [switch]$Hizli,
    [string]$PromptPath,
    [switch]$Anew
)

$ErrorActionPreference = 'Stop'
if ($Anew -and -not $PromptPath) {
    throw 'ANEW profili için -PromptPath ile denetlenecek promptu belirt.'
}

$root = Split-Path -Parent $PSScriptRoot
. (Join-Path $PSScriptRoot 'PromptFormat.ps1')
$skillSettings = '.agents/skills/kurulum-promptu/agents/openai.yaml'

$required = @(
    'AGENTS.md'
    'README.md'
    'docs/PROJE.md'
    'docs/ROLLER.md'
    'docs/KALITE.md'
    'docs/REFERANS-ANALIZI.md'
    'workflows/PROMPT.md'
    'workflows/KURTARMA.md'
    'prompts/ust-prompt.md'
    'prompts/kurulum.md'
    'prompts/ornekler.md'
    'specs/README.md'
    '.agents/skills/kurulum-promptu/SKILL.md'
    $skillSettings
    '.codex/agents/proje-analisti.toml'
    '.codex/agents/prompt-yazari.toml'
    '.codex/agents/bagimsiz-incelemeci.toml'
    '.codex/agents/dogrulayici.toml'
    '.github/workflows/check.yml'
    'tests/PromptFormat.Tests.ps1'
    'tests/DAVRANIS.md'
)

foreach ($path in $required) {
    if (-not (Test-Path -LiteralPath (Join-Path $root $path) -PathType Leaf)) {
        throw "Gerekli dosya eksik: $path"
    }
}

$markdown = $required | Where-Object { $_.EndsWith('.md') }
foreach ($path in $markdown) {
    $file = Join-Path $root $path
    $content = Get-Content -LiteralPath $file -Raw -Encoding utf8
    foreach ($match in [regex]::Matches($content, '\]\((?<link>[^\s)]+)\)')) {
        $link = $match.Groups['link'].Value
        if ($link -match '^(?:[a-z][a-z0-9+.-]*:|#)') {
            continue
        }
        $relative = ($link -split '#', 2)[0]
        $destination = Join-Path (Split-Path -Parent $file) ([Uri]::UnescapeDataString($relative))
        if (-not (Test-Path -LiteralPath $destination)) {
            throw "${path}: bağlantı bulunamadı: $link"
        }
    }
}
if ((Get-Content -LiteralPath (Join-Path $root 'AGENTS.md')).Count -gt 40) {
    throw 'AGENTS.md giriş dosyası 40 satırı aşıyor.'
}
if (-not (Select-String -LiteralPath (Join-Path $root $skillSettings) -Pattern '^\s+allow_implicit_invocation: false\s*$' -Quiet)) {
    throw 'Kurulum becerisi açık çağrıyla çalışmalıdır.'
}
foreach ($path in $required | Where-Object { $_.EndsWith('.toml') }) {
    if (-not (Select-String -LiteralPath (Join-Path $root $path) -Pattern '^sandbox_mode = "read-only"\s*$' -Quiet)) {
        throw "Ajan salt okuma modunda olmalıdır: $path"
    }
}
Write-Output 'GEÇTİ: giriş dosyaları, belge bağlantıları ve Codex rol ayarları.'

if (-not $Hizli) {
    & (Join-Path $root 'tests/PromptFormat.Tests.ps1')
}
if ($PromptPath) {
    $prompt = Get-Content -LiteralPath $PromptPath -Raw -Encoding utf8
    $problems = @(Get-PromptFormatProblems -Text $prompt -Anew:$Anew)
    if ($problems.Count) {
        throw ($problems -join [Environment]::NewLine)
    }
    if ($Anew) {
        Write-Output 'GEÇTİ: verilen promptun ANEW biçimi.'
    } else {
        Write-Output 'GEÇTİ: verilen promptun biçimi.'
    }
}

if ($Hizli) {
    Write-Output 'KONTROL BAŞARILI (hızlı)'
} else {
    Write-Output 'KONTROL BAŞARILI (tam)'
}
