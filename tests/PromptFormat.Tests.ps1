$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '../scripts/PromptFormat.ps1')

$fixtures = Join-Path $PSScriptRoot 'fixtures'
$newProject = Get-Content -LiteralPath (Join-Path $fixtures 'yeni-proje.md') -Encoding utf8 -Raw
$existingProject = Get-Content -LiteralPath (Join-Path $fixtures 'mevcut-depo.md') -Encoding utf8 -Raw
$anewNew = Get-Content -LiteralPath (Join-Path $fixtures 'anew-yeni-proje.md') -Encoding utf8 -Raw
$anewExisting = Get-Content -LiteralPath (Join-Path $fixtures 'anew-mevcut-depo.md') -Encoding utf8 -Raw
$reordered = $newProject -replace '(?ms)^(## Başlangıç.*?)(## Dosya planı.*?)^(?=## İş akışı)', '$2$1'
$misplacedAttachment = ($anewNew -replace '(?m)^- Zorunlu ek: ANEW\r?\n', '').Replace('## Dosya planı', "## Dosya planı`n`n- Zorunlu ek: ANEW")
$missingRole = $anewExisting -replace '(?m)^\| QA / Tester \|[^\r\n]+\r?\n', ''
$missingHandoff = $anewExisting.Replace('Kanıt ve sonuç → Kullanıcı', '')
$missingEvidence = $anewNew.Replace("İlk spec’in kabul örneği ve sonradan eklenecek otomatik test", '')
$dashEvidence = $anewNew -replace '(?m)\| Bekliyor \| [^\r\n|]+ \|(?=\r?$)', '| Geçti | - |'
$dashFailureEvidence = $dashEvidence.Replace('| Geçti | - |', '| Kaldı | — |')
$inlineDashEvidence = $dashEvidence.Replace('| Geçti | - |', '| Geçti | `-` |')
$testCases = @(
    @{ Name = 'Yeni fikir'; Text = $newProject; Expected = '' }
    @{ Name = 'Mevcut depo'; Text = $existingProject; Expected = '' }
    @{ Name = 'CRLF satır sonu'; Text = ($newProject -replace '\r?\n', "`r`n"); Expected = '' }
    @{ Name = 'Bölüm eksik'; Text = $newProject.Replace('## Doğrulama', '### Doğrulama'); Expected = 'Altı bölüm' }
    @{ Name = 'Bölüm tekrarı'; Text = $existingProject + "`n## Dosya planı`nTekrar"; Expected = 'Altı bölüm' }
    @{ Name = 'Bölüm sırası'; Text = $reordered; Expected = 'Altı bölüm' }
    @{ Name = 'Bölüm boş'; Text = ($newProject -replace '(?s)(## Dosya planı).*?(## İş akışı)', "`$1`n`n`$2"); Expected = 'Bölüm boş: Dosya planı' }
    @{ Name = 'İlk eylem eksik'; Text = $existingProject.Replace('İlk adımım', 'Sonuç'); Expected = 'Son satır' }
    @{ Name = 'ANEW yeni proje'; Text = $anewNew; Anew = $true; Expected = '' }
    @{ Name = 'ANEW mevcut depo / CRLF'; Text = ($anewExisting -replace '\r?\n', "`r`n"); Anew = $true; Expected = '' }
    @{ Name = 'ANEW ek eksik'; Text = $anewNew.Replace('- Zorunlu ek: ANEW', '- Ek: ANEW'); Anew = $true; Expected = 'ANEW eki' }
    @{ Name = 'ANEW ek yanlış bölümde'; Text = $misplacedAttachment; Anew = $true; Expected = 'ANEW eki' }
    @{ Name = 'ANEW QA rolü eksik'; Text = $missingRole; Anew = $true; Expected = 'Rol ve devir' }
    @{ Name = 'ANEW devir boş'; Text = $missingHandoff; Anew = $true; Expected = 'Rol ve devir' }
    @{ Name = 'ANEW kanıt boş'; Text = $missingEvidence; Anew = $true; Expected = 'Ölçüt ve kanıt' }
    @{ Name = 'ANEW gözlenen başarılı sonuçta tire kanıtı'; Text = $dashEvidence; Anew = $true; Expected = 'Ölçüt ve kanıt' }
    @{ Name = 'ANEW gözlenen başarısız sonuçta tire kanıtı'; Text = $dashFailureEvidence; Anew = $true; Expected = 'Ölçüt ve kanıt' }
    @{ Name = 'ANEW satır içi kodda tire kanıtı'; Text = $inlineDashEvidence; Anew = $true; Expected = 'Ölçüt ve kanıt' }
    @{ Name = 'ANEW sonuç durumu geçersiz'; Text = $anewNew.Replace('| Bekliyor |', '| Varsayıldı |'); Anew = $true; Expected = 'Ölçüt ve kanıt' }
)

foreach ($testCase in $testCases) {
    $problems = @(Get-PromptFormatProblems -Text $testCase.Text -Anew:([bool]$testCase.Anew))
    if (-not $testCase.Expected) {
        if ($problems.Count) {
            throw "$($testCase.Name) geçmeliydi: $($problems -join '; ')"
        }
    } elseif ($problems.Count -ne 1 -or -not $problems[0].StartsWith($testCase.Expected)) {
        throw "$($testCase.Name) beklenen hatayı vermedi: $($problems -join '; ')"
    }
    Write-Output "GEÇTİ: $($testCase.Name)"
}
