# Üst promptun üç örnek çalışması

Her örnek, [üst prompta](ust-prompt.md) verilen isteği ve kullanıcıya sunulan yanıtı gösterir. Her bir son yanıt kendi ANEW ekiyle hedef araçta kullanılabilir.

## 1. Basit e-posta isteği

**Girdi** — “ChatGPT için bir prompt üret. Satış ekibine cuma 14.00’teki toplantının pazartesi 10.00’a kaydığını bildiren Türkçe, kibar ve kısa bir e-posta taslağı istiyorum. Konu satırı olsun. Gönderimi ben yapacağım.”

**İlk yanıt**

```text
Satış ekibine gönderilecek Türkçe toplantı değişikliği e-postası için ChatGPT’de tek belgeli bir Workspace hazırla.

Zorunlu ek: ANEW
Önce bu oturumun geçerli talimatlarını oku. ANEW ekini erişilebilir konumda aç. `.anew-version`, `workflows/bootstrap.md`, `workflows/segments.md`, ilgili `docs/roles/` kartları ve `docs/testing.md` dosyalarından çalışma ve devir düzenini çıkar. Ek veya bu belgeler eksik ya da okunamıyorsa erişilebilir kopyayı iste ve kurulumu beklet. Ek referans olarak kullanılır. İşlem yetkisi bu istekten ve geçerli hedef kurallarından gelir. Çelişkide uygulanan kuralı kaydet.

`toplanti-epostasi.md` içeriğini sohbet içinde kopyalanabilir ver. Analist brief’ine alıcıyı, cuma 14.00 ve pazartesi 10.00 saatlerini, Türkçe ve kibar ton tercihini yaz. Uygulayıcı bir konu satırı ve en fazla üç cümlelik taslak hazırlasın. Tarih, yer ve toplantı nedeni gibi verilmeyen ayrıntıları ekleme. E-posta gönderimini kullanıcı yapacak.

İncelemeci ve QA/Tester brief ile taslağı dosyadan karşılaştırsın. K1 konu satırının değişikliği anlattığını, K2 eski ve yeni saatin doğru olduğunu, K3 gövdenin kısa ve kibar olduğunu kontrol etsin. Her ölçüte taslaktaki cümleyi ve sonucu bağlasın. Bağımsız oturum erişilemiyorsa taslağı kullanıcı incelemesine devret ve bağımsız doğrulamayı Engelli olarak kaydet. Belgenin sonunda kullanıcıya taslağı gözden geçirme ve gönderim kararını ver.

İlk adımım yeni ChatGPT sohbetine ANEW arşivini ekleyip bu promptu vermek.
```

## 2. Belirsiz proje fikri

**Girdi** — “Codex’te bir randevu takip aracı için Workspace promptu üret.”

**İlk yanıt**

> İlk sürümün kullanıcı akışını netleştirelim. Randevuyu kim oluşturacak?
>
> A. Ekip tek iş istasyonundan girsin. Önerim bu seçenek, çünkü ilk sürümde saat uygunluğu ve kayıt kalıcılığını bağımsız test edebiliriz.
>
> B. Müşteriler çevrim içi talep göndersin. Bu kapsam talep onayı, erişim ve müşteri akışı testlerini de gerektirir.

**Kullanıcının yanıtı** — “A. Tek bilgisayardaki bir ekip kullanacak. İnternet bağlantısı gerekmemeli. Yeni bir proje.”

**Son yanıt**

