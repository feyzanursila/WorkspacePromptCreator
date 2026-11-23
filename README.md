# WorkspacePromptCreator

Bir proje fikrini veya mevcut yazılım deposunu, yeni bir Codex oturumunda kullanılabilecek kurulum promptuna dönüştürür. Prompt, hedef projenin kapsamını, giriş dosyalarını, onay noktalarını, doğrulamasını ve devrini tanımlar. Varsayılan yaklaşım Türkçe görüşme ve hafif iş akışıdır.

## Başla

1. Bu klasörü Codex'te aç ve `$kurulum-promptu` ile proje fikrini veya hedef depo yolunu ver. Beceri erişilemiyorsa aynı istekte [AGENTS.md](AGENTS.md) ve [prompt iş akışını](workflows/PROMPT.md) belirt.
2. Kapsamı ya da mimariyi etkileyen açık kararlar varsa önerileri değerlendir. Kaynak belgeleri incelemek ve kurulum yapmak için yetkili hedefi gerektiğinde belirt.
3. Hazırlanan tek promptu hedef projenin kökünde açılan yeni oturuma yapıştır.

Örnek istek: “Mevcut sipariş API depomu incele. Codex için hafif bir çalışma alanı promptu hazırla. İlk teslimat ve doğrulama ölçütleri README ile test komutlarına dayansın.”

## Kontroller

PowerShell 7 ile:

```powershell
pwsh -NoProfile -File ./scripts/check.ps1
pwsh -NoProfile -File ./scripts/check.ps1 -Hizli
```

Tam kontrol depo bağlantılarını, rol ayarlarını ve prompt biçiminin olumlu ve olumsuz örneklerini sınar. Hazır bir promptun iç metnini UTF-8 dosyaya kaydettiysen aynı komuta `-PromptPath <dosya>` ekleyebilirsin.

- [Proje kapsamı](docs/PROJE.md)
- [Rol kartları](docs/ROLLER.md)
- [Kalite sözleşmesi](docs/KALITE.md)
- [ANEW v1.16 analizi](docs/REFERANS-ANALIZI.md)
