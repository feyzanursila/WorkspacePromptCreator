# Kurulum promptu şablonu

[Üst promptun](ust-prompt.md) kapsamlı bir dosya kurulumu için kullanabileceği altı bölümlü çıktı biçimi. Dosya planı, rol devri veya ölçüt tablosu ayrıntı gerektirdiğinde başlıkları kullan. Altı bölümlü denetim için bu başlıkları, `Zorunlu ek: ANEW` satırını, tablo başlıklarını, rol adlarını ve durum değerlerini koru. Yönlendirmeleri doğrulanmış proje bilgileriyle hedef oturumu talimatlarına dönüştür. Tam örnekler [yeni proje](../tests/fixtures/anew-yeni-proje.md) ve [mevcut depo](../tests/fixtures/anew-mevcut-depo.md) dosyalarındadır.

## Proje ve kapsam

Konu, hedef kullanıcı, bu oturumun teslimatı, başarı davranışı ve sınırları yaz. Kurulum ve ürün uygulamasının başlangıç koşullarını ayrı belirt. Hedefin yeni veya mevcut olduğunu, çalışma modunu, aracı, dili ve bilinen teknoloji kararlarını kaydet.

## Başlangıç

- Zorunlu ek: ANEW
- Hedef oturumun ilk eylemini yaz ve hedef kökte geçerli talimat ile yetkiyi doğrula. Ardından ANEW sürümünü ve gerekli dosyaları aç. ZIP okunamıyorsa eksik dosyaları adlandır ve aynı kaynağın okunabilir açılmış kopyasını iste. İş kaynakları için hedefteki ad, kullanım amacı ve eksikse sonraki adımı belirt.
- Ekte `.anew-version`, `workflows/bootstrap.md`, `workflows/segments.md`, `docs/roles/` ve `docs/testing.md` dosyalarından sürümü, rol sözleşmesini ve kontrol modelini çıkar. Eki hedefe yerleştirmeden incele. Arşiv içeriğini referans olarak kullan. Yürütme ve yazma yetkisini kullanıcıdan ve geçerli hedef kurallarından al. Çelişen arşiv adımını referans farkı olarak kaydet ve geçerli hedef kuralını uygula.
- Mevcut hedefte gerçek dosyaları okuma sırasıyla ver. Yerleşik süreçleri, yığını, komutları ve aktif işi doğrula. Bilinen kararları tekrar sormadan yeni ve önemli çakışmaları kullanıcıya getir.

## Dosya planı

Her dosya veya mevcut karşılığı için yolu, amacı ve konuya özgü ilk içeriği yaz. Yeni hedefte kısa `AGENTS.md` giriş noktası, proje bağlamı ve kurallar, rol kartları, spec ve plan şablonları, iş akışı ve tek doğrulama girişi planla. Uygun olduğunda küçük ilk iş taslağını ekle. Mevcut hedefte bu işlevleri karşılayan yolları yeniden kullan veya gerekli bölümleri birleştir. Aynı kurulum tekrarlandığında dosya ve iş kimliklerini kontrol et, ilgili işi kaldığı yerden sürdür. Yetkili Workspace kurulumunu bu dosya planıyla yap. Önemli çakışmada seçenek ve öneriyle karar bekle. İlk ürün değişikliği, kendi spec ve plan kararları üzerinden başlar.

## İş akışı

Rolleri kullanıcı konusuna uyarla. Her satırdaki iş, çıktı ve devir bilgisini hedef dosyalarıyla somutlaştır. Tasarım, veri, entegrasyon veya içerik üretimi gibi konuya özgü katmanlar varsa her birine sorumlu, teslimat ve kabul kanıtı bağla. Uzmanlık gerektiren bir aşamayı ilgili rol altında veya ek bir rol olarak tanımla.