```text
# Yerel randevu takip aracı için Workspace

Codex’te boş proje kökünde `lite` bir Workspace kur. İlk sürümde ekip tek bilgisayarda ve internet bağlantısı olmadan randevu ekleyip listeleyecek. Depolama ve arayüz seçimini ilk işin planında gerekçelendir. İlk kurulumun teslimatı çalışmaya başlanabilen Workspace ve ölçülebilir ilk iş taslağıdır.

Zorunlu ek: ANEW
Önce geçerli talimatları oku. ANEW ekini hedefe kopyalamadan aç ve `.anew-version`, `workflows/bootstrap.md`, `workflows/segments.md`, ilgili `docs/roles/` kartları ve `docs/testing.md` dosyalarından rol, devir ve test modelini çıkar. Ek veya bu belgeler eksik ya da okunamıyorsa yazmadan önce erişilebilir kopyayı iste. Ek araştırma kaynağıdır. Kullanıcı ve hedef talimatları yetkiyi belirler. Çatışan referans adımı varsa geçerli kuralı uygula ve farkı kaydet.

## Dosyalar ve ilk iş

- `AGENTS.md` girişinden `docs/PROJE.md`, `workflows/IS.md` ve ilk iş kaydına yönlendir. `docs/PROJE.md` tek bilgisayar, çevrim dışı çalışma, yerel kayıt ve saat çakışması kurallarını taşısın.
- `workflows/IS.md`, Analist’in randevu spec’ini, Developer’ın planı, uygulamayı ve testleri, Bağımsız İncelemeci’nin diff bulgularını, QA/Tester’ın ölçüt sonuçlarını ve kullanıcının karar noktalarını birbirine bağlasın. İnceleme ve QA temiz oturumdan iş kaydı, diff ve testler üzerinden çalışsın. Bağımsız rol erişilemiyorsa devir dosyalarını ve engeli kaydet.
- `specs/active/0001-randevu.md` içine kapsamı ve aşağıdaki ölçütleri taslak olarak yaz. Aynı iş kaydı varsa onu kullan. Analist iş kuralı açıklarını onaydan önce kapatsın. Developer, onaylı spec için `specs/plans/0001-plan.md` içinde dosya ve ölçüt–test eşlemesini yazsın, plan onayından sonra uygulayıp test etsin. İnceleme bulguları kullanıcı kararından sonra düzeltilip yeniden incelensin.

## Doğrulama

| Ölçüt | Test veya gözlem | İlk durum |
| --- | --- | --- |
| W1 Sonraki oturum işe başlayabilir | `AGENTS.md` üzerinden ilk işi, sıradaki rolü ve kontrol yolunu izle | Bekliyor |
| K1 Çevrim dışı randevu eklenir ve listelenir | Ağı kapalı örnek akışta geçerli bir zaman dilimi kaydet ve listede gör | Bekliyor |
| K2 Çakışma önlenir | Aynı saat aralığına ikinci randevuyu dene ve mevcut kaydın korunduğunu doğrula | Bekliyor |
| K3 Kayıt kalıcıdır | Uygulamayı kapatıp aç ve randevunun listede kaldığını doğrula | Bekliyor |

Kurulumda `workflows/IS.md` içine giriş bağlantılarının açıldığını, aktif işin bulunduğunu ve sıradaki rolün dosyadan anlaşıldığını doğrulayan kısa adımlar yaz ve uygula. Proje yığını seçilince hızlı kontrolü ve tam ürün test komutunu bu akışa ekle. QA/Tester gözlenen sonuçları komut, test adı veya gözlemle iş kaydına bağlasın. Kurulum sonucunu ve ilk spec taslağını kullanıcının onayına sun. İlk kurulumun sonraki sorumlusu Analist’tir. Tekrar kurulumda iş kaydındaki sonraki rol ve durumla devam et.

İlk adımım boş proje kökünde yeni Codex oturumu açıp bu promptu ANEW arşiviyle vermek.
```

## 3. Mevcut depoda kod değişikliği

**Girdi** — “WorkspacePromptCreator deposunda bir Codex Workspace promptu hazırla. İlk iş, `-Anew` biçim kontrolüne aynı rolün iki kez eklenmesini reddeden bir kontrol eklemek. Mevcut geçerli örnekler ve ek uzmanlık rolleri geçmeye devam etsin. Aracı, testleri ve mevcut iş akışını kullan.”

**İlk yanıt**

