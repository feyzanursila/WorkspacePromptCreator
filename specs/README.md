# İş kayıtları

Bu kayıtlar WorkspacePromptCreator'ın kendi değişiklikleri içindir. Kullanıcıların hedef depo belgeleri yalnız yetkili hedefte oluşur.

| Yol | İçerik |
| --- | --- |
| `specs/active/NNNN-ad.md` | İstek, kapsam, kapsam dışı, numaralı kabul ölçütleri ve `Status: Draft` veya `Status: Approved` |
| `specs/plans/NNNN-plan.md` | Dosyalar, adımlar, riskler, ölçüt–kanıt eşlemesi ve `Approved by / on:` |
| `specs/plans/NNNN-handoff.md` | Son doğrulanmış iş, bekleyen karar, engel, dosyalar, sonraki adım ve sahibi |
| `specs/done/NNNN-ad.md` | Onayla teslim edilen `Status: Shipped` kayıtları |

Gerektiğinde ilgili dizini oluştur. Aynı işin kaydı varsa onu sürdür. Yeni numara aktif, tamamlanmış ve plan kayıtlarının en büyüğünden bir fazladır. Önemli değişiklikte spec ve plan onayını yazmadan uygulamaya geçme. Plan onayı alınca aktif kaydı `Status: In progress` yap. Teslim kararını kaydet, spec'i tamamlananlara taşı ve planı koru. Tamamlanmış bir karar değişirse eski kayda atıf veren yeni bir kayıt aç.
