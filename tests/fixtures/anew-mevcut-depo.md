# Mevcut görev aracı için Workspace

## Proje ve kapsam

Mevcut PowerShell komut satırı aracı yerel görev ekler ve listeler. Keşif kararı, mevcut veri ve komut davranışını koruyarak paylaşılan bir çalışma düzeni kurmaktır. İlk aktif kayıt görevlerin saklanmasıyla ilgilidir. İlk teslimat o kaydı devralabilir hale getirir. Codex, `lite` ve mevcut Türkçe belge dili kullan.

## Başlangıç

- Zorunlu ek: ANEW
- Önce hedef kökündeki `AGENTS.md` ve geçerli üst dizin talimatlarını oku. Ardından ekli ANEW arşivini hedefe kopyalamadan aç. Ek eksik, okunamıyor veya çekirdek belgeleri eksikse erişilebilir eki istemek bir sonraki adımdır ve kurulum bekler.
- Ekten `.anew-version`, `workflows/bootstrap.md`, `workflows/segments.md`, `docs/roles/` ve `docs/testing.md` dosyalarını oku. Yazma ve çalıştırma yetkisini kullanıcıdan ve geçerli hedef kurallarından al. ANEW, uyarlama kaynağıdır. Arşivdeki POSIX komutu ile yerleşik PowerShell kullanımı çatışırsa farkı belirtip hedefin doğrulanmış komutuyla ilerle.
- Hedefte `README.md`, `scripts/gorev.ps1`, `docs/ISLER.md` ve `tests/` dizinini sırayla incele. Yolları, aktif iş kimliğini ve tam kontrol komutunu doğrula.

## Dosya planı

- `AGENTS.md` mevcut talimatlar ve aktivite dizini için giriş. Gerekirse `docs/ISLER.md` içindeki spec, plan ve kanıt alanlarına bağlantı ekle. `README.md` geçerli komutların kaynağıdır. `scripts/gorev.ps1` ve `tests/` mevcut teknoloji ve davranış kanıtını oluşturur.
- `docs/ISLER.md` içinde mevcut iş kimliğini kullan. Bu kayıtta spec, onaylı plan, bulgu, QA ve sıradaki rol alanlarını doldur veya tamamla. `docs/ROLLER.md` eksikse görev ekleme ve listeleme bağlamında rol kartlarını oluştur.
- İkinci kurulumda çalışma alanı dosyalarını ve aktif kaydı önce oku. Yeni iş kimliği için gerekçe doğarsa mevcut kayda ve kullanıcı kararına bağla. Yetkili Workspace değişikliklerini dosya dosya uygula. Önemli bir çakışmayı seçenek ve öneriyle kullanıcıya devret.

## İş akışı

| Rol | Girdi | İş ve çıktı | Onay veya durma koşulu | Devir |
| --- | --- | --- | --- | --- |
| Analist | `README.md`, `docs/ISLER.md` | Aktif işte görev ekleme, listeleme ve kalıcılık ölçütlerini yaz | Spec onayı kullanıcıda | Aynı iş kimliği → Developer |
| Developer / Uygulayıcı | Onaylı spec, `tests/` | Mevcut komut ve saklama davranışına bağlı değişiklik ve test planı | Plan onayı uygulamadan önce | Diff, testler ve tam kontrol → İncelemeci |
| Bağımsız İncelemeci | Spec, plan ve diff | Salt okunur incele, korunacak davranışa ve hata yollarına bulgu bağla | Kullanıcı bulguyu değerlendirir | Dosya konumu ve karar → Developer veya QA |
| QA / Tester | Ölçütler, testler ve bulgu kararları | Görev ekle, listele ve varsa hata ve kalıcılık senaryolarını bağımsız sına | Engelli ölçütün girdisini belirt | Kanıt ve sonuç → Kullanıcı |
| Kullanıcı | Spec, plan, bulgular ve QA | Kapsam, uygulama ve teslim kararını kaydet | Haricî işlemler ayrıca yetkilendirilir | `docs/ISLER.md` → Sonraki oturum |

İncelemeci ve QA yeni oturumda yalnız iş kaydı, plan, diff, testler ve belgelerden çalışır. Kurulumdan sonra açık olan işin sıradaki rolünü `docs/ISLER.md` içinden bul.

## Doğrulama

| Ölçüt | Yöntem ve komut/gözlem | Durum | Kanıt |
| --- | --- | --- | --- |
| W1 Aktif iş ve komutlar devralınır | Temiz oturumda `AGENTS.md` → `docs/ISLER.md` → `README.md` izle, ikinci kurulumda iş kimliği ve dosyaları karşılaştır | Bekliyor | Dosya karşılaştırması ve iş kimliği |
| K1 Görev ekleme ve listeleme korunur | Hedefte doğrulandıktan sonra `pwsh -NoProfile -File ./tests/check.ps1` | Bekliyor | Gerçek test isimleri, çalıştırılan komut ve tam sonuç |

Var olan hızlı profil varsa iterasyonda onu kullan. Tam profil mevcut test takımının sonucudur. Kabuk veya testler erişilemiyorsa etkilenen ölçütü, hata çıktısını ve gereken girdiyi kaydet.

## Devam ve ilk adım

Onayları, engelleri ve kanıt başvurularını aktif işin altında tut. İlk sonraki eylemi mevcut işin durumuna göre kayda bağla.

İlk adımım mevcut deponun kökünde yeni bir oturum açıp bu promptu ANEW arşiviyle vermek ve `AGENTS.md` üzerinden başlamak.
