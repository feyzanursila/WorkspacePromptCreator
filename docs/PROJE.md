# Proje bağlamı

WorkspacePromptCreator, kısa fikir, ayrıntılı iş tarifi veya mevcut çalışma alanı için kurulum promptu üretir. [Üst prompt](../prompts/ust-prompt.md) önce kısa keşif yapar. Soru sayısını ve teslimat yapısını açık kararlar, iş türü ve hedef araç belirler. Teslimat, kararları ve doğrulama ölçütlerini taşıyan tek kopyalanabilir prompttur. Kullanıcı üretilen promptu zorunlu ANEW arşiviyle yeni hedef oturumuna verir.

Hedef oturum, ANEW’nin rol, devir ve kanıt sözleşmesini işe uyarlar. Yeni projede gerekli dosyaları kurar. Mevcut projede yerleşik talimatları, belgeleri, aktif işleri ve kontrol komutlarını kullanır. Yalnız sohbet aracında Workspace dosyalarının içeriğini kopyalanabilir verir. Yazılımda üretim ve test katmanlarını teknolojiye göre, belge odaklı işlerde uygulama ve QA adımlarını teslimat türüne göre tanımlar. Bir sonraki oturum ilk işi ve doğrulama yolunu Workspace’ten bulur.

| Bölüm | Sorumluluk |
| --- | --- |
| `AGENTS.md`, `docs/` | Başlangıç, proje kapsamı, rol sınırları, kalite ve referans analizi |
| `workflows/`, `prompts/` | Aşama sözleşmesi, kurtarma, nihai promptun biçimi |
| `.agents/skills/`, `.codex/agents/` | Codex girişi ve rol bağlantıları |
| `scripts/`, `tests/` | PowerShell kalite kontrolü ve biçim örnekleri |
| `specs/` | WorkspacePromptCreator'ın kendi bakımına ilişkin iş, plan, karar ve devir kayıtları |

Üretici dosya tabanlıdır. Hedefte kurulumu, o hedefin kuralları ve kullanıcı yetkisiyle çalışan yeni oturum yürütür. Kurulum promptu görüşme geçmişini taşımak yerine kararları, kaynakları ve hazırlanacak dosyaları açıkça belirtir.

Codex ve `lite` varsayılandır. Türkçe görüşme ve Türkçe proje belgeleri başlangıç tercihidir. Hedefin yerleşik dil ve teknoloji tercihleri önceliklidir. Bu deponun bakım kayıtlarında `Status:` ve `Approved by / on:` alanlarını tutarlı kullan. Parola, erişim belirteci, müşteri verisi, kaynak arşivleri ve özel hedef inceleme kayıtları git dışında tutulur.
