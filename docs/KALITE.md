# Kalite ve kabul ölçütleri

Bu deponun tam kontrolü `pwsh -NoProfile -File ./scripts/check.ps1` komutudur. `-Hizli` yapısal kontrolleri çalıştırır. Tam profil, olumlu ve olumsuz biçim örneklerini de çalıştırır ve yayın kanıtı olarak kullanılır. `-PromptPath` UTF-8 iç metni ayrıca sınar. İsteğe bağlı dış kopyalama çiti bu dosyaya dahil edilmez.

| Ölçüt | Kanıt |
| --- | --- |
| Kökten yeni oturum başlayabiliyor | `AGENTS.md` bağlantıları çözülür. Oturum ilk belgeleri, ilgili iş kaydını ve bir sonraki adımı bulur. |
| İki girdi türü kapsanıyor | Yeni fikirde küçük dosya seti ve açık kararlar. Mevcut depoda gerçek yollar, yerleşik komutlar ve devam kaydı. Bu iki senaryoyu ayrı değerlendir. |
| Tek çıktı biçimi ve ilk adım | `-PromptPath` altı bölümü sıralı ve dolu bekler, tekrar ve eksik son adımı yakalar. |
| Yetkiler ve alternatifler doğru | İncelemeci önemli bir belirsizlikte seçenek ve öneriyi, arşiv talimatında kaynak ile yetki ayrımını ve gönderim yetkisini denetler. |
| Kanıt gerçek ve tekrar üretilebilir | Doğrulayıcı komutun kaynağını, uygun kabuğu ve bildirilen sonucu denetler. Çalışmamış kontrol için eksik girdiyi kaydeder. |

Betik bağlantıları, beceri seçimini, salt okuma rol ayarını ve metin biçimini denetler. Geçerli hedef kurallarını, teknik iddiaları ve bağımsız oturumun gerçekten ayrıldığını incelemeci doğrular. Kurulum promptunun hedefte çalıştırılması için kullanıcı yetkisi gerekir. Başarısız testte hatayı koru, testin beklentisini doğrula ve sorunu düzelt. Kayda komut, sonuç ve varsa sürüm bağlantısını ekle.
