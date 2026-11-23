# Proje bağlamı

WorkspacePromptCreator, solo geliştiricilere ve küçük yazılım ekiplerine hedef projeye uygun çalışma alanı kurulum promptu verir. İlk kullanılabilir teslimat, bir fikir veya mevcut depo girdisinden üretilen ve tek başına çalıştırılabilen bir prompttur. Kullanıcı bu metni hedef kökte açılan yeni oturuma yapıştırdığında ilk okuma dosyalarını, bekleyen kararları ve işin hangi kanıtla tamamlanacağını anlayabilmelidir.

| Bölüm | Sorumluluk |
| --- | --- |
| `AGENTS.md`, `docs/` | Başlangıç, proje kapsamı, rol sınırları, kalite ve referans analizi |
| `workflows/`, `prompts/` | Aşama sözleşmesi, kurtarma, nihai promptun biçimi |
| `.agents/skills/`, `.codex/agents/` | Codex girişi ve rol bağlantıları |
| `scripts/`, `tests/` | PowerShell kalite kontrolü ve biçim örnekleri |
| `specs/` | WorkspacePromptCreator'ın kendi bakımına ilişkin iş, plan, karar ve devir kayıtları |

İlk sürüm dosya tabanlıdır. Ayrı bir uygulama, servis, API, veritabanı, diğer araç adaptörleri, otomatik hedef kurulumu ve yayın altyapısı kapsam dışıdır. Hedefte kurulumu yapan oturum kendi depo kurallarıyla çalışır.

Codex ve `lite` varsayılandır. Türkçe görüşme ve Türkçe proje belgeleri başlangıç tercihidir. Hedefin yerleşik dil ve teknoloji tercihleri önceliklidir. Bu deponun bakım kayıtlarında `Status:` ve `Approved by / on:` alanlarını tutarlı kullan. Parola, erişim belirteci, müşteri verisi, kaynak arşivleri ve özel hedef inceleme kayıtları git dışında tutulur.
