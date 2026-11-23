# Kurulum promptu iş akışı

Prompt hazırlama ile hedefte kurulumu yürütme iki ayrı işlemdir. Bu akışın teslimatı [tek bir prompttur](../prompts/kurulum.md).

| Aşama | Giriş ve iş | Çıktı ve sıra |
| --- | --- | --- |
| Analiz | Kullanıcı fikri, hedef depo veya arşiv verir. Önce geçerli talimatları bul. Sonra işe etki eden giriş belgeleri, manifestler, CI ve komutları incele. Yerleşik hedefi arşivdeki örneklerden ayır. | Amaç, kullanıcı, ilk teslimat, kapsam dışı işler, dil/mod, ekip, teknoloji, mevcut komutlar ve kaynakları. Önemli açık kararda kullanıcıya dön. |
| Plan | Hedef ve kapsam belli. Mevcut dosyaların karşılığını bul. Gerekiyorsa uygulanabilir seçenekler, öneri ve etkisini göster. | Kısa dosya planı, onay yüzeyleri, rol ve ölçüt–kanıt eşlemesi. Yetki veya mimari belirsizse açık karar bekle. |
| Yazım | Kullanıcı kapsamı vermiş veya onaylamış. Düşük etkili kararların varsayımı belli. | Proje bilgileriyle doldurulmuş tek taslak. Başka bir sohbet gerektirmeyen dosya yolları ve ilk somut adım. |
| İnceleme | Taslak, hedef özeti ve kaynaklar mevcut. | Bağımsız incelemeci kapsam sapması, uydurma komut, gereksiz dosya, belirsiz yetki ve sahipsiz adım için kanıtlı bulgu döndürür. Önemli bulguda kullanıcı karar verir, düzeltme tekrar incelenir. |
| Doğrulama | İncelenmiş güncel taslak ve kabul ölçütleri var. | Ölçüt başına kanıt. Hedefte çalıştırılmamış kontrolün nedeni ve gereken girdi. Hazırsa kullanıcıya tek kopyalanabilir blok, sonunda hedefte yapacağı ilk adım. |

Mevcut depoda aynı belgeleri ve komutları yeniden kullan. İlgili aktif kayıt varsa devam et. Yeni projede ilk teslimat için küçük dosya seti öner. Henüz seçilmeyen yığın için yalnız gereken karar ve öneriyi yaz. Var olmayan dosyaları “oluşturulacak”, görülmemiş dosyaları “doğrulanacak” olarak ifade et.

Hedefin temel amacı veya sahipliği belirsizse en çok 1–3 kısa soru sor. Yanıt beklerken bağımsız kaynak incelemesini sürdür. Karar alınmadan bağımlı işi uygulama. Haricî işlemler için mevcut kullanıcı yetkisini kontrol et. [Engel ve sapma rehberine](KURTARMA.md) göre ilerle.
