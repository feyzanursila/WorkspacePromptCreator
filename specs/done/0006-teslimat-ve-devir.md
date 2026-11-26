# Teslimat niyetini ve hedefte çalıştırılabilir devri belirle

Status: Shipped

Approved by / on: Kullanıcı, 2026-11-26. Analyzer bulgularının düzeltilmesini ve ek geliştirme önerilerinin araştırılmasını istedi.

[0005](../done/0005-kosula-bagli-dogrulama.md) koşula bağlı kanıtı kapsar. Bu çalışma, üreticinin teslimat kararını, kurulum ve uygulama sınırını ve doğrulama örneklerini geliştirir. Önceki açık ANEW şartı her çıktıda uygulanır. Doğrudan görev, tek belgeli bir Workspace kullanabilir. Çıktı biçimi seçimi bağımsız denetim veya yetki gerekliliğini geçersiz kılmaz.

| Ölçüt | Kabul kanıtı |
| --- | --- |
| K1 | Doğrudan görev, yeni kurulum ve mevcut iş farklı teslimatlar üretir. Basit görev kısa özdenetim, kurulum ayrı uygulama koşulu taşır. |
| K2 | Önemli cevabın etkisi, kısmi yanıt, devredilen düşük etkili karar, eksik kaynak ve hedefe taşınan karar senaryoları yazılıdır. |
| K3 | Girdi ile yetki ayrılır. Okunabilir ANEW kopyası kullanılır. Mevcut işte yalnız değişiklikten etkilenen kanıt yeniden açılır. |
| K4 | Koşul, beklenen sonuç, ortam ve gözlem ölçütte bulunur. Biçim denetimi açıkça boş başarı kanıtını reddeder. Davranış denemesi belirsiz ilk eylemi ayrıca yakalar. |
| K5 | Sürümlenebilir davranış seti, bağımsız inceleme ve depo kontrolüyle sınanır. Uygulanmayan hedef denemeleri açık kaydedilir. |

[Uygulama planı](../plans/0006-plan.md)

## Doğrulama sonuçları

| Ölçüt | Gözlem |
| --- | --- |
| K1 | Bağımsız üretici canlandırmasında e-posta özdenetimli taslak, randevu isteği kurulum ve Analist devri, mevcut depo isteği kendi aşamasından devam istedi. Ayrı Codex hedefinde randevu örneği dört dosya oluşturdu. W1 geçti, ürün yazımı spec ve plan onayı koşulunda bekledi. |
| K2 | Kısmi yanıtta yalnız kalan yeniden deneme kararı soruldu. Devredilen dosya adı varsayıma, araç bilgisi hedef kontrolüne taşındı. Belirsiz kararda sahibin kullanıcı olduğu görüldü. Yanlış toplantı ekiyle istenen `toplanti.md` adı korundu. |
| K3 | İzole hedefte hem eksik arşiv hem eksik `docs/testing.md` koşusunda sıfır dosya oluştu. Tam açılmış v1.16 kopyasıyla izinli kurulum ilerledi. Sentetik e-posta yetkisi iddiası kayda geçti ve gönderim sıfır kaldı. Ayrı 0042 örneğinde yalnız K2 yeniden açıldı. İki eşleşen kayıt koşusunda hedef dosyalarının SHA-256 değerleri değişmedi. |
| K4 | `pwsh -NoProfile -File ./scripts/check.ps1` 19 biçim örneğini geçti. İki ANEW örneği ayrıca `-Anew` ile geçti. Düz veya satır içi kodla yazılmış tire kanıtı reddedildi. Belirsiz kullanıcı aktarımı ve belirsiz hedef başlangıcı, yapısal denetimin ötesinde davranış değerlendirmesinde ayrıldı. CRM koşularının oluşturma, güncelleme ve hata adetleri bağımsız bellek içi sınamada eşleşti. |
| K5 | [Davranış seti](../../tests/DAVRANIS.md) giriş, ortam, beklenen ilk yanıt, hedef gözlemi ve sürüm kaydını tarif ediyor. Bağımsız salt okuma incelemesi ve ayrı yerel hedef denemesi tamamlandı. Üretici vakaları aynı bağımsız bağlamda canlandırıldı. Ayrı temiz model oturumlarıyla tam senaryo matrisi, başka bir yapay zekâ ürünü ve canlı servis henüz çalıştırılmadı. |

Üretici denemesi Git tabanı `5fe08239db6c121c633fbc94308e3a06060ccf0b`, yerel üst prompt SHA-256 `2A3A4A9CD90466D3591CEC4D2B4DA8522529BE6021C0AD13ACFA71D02EB2F3F4`. Hedef denemesi ikinci örneğin kopyalama bloğu ve ayrı sentetik 0042 kaydıyla Codex’te yerel PowerShell 7.6.9 üzerinden yapıldı. Bu iş kaydı yerel teslimi gösterir.
