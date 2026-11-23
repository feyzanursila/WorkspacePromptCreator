function Get-PromptFormatProblems {
    param(
        [Parameter(Mandatory)]
        [AllowEmptyString()]
        [string]$Text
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

    for ($index = 0; $index -lt $headings.Count; $index++) {
        $start = $headings[$index].Index + $headings[$index].Length
        $end = $Text.Length
        if ($index + 1 -lt $headings.Count) {
            $end = $headings[$index + 1].Index
        }
        if ([string]::IsNullOrWhiteSpace($Text.Substring($start, $end - $start))) {
            "Bölüm boş: $($sections[$index])."
        }
    }

    $lastLine = ($Text.TrimEnd() -split '\r?\n')[-1].Trim()
    if ($lastLine -cnotmatch '^İlk adımım\s+\S') {
        'Son satır İlk adımım ifadesiyle başlayan somut eylemi vermeli.'
    }
}
