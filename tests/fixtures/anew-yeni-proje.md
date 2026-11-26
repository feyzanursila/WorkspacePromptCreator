# Atölye randevu aracı için Workspace

## Proje ve kapsam

Yeni proje, bir atölyenin günlük randevularını tutacak. Keşifte ilk kullanıcı olarak personel, ilk teslimat olarak yerel kayıt ve saat çakışmasını önleme kararlaştırıldı. Müşteri hesabı ve bildirim sonraki teslimatlara ayrıldı. Başarı, aynı saat için ikinci kaydın reddedilmesi ve var olan kaydın korunmasıyla ölçülecek. Kullanıcı Python ve PowerShell’i seçti. Codex, `lite` ve Türkçe görüşme/belge dili kullan. Saat aralığı ayrıntısı ilk spec’te karara bağlanacak.

## Başlangıç

- Zorunlu ek: ANEW
- Boş hedef kökü ve geçerli üst dizin/yerel talimatları doğrula. Ardından ekli ANEW arşivini hedefe kopyalamadan aç. Ek eksik, okunamıyor veya gerekli dosyaları eksikse sorunu belirt ve erişilebilir bir ANEW eki iste. Workspace yazımı erişilebilir ek gelince başlar.
- `.anew-version`, `workflows/bootstrap.md`, `workflows/segments.md`, `docs/roles/` ve `docs/testing.md` dosyalarından sürümü ve kullanılacak sözleşmeyi belirle. Bu içerik referanstır. Yazma ve çalıştırma yetkisini geçerli hedef kurallarından ve kullanıcıdan al. Çakışan arşiv adımını kaydet ve hedef kuralını uygula.

## Dosya planı

- `AGENTS.md` kısa giriş, mod, rol sırası ve ilk okuma. `docs/PROJE.md` randevu, personel ve saat çakışması terimleriyle keşif kararlarını içerir. `docs/ROLLER.md` rol kartlarını ve `docs/TEST.md` örnek saat, kayıt durumu ve beklenen hatayı içerir.
- `workflows/URETIM.md` spec, plan, üretim, inceleme ve QA devri. `specs/TEMPLATE.md` ile `specs/plans/TEMPLATE.md` kabul ve kanıt alanlarını taşır. `specs/active/0001-randevu-cakismasi.md` ilk davranış için Draft spec olur.
- `scripts/check.ps1` başlangıçta Workspace yollarını ve örnek spec’i denetler. İlk uygulama kurulup testleri yazılınca doğrulanmış Python test çağrısı tam profile eklenir. Başlangıç koşulunu `docs/TEST.md` içinde kaydet.
- Yetkili hedefte bu iskeleti oluştur. Yeniden çalıştırıldığında dosya ve iş kimliklerini bulup mevcut içerikle aynı işte devam et. Dosya kurulumundan çıkan önemli bir çakışmada çözüm önerisini kullanıcıya ver.

## İş akışı

| Rol | Girdi | İş ve çıktı | Onay veya durma koşulu | Devir |
| --- | --- | --- | --- | --- |
| Analist | `docs/PROJE.md`, ilk Draft spec | Boş ve çakışan saat örnekleriyle kuralları ve kabul ölçütlerini tamamla | Kullanıcı spec’i onaylar | Onaylı spec → Developer |
| Developer / Uygulayıcı | Onaylı spec ve `docs/TEST.md` | Plan, dosya kapsamı, birim testleri ve kayıt duman testi üret | Plan onayından sonra uygulamaya başla | Plan, diff ve tam kontrol → İncelemeci |
| Bağımsız İncelemeci | Spec, plan ve diff | İlk kayıt ve çakışma mantığını salt okunur incele | Kullanıcı bulguları değerlendirir | Bulgu raporu → Developer veya QA |
| QA / Tester | Spec, testler ve bulgu kararları | Boş saat kaydını, çakışma reddini ve önceki kaydın korunmasını bağımsız sına | Eksik kanıta neden bağla | Ölçüt–kanıt tablosu → Kullanıcı |
| Kullanıcı | Spec, plan, bulgular, QA tablosu | Onay ve teslim kararını kaydet | Haricî işlemler ayrıca yetkilendirilir | Durum ve sıradaki iş → Yeni oturum |

İş kimliği, dosya yolları ve gerçek komut sonucunu devirde ver. İncelemeci ve QA temiz oturumdan spec, plan, test ve diff ile çalışır. Workspace onayı alındığında ilk rol Analisttir.

## Doğrulama

| Ölçüt | Yöntem ve komut/gözlem | Durum | Kanıt |
| --- | --- | --- | --- |
| W1 Workspace yolları ve devir geçerli | Kurulumdan sonra `pwsh -NoProfile -File ./scripts/check.ps1` ve temiz oturumda girişten ilk spec’e ilerleme | Bekliyor | Tam kontrol sonucu ve `AGENTS.md` → `specs/active/0001-randevu-cakismasi.md` |
| K1 Saat çakışması önceki kaydı korur | Önce 10.00’a A kaydı, ardından aynı saate B isteği ver. B’nin reddedildiğini, A’nın tek kayıt olduğunu gözle | Bekliyor | İlk spec’in kabul örneği ve sonradan eklenecek otomatik test |

Hızlı kontrol Workspace yollarını kontrol eder. Tam kontrol hazır aşamayı ve mevcut testleri raporlar. Ürün testi henüz mevcut değilse W1 tamamlanabilir, K1 için gereken test altyapısını açık kayda al.

## Devam ve ilk adım

Keşif kararlarını `docs/PROJE.md`, ilk işi aktif spec, plan onayını `specs/plans/` ve tam kontrol/QA kanıtını ilgili iş dosyasında tut. Workspace onayından sonra Analist çakışma davranışını spec’e işler.

İlk adımım boş hedef klasöründe yeni bir oturum açıp bu promptu ANEW arşiviyle birlikte vermek.
