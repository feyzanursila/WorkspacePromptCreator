# ANEW referanslı Workspace kurulum ve kalite sözleşmesi

Status: In progress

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

- K1, K3, K4 ve K5 için üç örnek çıktı ve karar akışı dosyadan incelendi. Örnekler canlandırılmış konuşmalardır. Ayrı hedef oturumunda Workspace kurulumu ve ilk iş devri yürütülmedi.
- K2 için ekli ANEW arşivinin `v1.16` sürümü ve zorunlu kaynaklarının erişilebilirliği doğrulandı. Eksik ve yanlış konumlu ek işareti olumsuz biçim testlerinde sınandı. Hedef araçta eksik veya çelişen ek senaryosu ayrı davranış doğrulamasına açık.
- K6 için `pwsh -NoProfile -File ./scripts/check.ps1` ile 16 biçim testi, iki ANEW örneği için `-PromptPath <dosya> -Anew` denetimi geçti.
- Bağımsız incelemeci, doğrulayıcı ve temiz senaryo oturumu kullanım kotası nedeniyle başlamadı. Bağımsız değerlendirme ve tam hedef denemesi `Engelli`. Kapasite açıldığında incelemeci ile doğrulayıcı bu iş kaydını ve örnekleri alabilir.
