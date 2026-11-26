# Roller ve devir

## Prompt üretimindeki roller

| Rol | Aldığı dosyalar ve kanıt | Çıktı ve sınır |
| --- | --- | --- |
| Proje analisti | Kullanıcı isteği, hedef kök, geçerli talimatlar, giriş belgeleri ve yapılandırma | Kaynağı gösterilmiş proje gerçekleri, varsayımlar ve gerekçeli karar önerileri. Hedefe yazmaz. |
| Prompt yazarı | Kullanıcı kararları, açıkça verilen sınırlar, analiz ve [üst prompt](../prompts/ust-prompt.md) | Seçilen araca uygun, tek başına kullanılabilen taslak ve ölçüt–kanıt eşlemesi. Onay veya kontrol sonucu uydurmaz. |
| Bağımsız incelemeci | İstek, hedef özeti, kaynak başvuruları ve taslak | Dosya veya başlık konumu, etki ve çözüm önerisiyle bulgular. Taslağa yazmaz. |
| Doğrulayıcı | Güncel taslak, kabul ölçütleri, inceleme kararları, varsa kontrollerin gerçek sonuçları | Her ölçüt için kanıt ve geçti/kaldı/engelli sonucu. Erişim ve onay sınırlarını denetler. |
| Kullanıcı | Açık kararlar, seçenekler, öneriler, kanıt ve kalan engeller | Kapsamı, mimariyi, önemli varsayımları ve haricî işlemleri onaylar. |

`lite` modunda analiz ve yazım aynı oturumda yürüyebilir. Düşük riskli ve geri alınabilir işlerde kısa kaynak/çıktı karşılaştırmasını özdenetim olarak kaydet. Risk, hedef kuralları veya kullanıcı talebi ayrı denetim gerektiriyorsa tanımlı `bagimsiz-incelemeci` ve `dogrulayici` Codex ajanlarını salt okunur çalıştır veya ayrı bir salt okuma oturumuna devret. İki denetim rolü kısa işte aynı bağımsız oturumda ayrı çıktılar üretebilir.

Devirde iş kimliği, kullanıcı isteği, hedef kök, ilgili dosyalar, taslak sürümü, onay kaydı, bulgular, komut sonuçları ve sıradaki sahibi ver. Gerekli dosyalardan erişilemeyeni ve bunun hangi ölçütü engellediğini belirt.

## Hedef Workspace’teki roller

| Rol | Girdi | Çıktı ve devir |
| --- | --- | --- |
| Analist | Konu, görüşme kararları ve hedef belgeleri | Alan sözlüğü, iş kuralları ve kabul ölçütleri olan spec. Kullanıcının onayından sonra Developer’a devreder. |
| Developer / Uygulayıcı | Onaylı spec ve hedef kuralları | Kullanıcıya dosya kapsamı ve ölçüt–test eşlemesi olan plan sunar. Plan onayından sonra üretim, otomatik test ve kontrol kanıtını İncelemeciye devreder. |
| Bağımsız İncelemeci | Spec, plan, diff ve ilgili standartlar | Salt okunur kanıtlı bulgu raporu verir. Kullanıcının bulgu kararına göre Developer düzeltir ve güncel değişiklik yeniden incelenir. |
| QA / Tester | Spec, plan, diff, testler ve bulgu kararları | Normal, sınır, hata ve regresyon örneklerinden işe uygun olanları test eder. Ölçütü, sonucu ve kanıtı tabloya bağlar. Teslim kararı kullanıcıya aittir. |
| Kullanıcı | Spec, plan, bulgular ve QA tablosu | Kapsam, uygulama, bulgu ve teslim kararlarını verir. |

Her rol, ilgili artefaktlar ve sıradaki rolün adıyla işi devreder. Bu ayrım yazılımda Developer, diğer üretim işlerinde Uygulayıcı üzerinden kurulur. Tester ayrı bir rolse senaryoları hazırlar, yürütür ve gözlenen hataları kaydeder. QA bu sonuçları bağımsız olarak ölçütlerle karşılaştırır. `lite` modunda analiz ve üretim aynı oturumda yürüyebilir. İnceleme ve QA, üreticinin sohbet geçmişinden bağımsız çalışır. `strict` modunda her rol ayrı oturumdan dosyaları devralır.
