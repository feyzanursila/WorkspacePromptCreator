# Yerel görev aracı için çalışma alanı kurulumu

## Proje ve kapsam
Örnek mevcut depo görev ekleme ve listeleme için bir Python komut satırı aracıdır. İlk teslimat mevcut komutların korunması ve yeni oturumun aynı kontrolü çalıştırabilmesidir. Veri biçimi, paketleme ve yayın kapsam dışıdır. Codex, lite ve projenin Türkçe belge düzeniyle çalış.

## Başlangıç
Hedef kökte AGENTS.md, README.md ve pyproject.toml dosyalarını sırayla aç. Devam eden iş için docs/ISLER.md satırlarını ve ilgili planı oku. Kuralları depo dışında verilen örneklerden ayır.

## Dosya planı
AGENTS.md içindeki mevcut yönlendirmeyi koru. docs/ISLER.md aktif iş, onay ve sonraki adım için. README.md içindeki geliştirme komutunu yeniden kullan. Ayrı bir test yapılandırması açma.

## İş akışı
Devam eden işi bul ve kabul ölçütünü onaylat. Planı dosyaya kaydet, veri biçimi değişikliği istenirse alternatif ve öneriyle kullanıcıya dön. Onaylı kapsamı uygula. Bağımsız incelemeciye ölçütleri, diff'i ve kontrol sonucunu ver.

## Doğrulama
Örnek README ve CI için tam kontrol python -m unittest discover -s tests komutudur. Hedefteki yeni oturum komutu tekrar doğrulayıp çalıştırmalı. Görev ekleme ve listeleme ölçütlerini ilgili test adlarıyla eşle. Bu örnekte hedef test çalıştırılmadı.

## Devam ve ilk adım
Geçerli kapsamı ve sonraki işi docs/ISLER.md dosyasında tut. Komut çalışmıyorsa Python sürümünü ve test girdilerini kontrol et. Hedefe gönderim için ayrı kullanıcı yetkisi al.

İlk adımım mevcut deponun kökünü Codex'te açıp AGENTS.md dosyasından başlamak.