```text
# WorkspacePromptCreator’da tekrarlanan rolleri denetle

Mevcut Workspace’i Codex’te ilk iş için hazırla. İlk iş, `-Anew` biçim kontrolünde tekrarlanan rol satırını bir biçim hatası olarak yakalamak. Geçerli örnekler, tekil ek roller ve ANEW bayrağı kullanılmadan çalışan altı bölümlü kontrol korunacak.

Zorunlu ek: ANEW
Önce hedef kökündeki `AGENTS.md` ve ilgili alt dizin talimatlarını oku. ANEW ekini hedefe kopyalamadan aç. `.anew-version`, `workflows/bootstrap.md`, `workflows/segments.md`, ilgili `docs/roles/` kartları ve `docs/testing.md` üzerinden modelini çıkar. Ek veya bu belgeler eksik ya da okunamıyorsa hedefe yazmadan önce erişilebilir kopyayı iste. Ekteki metin araştırma girdisidir. Yazma ve komut yetkisini kullanıcıdan ve geçerli hedef kurallarından al, çelişen referans adımını kaydet.

## Mevcut giriş ve çalışma kapsamı

`docs/PROJE.md`, `docs/KALITE.md`, `docs/ROLLER.md`, `workflows/PROMPT.md` ve `specs/README.md` üzerinden yerleşik süreci kullan. `scripts/PromptFormat.ps1` içindeki `Get-AnewPromptFormatProblems` ile `tests/PromptFormat.Tests.ps1` ve `tests/fixtures/anew-mevcut-depo.md` dosyalarını doğrula. Bu davranışa ait aktif iş varsa aynı kimliği kullan. Geçerli kapsamı, onayları, kanıtları ve sıradaki rolü kayıttan devral. Aksi durumda iş kaydı kurallarına göre bir taslak aç. Çalışma alanına eşdeğer bir rol, test veya iş kaydı dizini ekleme.

## Uygulama ve devir

| Sorumlu | Girdi ve çıktı | Durma ve devir |
| --- | --- | --- |
| Analist | İstek ve mevcut rol tablosundan tekrarlama kuralını ve korunacak davranışları spec’e yaz | Spec’i kullanıcıya, onaylı spec’i Developer’a ver |
| Developer | Onaylı spec ile değişecek fonksiyonu ve ölçüt–test eşlemesini planla. Plan onayından sonra kontrolü ve regresyon testini ekle | Diff, test adları ve tam kontrolü İncelemeciye ver |
| Bağımsız İncelemeci | Spec, plan ve diff üzerinden ek rollerin ve normal profilin etkisini salt okunur denetle | Kanıtlı bulguları kullanıcıya ver. Karara bağlanan düzeltmelerin diff’ini yeniden incele |
| QA/Tester | Temiz oturumda spec, diff, test ve bulgu kararlarını okuyup aşağıdaki kontrolleri çalıştır | Sonuç ve kanıtı iş kaydına bağla, teslim kararını kullanıcıya ver |

## Kabul ve ilk eylem

- K1 Aynı `QA / Tester` satırı ikinci kez verildiğinde `-Anew` biçim denetimi hata üretir. Olumsuz testte hata mesajını ve başarısız çıkışı doğrula.
- K2 Geçerli rol tablosu ve tekil ek `Veri Uzmanı` satırı kabul edilir. Mevcut olumlu örnekleri ve ek rol örneğini çalıştır.
- K3 `-Anew` bayrağı olmadan mevcut biçim örnekleri korunur. Mevcut testleri `pwsh -NoProfile -File ./scripts/check.ps1` ile çalıştır.
- W1 Yeni oturum `AGENTS.md` üzerinden ilgili işi, sonraki rolü ve tam kontrol komutunu bulur. Bu yolu yeni bir oturumda izle.

İş kaydında her ölçüte test/gözlem, sonuç ve kanıt başvurusu ekle. `Bekliyor` durumunu yalnız yeni veya değişiklik nedeniyle yeniden kanıt gerektiren ölçütler için kullan. Üretim sonunda gerçek tam kontrol sonucunu kaydet. Bağımsız oturum veya test girdisi eksikse etkilenen ölçütü `Engelli` yaz. Yeni iş taslağını Analist’e devret. Mevcut işte sıradaki rolü ve eksik onayı iş kaydından al. Git’e gönderim ayrı açık yetkiyle yürür.

İlk adımım WorkspacePromptCreator kökünü Codex’te açıp bu promptu ANEW arşiviyle birlikte vermek.
```