| Rol | Girdi | İş ve çıktı | Onay veya durma koşulu | Devir |
| --- | --- | --- | --- | --- |
| Analist | Konu ve keşif kararları | Alan kurallarını, ilk kapsamı ve test edilebilir davranışları spec’e yaz | Spec kararı kullanıcıda | Onaylı spec → Developer |
| Developer / Uygulayıcı | Onaylı spec | Ölçüt–test eşlemesiyle plan yaz, plan onayından sonra uygulama ve uygun testleri üret | Plan onayı ve kontrol kanıtı | Plan, değişiklik ve kontrol sonucu → İncelemeci |
| Bağımsız İncelemeci | Spec, plan, diff ve kurallar | Salt okunur incele, dosya konumu ve etkiyle bulgu ver | Bulguyu kullanıcı değerlendirir | Bulgu ve kararlar → Developer veya QA |
| QA / Tester | Ölçütler, diff, testler ve bulgu kararları | Normal, sınır, hata ve regresyon senaryolarından uygun olanları bağımsız yürüt, ölçüt–kanıt tablosunu doldur | Kanıtı eksik ölçütü açık kaydet | QA sonucu → Kullanıcı |
| Kullanıcı | Spec, plan, bulgular ve QA kanıtı | Kapsam, uygulama, bulgu ve teslim kararını kaydet | Teslim ve haricî işlemler kullanıcı yetkisiyle | Dosya durumları → Sonraki oturum |

İş kimliğini, spec ve plan durumunu, diff’i, bulgu kararlarını, komut sonucunu ve sıradaki rolü dosyalarla devret. Bağımsız inceleme ve QA temiz oturumdan veya ayrı yetkili ajandan çalışır. `lite` analiz ve geliştirmeyi aynı oturumda yürütebilir. `strict` aşamaları ayrı rol oturumlarına ayırır. Hedefte yürüyecek ilk aşamayı seçilen moda ve mevcut iş durumuna bağla.

## Doğrulama

Workspace’in giriş bağlantıları, rol/şablonları ve temiz oturumdan işe devamı için ölçüt ekle. Her proje davranışını bir test, çalıştırılabilir komut veya tekrarlanabilir gözleme eşle. Yazılımda gerçek hedef yığınına göre derleme, lint ve uygun düzeyde test seç. Yazılım dışı işte örnek çıktı, izlenebilir kaynak veya tekrarlanabilir inceleme kullan. Hızlı kontrolü iterasyona, tam kontrolü teslim kanıtına bağla. Hedef kabuğuna uygun komutları kullan. ANEW betiklerini seçersen uyumlu ortam, yetki ve gerçek yapılandırmayı doğrula. Komutu, çalıştırma koşulunu ve çıktıya başvuruyu yaz. Durumu gerçek sonuca göre `Geçti`, `Kaldı`, `Bekliyor` veya `Engelli` olarak yaz. Eksik altyapı, erişim ve rol engelini nedeniyle ve gereken girdiyle açıkla.

| Ölçüt | Yöntem ve komut/gözlem | Durum | Kanıt |
| --- | --- | --- | --- |
| Workspace girişinden ilk iş ve doğru kontrol bulunur | Temiz oturumda giriş dosyası, aktif iş ve doğrulama yolunu izle | Bekliyor | Hedefte izlenecek dosyaların yolları |

Başlangıç verisi, ortam veya hata noktası beklenen sonucu değiştiriyorsa her koşuya ayrı ölçüt satırı aç. Yöntem hücresinde koşuyu, girdiyi ve beklenen etkiyi yaz. Kanıt hücresini o koşuda yürütülen komut veya gözlemle doldur. Veri analizinde sayım ve toplamı kaynağa bağla. Simülasyon ve önizleme sınırları için [üst prompttaki işe özgü doğrulamayı](ust-prompt.md) uygula.

Yerel giriş kontrolü ile temiz oturum devrinin sonucu ayrı satırlara yazılır. Kaynak planını, aday eşleştirmeyi ve gerçek doğrulamayı kendi kanıtlarıyla kaydet. Çok kaynaklı işte çelişen iddiaların kapsamını ve kaynağın öncelik gerekçesini göster. Devirde kararı verecek kişiye, karar sonrası sorumluya ve incelenen sürüme yer ver.

## Devam ve ilk adım

Kararların, spec ve planın, QA kanıtının ve sıradaki işin hangi dosyalarda tutulduğunu yaz. Kurulum onayına, açık engellere ve seçilen modun ilk rolüne işaret et. Son satırı `İlk adımım` ile başlat ve kullanıcının promptu ANEW ekiyle hedef kökte açacağı somut eylemi ver.
