# WorkspacePromptCreator

Kısa bir fikirden, ayrıntılı bir iş tarifinden veya mevcut depodan tek ANEW referanslı prompt üretir. İsteğe göre hedef oturum doğrudan iş çıktısını hazırlar, yeni Workspace kurar ya da mevcut işe kaldığı yerden devam eder. Sonucu önemli ölçüde değiştirecek bir karar açıksa en fazla üç kısa soru sorar.

## Başla

1. Depoyu Codex’te açıp `$kurulum-promptu` ile veya doğrudan isteyerek konunu, iş tarifini ya da hedef depo yolunu ver.
2. Önemli bir karar açıksa önerili seçeneklerden birini seç veya kendi cevabını ver. Girdi yeterliyse ilk yanıtta tek kopyalanabilir prompt alırsın.
3. Üretilen promptu hedef aracında yeni bir oturuma yapıştır ve **ANEW arşivini ekle**. Dosya erişimi olan araçta oturumu hedef kökünde aç. Sohbet aracında hedef, kopyalanabilir Workspace içeriği üretir.

Başka bir yapay zekâ aracında üretim yapmak için [üst promptun](prompts/ust-prompt.md) tamamını ve iş tarifini ver. E-posta, belirsiz randevu projesi ve mevcut depoda kod değişikliği için [örnek konuşmalar](prompts/ornekler.md) bulunur.

## Kontroller

PowerShell 7 ile:

```powershell
pwsh -NoProfile -File ./scripts/check.ps1
pwsh -NoProfile -File ./scripts/check.ps1 -Hizli
pwsh -NoProfile -File ./scripts/check.ps1 -PromptPath ./tests/fixtures/anew-yeni-proje.md -Anew
```

Tam kontrol depo bağlantılarını, rol ayarlarını ve altı bölümlü kurulum promptu biçiminin olumlu ve olumsuz örneklerini sınar. `-PromptPath <dosya>` bu biçimdeki UTF-8 iç metni denetler. `-Anew` seçeneği zorunlu ek satırı ile rol ve kanıt tablolarını da kontrol eder. Üretilen promptları ve hedefteki sonuçları [davranış senaryolarıyla](tests/DAVRANIS.md) ayrıca değerlendir.

- [Proje kapsamı](docs/PROJE.md)
- [Rol kartları](docs/ROLLER.md)
- [Kalite sözleşmesi](docs/KALITE.md)
- [ANEW v1.16 analizi](docs/REFERANS-ANALIZI.md)
