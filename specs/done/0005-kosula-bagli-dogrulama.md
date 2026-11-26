# İşe ve ortama göre doğrulama ölçütlerini somutlaştır

Status: Shipped

Approved by / on: Kullanıcı, 2026-11-26. Geniş kapsamlı denemelerden sonra WorkspacePromptCreator’ı geliştirmeye devam etme isteği.

[0004 teslimini](../done/0004-kurulum-ve-kalite.md) izleyen denemede aynı entegrasyon girdisi hatasız koşuda üç, kalıcı hata koşusunda iki bilet üretti. Üst prompt her ölçütün hangi koşula ait olduğunu açık yazdırmalı. Veri analizi ve araç uyarlaması da yeniden çalıştırılabilir ölçütler taşımalı.

| Kimlik | Kabul ölçütü | Kanıt |
| --- | --- | --- |
| K1 | Aynı girdiyle farklı sonuç beklenen koşular ayrı ölçütler olur. Koşul, başlangıç, beklenen sonuç, yan etki ve kanıt açık yazılır. | Normal ve arızalı entegrasyon senaryolarının üretilen promptta karşılaştırılması. |
| K2 | Veri raporunda kapsam ve birim, tekrar ve geçersiz kayıt gösterimi, sayım ve toplam mutabakatı açıklanır. | Hatalı, yinelenen ve kapsam dışı satırları olan örnekten üretilen prompt ile kaynak verinin beklenen toplamı. |
| K3 | Sohbet ve dosya erişimli hedefler aynı işi uygun biçimde taşır. Simülasyon ve ölçülemeyen koşulun kanıt sınırı görünür. | Aynı işin iki hedef için üretilen promptları, canlı izin gerektiren entegrasyon ölçütü ve basit iş regresyonu. |
| K4 | Kopyalanabilir tek prompt, zorunlu ANEW eki ve yerleşik biçim kontrolü korunur. | Tam PowerShell kontrolü ve iki ANEW örneğinin ayrı denetimi. |

[Uygulama planı](../plans/0005-plan.md)

## Doğrulama sonuçları

| Kimlik | Sonuç | Gözlem |
| --- | --- | --- |
| K1 | Geçti | Üretici denemesinde `S1` ve `S2` için normal koşu iki yazım, `S2` yazım öncesi kalıcı hata koşusu bir yazım ve bir hata kaydı bekledi. `S1` yazım sonrası yanıt kaybı, dış anahtarla doğrulama ve ikinci yazımı önleme ölçütlerine bağlandı. Her koşunun kanıtı ayrı yazıldı. |
| K2 | Geçti | Bağımsız üretici denemesi 5 ham satırı, 2 dahil satırı ve tekrar, geçersiz tutar, ay dışı nedenleri için birer satırı ayrı gösterdi. Net `+30` birim bağımsız hesapla eşleşti. Bağımsız yerel örnekte 11 satırlık mutabakat betiği de yeniden geçti. |
| K3 | Geçti | Aynı toplantı isteği sohbet için tek kopyalanabilir çalışma belgesi, Codex için yerel giriş ve özet dosyası istedi. Önizlemesiz ortamda kesin sayfa ölçütü `Engelli`, kaynak kontrolü uygulanabilir kaldı. Basit e-posta kısa, tek belgeli çıktı verdi. Canlı erişim gerektiren ölçüt kendi gözlemine bağlı kaldı. |
| K4 | Geçti | Beş yeterli giriş ilk yanıtta birer `text` bloğu, birer zorunlu ANEW satırı ve somut ilk eylem verdi. Tam PowerShell kontrolü 16 testi geçti. Yeni ve mevcut hedef için iki ANEW biçim örneği ayrı geçti. |

Bağımsız incelemeci dışlama adetlerinin ve engellenen ölçütün daha açık yazılmasını istedi. Her iki düzeltmeyi yeniden inceleyip doğruladı. Yeni denemeler prompt çıktısını sınadı. Önceki yerel entegrasyonun sekiz testi yeniden geçti. Canlı servis, ayrı yapay zekâ ürünü ve gerçek sayfa önizlemesi bu çalışmada denenmedi.
