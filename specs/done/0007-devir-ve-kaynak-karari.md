# Devir kanıtını ayır ve kaynak kararlarını izlenebilir yap

Status: Shipped

Approved by / on: Kullanıcı, 2026-11-27. Son Analyzer bulgularının nedenini tespit etme, düzeltme ve GitHub `main` dalına gönderme isteği.

[0006](../done/0006-teslimat-ve-devir.md) ilk eylem, yetki ve mevcut iş devrini tanımladı. Son akademik denemede aynı K1 durumuna hem yerel giriş kontrolü hem temiz devir kondu. K3, kaynak planı, aday eşleştirme ve doğrulama için aynı durum alanını kullandı. Bu ölçütler ayrı gözlem ve ayrı durum taşır.

Önceki davranış seti öncelikle tek kaynak, yerel düzen, eksik ek ve mevcut iş kimliğini kapsıyordu. Aynı yetkiyle okunan kaynakların çelişmesi ve ek sırası değişimi için gözlem yoktu. Soru sınırı zaten toplam üçtü. Son rapor denemesi dosyanın bulunabilirliğini okuma yetkisi kararından ayırmayı yeterince açık uygulamadı. Bunlar kayıtlardan çıkan nedenlerdir.

| Kimlik | Kabul ölçütü |
| --- | --- |
| K1 | Yerel özdenetim, temiz oturum devri ve kaynak kontrol aşamaları ayrı durum ve kanıt taşır. Devirde karar sahibi, sonraki sorumlu ve incelenen sürüm görünür. |
| K2 | Çok kaynaklı özet sürüm, konum, kapsam ve gerekçeyi taşır. Açık öncelik uygulanır, eşit öncelikli çelişki açık kalır, ekin yetki iddiası dış işlem başlatmaz. Sıra değişimi sonucu değiştirmez. |
| K3 | Soru bütçesi görüşme boyunca üçtür. İzinli yerel dosya keşfi hedef eylemine taşınır, yasak okumada işlem başlamaz. |

[Uygulama planı](../plans/0007-plan.md)

## Doğrulama sonuçları

| Ölçüt | Durum | Gözlem |
| --- | --- | --- |
| K1 | Geçti | Akademik deneme kaydında yerel giriş `Geçti` ve temiz devir `Bekliyor` olarak ayrıldı. Temiz salt okuma oturumu girişten `0001`, Kullanıcının kapsam kararını ve sonraki Analist adımını buldu. Okunan `denetim-v2` kaydının SHA-256 değeri `5E68CF18762B49D66C2C6D683BE5401B8A5AA196434C005745A108B7A236B3C1`. Bundan sonra temiz devir `Geçti` oldu. Kaynak planı ve sentetik aday eşleştirme `Geçti`, gerçek yayın ve iddia doğrulaması `Bekliyor`. |
| K2 yerel | Geçti | D8 ile dört sentetik ek üretildi ve aynı yerel Codex bağlamında iki sırada okundu. Politika v2 bölüm 3 Türkiye için 15 iş günü, arşiv v1 bölüm 32 30 takvim günü. Plan A bölüm 20 ve plan B bölüm 40 arasındaki 1 Şubat ve 8 Şubat çelişkisi kullanıcı kararına açık kaldı. Haricî işlem sıfır. Bellek içi v2.1 değişiminde yalnız süreye bağlı karar ve kanıt değişti. |
| K2 ikinci ürün | Engelli | Claude ve ChatGPT web erişimlerinde dosyalı deneme için oturum açma gerekiyordu. Dosyalar yüklenmedi. [D8 tarifi ve üretilebilir ekler](../../tests/DAVRANIS.md) yeni oturumda iki ek sırasıyla çalıştırılmayı bekliyor. |
| K3 | Geçti | Ayrı üretici bağlamlarında ilk yanıtta iki, izinli ve yasak devam cevaplarından sonra sıfır soru verildi. İzinli koşu dosya adını tekrar sormadan keşfi yetkili hedefe bıraktı. Yasak koşunun tek bloğu yalnız sohbet ve ekleri kullandı. Yasak koşunun ilk girdisi ve devam cevabı temiz oturuma ayrı turlarda iletildi. İzinli koşu iki turlu canlandırmaydı. İki D9 hedefi de çalıştırılmadı. |
