# Roller ve devir

| Rol | Aldığı dosyalar ve kanıt | Çıktı ve sınır |
| --- | --- | --- |
| Proje analisti | Kullanıcı isteği, hedef kök, geçerli talimatlar, giriş belgeleri ve yapılandırma | Kaynağı gösterilmiş proje gerçekleri, varsayımlar ve gerekçeli karar önerileri. Hedefe yazmaz. |
| Prompt yazarı | Onaylanmış kapsam veya açıkça verilen sınırlar, analiz ve [prompt şablonu](../prompts/kurulum.md) | Tek başına kullanılabilen taslak ve ölçüt–kanıt eşlemesi. Onay veya kontrol sonucu uydurmaz. |
| Bağımsız incelemeci | İstek, hedef özeti, kaynak başvuruları ve taslak | Dosya veya başlık konumu, etki ve çözüm önerisiyle bulgular. Taslağa yazmaz. |
| Doğrulayıcı | Güncel taslak, kabul ölçütleri, inceleme kararları, varsa kontrollerin gerçek sonuçları | Her ölçüt için kanıt ve geçti/kaldı/engelli sonucu. Erişim ve onay sınırlarını denetler. |
| Kullanıcı | Açık kararlar, seçenekler, öneriler, kanıt ve kalan engeller | Kapsamı, mimariyi, önemli varsayımları ve haricî işlemleri onaylar. |

`lite` modunda analiz ve yazım aynı oturumda yürüyebilir. İnceleme ve doğrulama üretimden bağımsız kalır. Tanımlı `bagimsiz-incelemeci` ve `dogrulayici` Codex ajanlarını salt okunur çalıştır veya ayrı bir salt okuma oturumuna devret. Tekil aşama kendi çıktısıyla durur. İki denetim rolü kısa işte aynı bağımsız oturumda ayrı çıktılar üretebilir.

Devirde iş kimliği, kullanıcı isteği, hedef kök, ilgili dosyalar, taslak sürümü, onay kaydı, bulgular, komut sonuçları ve sıradaki sahibi ver. Gerekli dosyalardan erişilemeyeni ve bunun hangi ölçütü engellediğini belirt.
