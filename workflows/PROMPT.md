# Kurulum promptu iş akışı

Üretici, [üst promptu](../prompts/ust-prompt.md) kullanarak tek bir kurulum promptu üretir. Kullanıcı promptu ve zorunlu ANEW ekini verdiği yeni hedef oturumunda Workspace kurulumu başlar.

## Keşif ve karar

Önce [üst prompttaki](../prompts/ust-prompt.md) teslimat niyetini belirle. Doğrudan iş çıktısı, yeni kurulum ve mevcut işe devam için oturumun teslimatını ve uygulama yetkisini ayrı yaz. Yeterli girdide doğrudan ilerle. Kısmi yanıtta alınmış kararları ve kalan soru hakkını koru.

Üç soru hakkını görüşmenin tamamında say. Yerel okuma yetkisi açık ve dosya adı bilinmiyorsa dosya keşfini hedefin ilk kontrolüne taşı. Okuma yasaksa hedef yalnız izinli girdiler ve bağımsız işlerle ilerler. Kullanıcı kararları hedefte tekrar sorulmaz.

1. Konuyu, hedef kökü ve varsa ekleri belirle. Mevcut hedefte önce geçerli talimatları, sonra giriş belgelerini, manifest veya araç ayarlarını, testleri, CI ve ilgili iş kayıtlarını incele. Kullanıcı niyetini, hedefteki gerçekleri ve ANEW örneklerini kaynaklarıyla kaydet. ANEW üreticiye de verilmişse sürümü ve işe yarayan bölümleri incele. Diğer durumda ekin gerçek sürümünü hedef oturumunda belirlet.
2. İlk teslimat ve doğrulama açısından seçenekleri kısa değerlendir. Önemli açık karar varsa anlayışını özetle ve toplam en fazla üç kısa soru sor. Uygun sorularda 2–3 anlamlı şık, önerin ve kısa gerekçe ver. Şık seçme aracı varsa kullan, yoksa harfli seçenekleri göster. Serbest yanıtı kabul et ve cevabı bekle. Girdi yeterliyse doğrudan plan, yazım ve teslim aşamalarına geç.
3. Kullanıcı kararlarını ilk teslimata, sorumluya, dosya planına veya kritik davranışın testine bağla. Düşük etkili, geri alınabilir tercihleri varsayım olarak yaz. [Örnek konuşmalar](../prompts/ornekler.md) iki doğrudan yanıtı ve kararla tamamlanan bir akışı gösterir.

Örneğin “Yerel randevu aracı” için yalnız personelin kullanacağı bir akış tek takvim ve çakışma testi gerektirebilir. Hastalara açılan akışta buna randevu talebi, erişim ve uçtan uca kullanıcı akışı da eklenir. Seçim dosya planına, rol kartlarına ve kabul ölçütlerine yansır.

## Plan, yazım ve teslim

| Aşama | Çıktı ve giriş koşulu |
| --- | --- |
| Plan | Keşif tamamlanmış, önemli açık kararlar cevaplanmış. Yeni veya mevcut hedefe göre kısa dosya planı, rol/devri, kalite ölçütü ve kanıtı hazırla. Mevcut karşılıkları, oluşturulacak dosyaları ve hedefte doğrulanacak öğeleri işaretle. |
| Yazım | Kapsam, proje bilgileri ve varsayımlarla tek taslak yaz. Kararlar, zorunlu ANEW eki, hedef okuma sırası, Workspace teslimatı, rol devri, ölçüt ve kanıt taslakta yer alır. Küçük iş için kısa maddeler, kapsamlı dosya kurulumu için [altı bölümlü şablon](../prompts/kurulum.md) kullanılabilir. |
| İnceleme | Düşük riskli, geri alınabilir işte kaynak, yetki ve teslimatı kısa özdenetimle karşılaştır. Risk, geçerli hedef kuralları veya kullanıcı talebi bağımsızlık gerektirirse istek, karar özeti, kaynak başvuruları ve taslağı salt okunur incelemeciye devret. Etkili bir bulguda kullanıcı karar verir ve düzeltme yeniden incelenir. |
| Doğrulama | [Kabul sözleşmesini](../docs/KALITE.md) ve ilgili [davranış senaryosunu](../tests/DAVRANIS.md) kullan. Bağımsızlık gereken işte doğrulayıcı dosyadan çalışır. Altı bölümlü çıktı seçilmişse biçim kontrolünü de çalıştır. Çalıştırılmamış hedef kontrolünün durumu ve gereken girdi yazılır. |
| Teslim | Sonucu tek kopyalanabilir blok olarak sun. Son satır hedef araçta promptu ANEW ekiyle kullanacak kişinin ilk eylemidir. |

Hedef oturumda yeni karar gerektiğinde yalnız o kararı sor. Mevcut hedefte geçerli dosyaları ve komutları yeniden kullan, aynı işe ait aktif kaydı sürdür. Yeni projede konuya hizmet eden küçük ama tam bir iskelet kur. Engelleri ve bağımsız inceleme sınırını [kurtarma akışına](KURTARMA.md) göre kaydet.
