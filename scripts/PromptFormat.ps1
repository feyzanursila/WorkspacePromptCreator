function Get-PromptFormatProblems {
    param(
        [Parameter(Mandatory)]
        [AllowEmptyString()]
        [string]$Text,

        [switch]$Anew
    )

    $sections = @(
        'Proje ve kapsam'
        'Başlangıç'
        'Dosya planı'
        'İş akışı'
        'Doğrulama'
        'Devam ve ilk adım'
    )
    $headings = [regex]::Matches($Text, '(?m)^## (?<title>[^\r\n]+)\r?$')
    $titles = @($headings | ForEach-Object { $_.Groups['title'].Value })
    if (($titles -join '|') -cne ($sections -join '|')) {
        'Altı bölüm gerekli sırada ve birer kez bulunmalı.'
        return
    }

    $content = @{}
    for ($index = 0; $index -lt $headings.Count; $index++) {
        $start = $headings[$index].Index + $headings[$index].Length
        $end = $Text.Length
        if ($index + 1 -lt $headings.Count) {
            $end = $headings[$index + 1].Index
        }
        $title = $sections[$index]
        $content[$title] = $Text.Substring($start, $end - $start)
        if ([string]::IsNullOrWhiteSpace($content[$title])) {
            "Bölüm boş: $title."
        }
    }

    $lastLine = ($Text.TrimEnd() -split '\r?\n')[-1].Trim()
    if ($lastLine -cnotmatch '^İlk adımım\s+\S') {
        'Son satır İlk adımım ifadesiyle başlayan somut eylemi vermeli.'
    }

    if ($Anew) {
        Get-AnewPromptFormatProblems -Content $content
    }
}

function Get-PromptTableRows {
    param([string]$Section, [string]$Header, [int]$ColumnCount)

    $lines = @($Section -split '\r?\n' | ForEach-Object { $_.Trim() })
    $headerIndex = [Array]::IndexOf($lines, $Header)
    $separator = '^\|(?:\s*:?-{3,}:?\s*\|){' + $ColumnCount + '}$'
    if ($headerIndex -lt 0 -or $headerIndex + 1 -ge $lines.Count -or $lines[$headerIndex + 1] -notmatch $separator) {
        return
    }

    for ($index = $headerIndex + 2; $index -lt $lines.Count; $index++) {
        $line = $lines[$index]
        if ($line -notmatch '^\|.*\|$') {
            break
        }
        $cells = @($line.Substring(1, $line.Length - 2) -split '(?<!\\)\|' | ForEach-Object { $_.Trim() })
        [pscustomobject]@{ Cells = $cells }
    }
}

function Get-AnewPromptFormatProblems {
    param([hashtable]$Content)

    if ($Content['Başlangıç'] -cnotmatch '(?m)^- Zorunlu ek: ANEW[ \t]*\r?$') {
        'ANEW eki Başlangıç bölümünde zorunlu girdi olarak belirtilmeli.'
    }

    $roleHeader = '| Rol | Girdi | İş ve çıktı | Onay veya durma koşulu | Devir |'
    $roleRows = @(Get-PromptTableRows -Section $Content['İş akışı'] -Header $roleHeader -ColumnCount 5)
    $roleNames = @($roleRows | ForEach-Object { $_.Cells[0] })
    $requiredRoles = @('Analist', 'Developer / Uygulayıcı', 'Bağımsız İncelemeci', 'QA / Tester', 'Kullanıcı')
    $missingRoles = @($requiredRoles | Where-Object { $_ -cnotin $roleNames })
    $incompleteRoles = @($roleRows | Where-Object { $_.Cells.Count -ne 5 -or $_.Cells -contains '' })
    if ($missingRoles.Count -or $incompleteRoles.Count) {
        'Rol ve devir tablosu İş akışı bölümünde beş temel rolü ve dolu devir alanlarını içermeli.'
    }

    $evidenceHeader = '| Ölçüt | Yöntem ve komut/gözlem | Durum | Kanıt |'
    $evidenceRows = @(Get-PromptTableRows -Section $Content['Doğrulama'] -Header $evidenceHeader -ColumnCount 4)
    $states = @('Bekliyor', 'Geçti', 'Kaldı', 'Engelli')
    $observedStates = @('Geçti', 'Kaldı')
    $invalidEvidence = @($evidenceRows | Where-Object {
        $_.Cells.Count -ne 4 -or $_.Cells -contains '' -or $_.Cells[2] -cnotin $states -or
        ($_.Cells[2] -cin $observedStates -and $_.Cells[3] -match '^[\p{Pd}\s\x60]+$')
    })
    if (-not $evidenceRows.Count -or $invalidEvidence.Count) {
        'Ölçüt ve kanıt tablosu Doğrulama bölümünde geçerli durum ve dolu kanıt alanıyla bulunmalı.'
    }
}
