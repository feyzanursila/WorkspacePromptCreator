# ANEW v1.16 referans analizi

Kaynak, kullanıcının verdiği `anewshowcase1-main.zip` arşividir. `.anew-version` ve `CHANGELOG.md` aynı sürümü gösterir. Arşivde Git geçmişi veya `scripts/check.conf` bulunmaz. `AGENTS.md` yapılandırılmamış şablon durumundadır. Codex adaptöründeki 12 becerinin tamamı açık çağrıya ayarlıdır. Bulgular dosya incelemesine dayanır. Referans betikleri bu ortamda çalıştırılmamıştır.

## Sistemin nasıl çalıştığı

1. **Bağlam girişte, ayrıntı ilgili dosyada.** `AGENTS.md` kalıcı ilkeleri ve yönlendirmeyi tutar. `workflows/bootstrap.md` dil, mevcut depo, mimari, kapsam ve test düzenini belirler. Sonraki oturum gerçeği sohbetten taşımak yerine dosyalardan geri kazanır. WorkspacePromptCreator’da bu yüzden ilk okuma sırası hedefin geçerli talimatlarıyla başlar ve aynı bağlam iki belgede tutulmaz.
2. **Başlangıç koşulu, onay, çıktı ve devir.** `workflows/segments.md` analiz, plan, üretim, inceleme ve doğrulamayı birbirinden ayırır. Aktif spec yeniden kullanılır. Onaylı spec planı, insanın kaydedilmiş plan onayı uygulamayı açar. `lite` modunda görevler zincirlenebilir, karar noktaları korunur. `strict` modunda roller ayrı oturumlardadır. Buradaki eşdeğer, hedef kök ve kapsam netleştikten sonra dosya planı, taslak, bağımsız inceleme ve doğrulama üretmektir. Kullanıcının açık kapsam talimatı tekrar sorulmaz.
3. **Öneri ve sorun bildirme.** `prompts/clarify.md`, `prompts/review.md` ve `prompts/recovery/` belirsizliği, bulguyu veya tıkanmayı gerekçe ve seçenekle birlikte bildirir. Ortada çelişen manifest ve CI komutu varsa hangi dosyanın fiilen kullanıldığı incelenir. Doğrulanamayan tespit açık kalır. Buradaki eşdeğer, her önemli karar veya engelde etkiyi, seçenekleri, gerekçeli öneriyi ve sıradaki karar sahibini göstermektir.
4. **Bağımsız inceleme ve insan kararı.** `docs/roles/` ve `prompts/verify.md` üretici ve doğrulayıcı sorumluluklarını ayırır. İncelemeci diff ve spec'ten bulgu üretir. Bir insan bulguyu düzeltme, kapatma ya da araştırma kararıyla sonuçlandırır. Doğrulayıcı sonuçları ölçütle eşler. WorkspacePromptCreator’da dört rol kartı var. İncelemeci ve doğrulayıcı dosyadan çalışır. Kullanıcı kapsamı, etkili değişiklikleri ve haricî yetkiyi belirler.
5. **Tek kontrol sözleşmesi.** `scripts/check` tam ve hızlı profilleri ayırır. `scripts/doctor --strict` ve `scripts/selftest` depo sözleşmesiyle test aracının davranışını sınar. `scripts/residue` süreç ve bellek kalıntısını ölçer. Burada aynı amaca tek PowerShell giriş noktası, hızlı yapısal denetim ve hata yolunu da sınayan tam test karşılık gelir. Çalışma alanı kontrolü ağ, servis veya haricî çalışma dosyası gerektirmez. Kaynak arşivdeki boş yapılandırma için CI uygulama kontrolünü atlar.
6. **Kanıt ve kuralın denetim düzeyi.** `ANEW-0004` yazılı kuralı, betik doğrulamasını ve araç tarafından mekanik engellemeyi ayırır. `ANEW-0006` kopya log yerine komut ve kanıt başvurusunu saklar. Burada promptun bölümlerini test etmek mümkündür. Hedef projeye uyarlamanın doğruluğu, yaklaşımın orantısı ve kullanıcının kimliği için dosya temelli bağımsız inceleme gerekir. Salt okuma yalnız desteklenen çalışma ortamında araç tarafından sağlanır.
7. **Değişiklik, hafıza ve sınırlar.** `workflows/change-request.md` etkiye ve korunacak davranışa bakar. `ANEW-0010` şablon kararları ile proje kararlarını ayırır. Tamamlanmış spec'ler korunur. WorkspacePromptCreator bakım kayıtlarında değişiklik gerekçesi ve kabul ölçütleri dosyada kalır. Yeni hedef için gerekli en küçük dosya seti önerilir. Bir prompt yazma isteği, hedef depoya yazma veya GitHub'a gönderme yetkisi vermez.
8. **İnce araç bağlantısı.** `adapters/codex/` becerileri çekirdekteki iş kurallarına işaret eder. Bu depodaki tek Codex becerisi de girişe ve iş akışına yönlendirir. Rol tanımları komutlara bağlanır ve git dışı kullanıcı verisi bu adaptörlere girmez.

## Uyarlama kararları

| Yaklaşım | WorkspacePromptCreator'daki yeri | Denetim veya kanıt |
| --- | --- | --- |
| Tek kısa giriş, bağlamı tekrar kullanma | `AGENTS.md`, [proje bağlamı](PROJE.md), [iş kayıtları](../specs/README.md) | Bağlantı kontrolü ve yeni oturum senaryosu |
| Kademeli üretim ve kullanıcı onayı | [İş akışı](../workflows/PROMPT.md) | Dosya devri, onay kaydı ve prompt incelemesi |
| Bağımsızlık ve gerekçeli bulgu | [Rol kartları](ROLLER.md) | Salt okuma rol ayarı ve tayin edilen oturum |
| Tek doğrulama komutu, iki profil | [Kalite sözleşmesi](KALITE.md) | Tam ve hızlı test sonucu |
| Engelde eyleme dönük alternatif | [Kurtarma](../workflows/KURTARMA.md) | Eksik yetki ve çalışmayan komut senaryoları |
| Küçük ve yeniden çalıştırılabilir kurulum | [Prompt şablonu](../prompts/kurulum.md) | Mevcut dosyanın korunması ve yeni proje için küçük dosya planı |

ANEW'deki çoklu platform adaptörleri, paket yol haritası ve ayrı süreç izleyicisi bu dosya tabanlı ilk teslimat için ek bakım gerektirir. PowerShell 7, Windows kullanıcı ortamında aynı çalıştırılabilir kontrolü GitHub Actions'ta da kullanmaya imkân verir. Hedef projelerin teknoloji yığını kendi dosyalarından belirlenir.
