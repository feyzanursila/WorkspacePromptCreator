# Kalite ve kabul ölçütleri

## Üretici kontrolü

Bu deponun tam kontrolü `pwsh -NoProfile -File ./scripts/check.ps1` komutudur. `-Hizli` yapısal kontrolleri çalıştırır. Tam profil, olumlu ve olumsuz biçim örneklerini de çalıştırır. Altı bölümlü biçim seçilmişse `-PromptPath` UTF-8 iç metni ayrıca sınar. `-PromptPath <dosya> -Anew` altı bölüm ve ilk adıma ek olarak `Başlangıç` bölümündeki zorunlu ANEW satırını, `İş akışı` bölümündeki rol/devri ve `Doğrulama` bölümündeki ölçüt–kanıt tablosunu denetler. İç metni dış kopyalama bloğundan al. Diğer biçimlerde aşağıdaki kabul ölçütlerini dosya ve senaryo incelemesiyle doğrula.

| Ölçüt | Kanıt |
| --- | --- |
| Kökten yeni oturum başlayabiliyor | `AGENTS.md` bağlantıları çözülür. Oturum ilk belgeleri, ilgili iş kaydını ve bir sonraki adımı bulur. |
| Keşif yalnız önemli açık kararda kullanıcıya taşınıyor | Yeterli girdide doğrudan promptu gözle. Belirsiz fikirde en fazla üç kısa soruyu, gerekçeli seçenekleri ve yanıtın teslimata ya da teste etkisini izle. |
| Çıktı işe ve araca uyuyor | [Örneklerde](../prompts/ornekler.md) e-posta için taşınabilir tek belge, yeni projede kurulum dosyaları, mevcut depoda doğrulanmış yollar ve komutlar bulunur. |
| Zorunlu ek ve yetki ayrımı açık | Temiz hedef başlangıcında okunabilir, eksik ve çelişen ANEW girdilerini dene. Kurulumun doğru kaynaktan ve geçerli yetkiyle başladığını göster. |
| Tek prompt ve ilk adım | Her örneğin son yanıtı bir kopyalama bloğu içerir. Hedef, gerekli kararları ve somut ilk eylemi bu blokta bulur. Altı bölümlü biçimde ek olarak `-PromptPath` kontrolünü çalıştır. |
| Yetkiler ve alternatifler doğru | İncelemeci önemli bir belirsizlikte seçenek ve öneriyi, arşiv talimatında kaynak ile yetki ayrımını ve gönderim yetkisini denetler. |
| Kanıt gerçek ve tekrar üretilebilir | Doğrulayıcı komutun kaynağını, uygun kabuğu ve bildirilen sonucu denetler. Çalışmamış kontrol için eksik girdiyi kaydeder. |
| Beklenen sonuç kendi koşusuna bağlı | Aynı girdinin hatasız ve arızalı koşularını örnekle. Başlangıç durumu, hata noktası, beklenen etki ve kanıt her koşuda açık olur. |
| Veri ve ortam sınırı ölçülebilir | Veri örneğinde kaynak satır, dahil ve dışlanan kayıtlar ile sonuç toplamını karşılaştır. Araç örneğinde taşınabilir çıktı ile gözlenemeyen önizlemeyi, entegrasyonda yerel simülasyon ile gerçek servis ölçütünü incele. |
| Teslimat niyeti ve uygulama koşulu doğru | [Davranış setinde](../tests/DAVRANIS.md) basit çıktı, yeni kurulum ve mevcut işe dönüşü karşılaştır. İlk hedef eylemini ve sonraki sahibin kaydını ayrı oturumda bul. |

Betik bağlantıları, beceri seçimini, salt okuma rol ayarını ve metin biçimini denetler. Geçerli hedef kurallarını, teknik iddiaları ve bağımsız oturumun gerçekten ayrıldığını incelemeci doğrular. Başarısız testte hatayı koru, testin beklentisini doğrula ve sorunu düzelt. Kayda komut, sonuç ve varsa sürüm bağlantısını ekle.

`Geçti` ve `Kaldı` satırlarında yalnız tireden oluşan kanıt biçim hatasıdır. Hedefteki ilk adımın somutluğu ve kanıtın ilgili sonucu gerçekten desteklemesi davranış denemesinde değerlendirilir.

Yerel giriş kontrolü, sohbet geçmişini görmeyen oturumun devri, kaynak doğrulama planı, aday eşleştirme ve gerçek kaynak doğrulaması ayrı ölçütlerdir. İlgili her birine kendi ortamını ve kanıtını bağla. Temiz devir gözleminde iş kimliği, karar sahibi, bekleyen karar, karar sonrası sorumlu ve okunan sürüm görünür olmalı. Çok kaynaklı sonuçta iddianın kaynak sürümü, konumu, uygulandığı kapsam ve karar gerekçesi bulunur. Kaynak sırasını değiştirerek kararı yeniden dene.

## Hedef Workspace ve üretim kontrolü

- Yetkili hedefte bağlantıları, sözleşmedeki rol ve şablonları ve tek doğrulama girişini denetle. Yeni bir oturumun `AGENTS.md` üzerinden ilk işi, geçerli kontrolü ve sıradaki rolü bulduğunu gözlemle. Mevcut hedefte kurulum tekrarlandığında dosya ve iş kimliklerinin tekrar kullanılmasını karşılaştır.
- Her kabul ölçütü için bir kimlik, beklenen davranış, test veya tekrarlanabilir gözlem, durum ve kanıt başvurusu kaydet. Mevcut depoda değişiklikten etkilenen ve korunacak davranışları teste bağla. Yazılımda hedef yığınına uygun derleme, lint ve gerekli test düzeylerini kullan. Belge odaklı işte kaynak doğruluğu, örnek çıktı ve tekrarlanabilir incelemeyi kullan.
- Hızlı kontrol iterasyon içindir. Tam kontrolün komutu ve sonucu teslim kanıtıdır. Planlanan kontrol `Bekliyor`, gerçek sonuç `Geçti` veya `Kaldı`, eksik araç, girdi veya bağımsız rol `Engelli` olarak kaydedilir. Her engelde etkilenen ölçüt, gereken girdi ve sıradaki rol görünür.
