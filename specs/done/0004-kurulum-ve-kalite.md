# ANEW referanslı Workspace kurulum ve kalite sözleşmesi

Status: Shipped

Approved by / on: Kullanıcı, 2026-11-26. Genel amaçlı üst promptu, örnekleri ve ANEW referanslı Workspace üretimini uygulayıp WorkspacePromptCreator `main` dalına gönderme isteği.

Kapsam, üst promptun tek başına kullanımı, doğrudan depo girişi, Codex becerisi, işe ve araca uyarlanan çıktı, yeni veya mevcut hedefin kurulumu ve üretim aşamalarının doğrulanabilir devridir. ANEW arşivi hedef oturumunun zorunlu girdisidir. Hedefteki ilk ürün işi, Workspace kurulumundan sonra kendi onay ve kontrol akışıyla ilerler.

| Kimlik | Kabul ölçütü | Kanıt |
| --- | --- | --- |
| K1 | Yeterli girdi doğrudan tek prompt verir. Önemli açık karar olduğunda en fazla üç kısa soru sorulur. Yanıt teslimatı veya ölçütü değiştirir. | E-posta, randevu fikri ve belirli depo değişikliği örnekleri. |
| K2 | Üst prompt tek başına çalışır. Üretilen prompt, hedef kuralları ile ANEW referansını ayırır ve erişilebilir arşiv olmadan kurulumu bekletir. | Üst prompt ve üç örnekte hedef başlangıcı. ANEW arşivi kaynak incelemesi. |
| K3 | İş ve araç, dosya kapsamını ve çıktı yapısını belirler. Yeni hedef ilk işin yolunu gösterir. Mevcut hedef yerleşik yolları ve kontrolleri kullanır. | Sohbet hedefinde taşınabilir kayıt, yeni projede dosya planı, mevcut depoda doğrulanmış test yolu. |
| K4 | Analiz, uygulama, bağımsız inceleme, test yürütme ve QA sorumlulukları ölçülebilir çıktılarla devredilir. | Örneklerde role göre girdi, çıktı, onay, kanıt ve sonraki sorumlu. |
| K5 | Her ilgili üretim katmanına test veya tekrarlanabilir gözlem bağlanır. Kanıtı eksik kontrol görünür kalır. | Taslak metin için QA listesi, proje davranışı için sınır/hata senaryoları, mevcut depo için korunan davranışın regresyonu. |
| K6 | Giriş bağlantıları ve mevcut altı bölümlü biçim kontrolü çalışır. | Tam PowerShell kontrolü ve iki ANEW biçim örneği. |

[Uygulama planı](../plans/0004-plan.md)

## Doğrulama kaydı

| Kimlik | Durum | Gözlenen kanıt |
| --- | --- | --- |
| K1 | Geçti | Bağımsız üretici denemesinde e-posta ve belirli depo isteği ilk turda birer prompt verdi. Belirsiz cihaz takibi fikri üç önerili soru verdi. Seçimden sonra tek sorumlulu yerel çalışma ve kayıt, ödünç, iade, gecikme ölçütleri çıktı. |
| K2 | Geçti | Gerçek v1.16 ekinde gerekli belgeler okundu. Eksik ek ve okunabilen ZIP içinde eksik `docs/testing.md` ayrı hedeflerde sınandı. Her iki ön kontrol yazımdan önce durdu ve hedef dizinler boş kaldı. Arşivdeki POSIX betikleri ile mevcut hedefin PowerShell kontrolü arasındaki fark doğrulandı. |
| K3 | Geçti | Randevu denemesinde dört dosya, `0001` taslak işi ve yığından bağımsız W1 kontrolü oluştu. Kurulum tekrarında dört SHA-256 değeri değişmedi. Mevcut depo kopyasında aynı `0005` işi ve yerleşik kontrol komutu kullanıldı. Önce ve sonra 33 dosyanın SHA-256 değerleri eşleşti. |
| K4 | Geçti | Bağımsız inceleme üç bulgu verdi. Eksik çekirdekte durma, mevcut onay/kanıt/rol devri ve W1 düzeltmeleri yeniden incelendi. Temiz salt okuma oturumu randevu taslağında Analist’i, mevcut denemedeki `0005` devir kaydında ise sentetik kapsam ve plan onaylarıyla Developer’ı buldu. |
| K5 | Geçti | QA ölçütleri e-posta taslağı, randevu çakışması ve kalıcılığı ile depo regresyonu için kaynak ve yönteme bağlandı. Yeni hedefte W1 geçti. Ürün ölçütleri ilk işin planı ve uygulaması için `Bekliyor` durumunda devredildi. |
| K6 | Geçti | Bağımsız doğrulamada `pwsh -NoProfile -File ./scripts/check.ps1` ile 16 biçim testi geçti. İki ANEW örneği `-PromptPath <dosya> -Anew` ile ayrı ayrı geçti. [İlk yayın commit’inin GitHub kontrolleri](https://github.com/feyzanursila/WorkspacePromptCreator/commit/c6427593670106b67b87aae960c806c32fa446a2) başarılı. |

Deneme girdileri ve beklenen sonuçlar [örnek konuşmalardan](../../prompts/ornekler.md) yeniden üretilebilir. Yeni hedefte `AGENTS.md` → `workflows/IS.md` → `specs/active/0001-randevu.md` zincirini izle. Mevcut hedefte iş kaydı, plan, devir ve test komutunu ilgili `specs/` kaydından al. Randevu uygulamasının ve örnekteki kod değişikliğinin ürün testleri kendi geliştirme onaylarından sonra çalıştırılır.
