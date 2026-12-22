# Root & Play Integrity Gizleme Rehberi (`ginkgo` — Project Infinity-X 3.12 Android 16)

> **Önemli XDA Bulgusu:** Official Project Infinity-X 3.12 stok kerneli (`4.14.357-openela-perf`, non-GKI) **KernelSU desteği olmadan** derlenmiştir (`CONFIG_KSU` kapalı). Bu yüzden resmi olarak önerilen ve en sorunsuz yöntem **Magisk v31.1**'dir! *(Tüm dosyalar USB bellekteki `ginkgo-flash/root-and-integrity/` klasöründe offline hazır!)*

---

## Adım 1: Magisk v31.1 Kurulumu (İlk Başarılı Açılıştan Sonra)

### Yöntem A — OrangeFox Üzerinden (Hızlı)
1. USB'deki `Magisk-v31.1.apk` dosyasının kopyasını `Magisk-v31.1.zip` olarak adlandır.
2. Telefonu Recovery'ye al (**Güç + Ses Açma**), **ADB Sideload** aç ve flaşla:
   ```bash
   adb sideload "$USB/root-and-integrity/Magisk-v31.1.zip"
   ```
3. Yeniden başlat, telefona `Magisk-v31.1.apk` dosyasını kur ve aç (ek kurulum isterse onayla).

### Yöntem B — `boot.img` Yamalama (En Temiz)
1. ROM `.zip` dosyasından `boot.img` çıkarıp telefona at.
2. `Magisk-v31.1.apk` kur → **Yükle → Bir dosya seç ve yama** → `boot.img` seç.
3. Oluşan `magisk_patched-*.img` dosyasını PC'ye al ve Fastboot ile flaşla:
   ```bash
   fastboot flash boot magisk_patched-*.img
   fastboot reboot
   ```

---

## Adım 2: Magisk Gizleme & Play Integrity Modülleri

1. Magisk Ayarları → **Magisk uygulamasını gizle** (rastgele bir isim ver).
2. Magisk → **Modüller → Depolamadan yükle** sırasıyla USB'deki (`ginkgo-flash/root-and-integrity/`) şu 3 modülü kur:
   - `ReZygisk-v1.0.0-release.zip` *(Zygisk altyapısı — Magisk'in kendi Zygisk'ini kapalı bırak)*
   - `PlayIntegrityFork-v19.zip` *(Play Integrity spoof)*
   - `Tricky-Store-v1.4.1-245-72b2e84-release.zip` *(Bootloader kilidi gizleme / `DEVICE` & `STRONG` integrity)*
3. Cihazı yeniden başlat.

---

## Adım 3: Banka Uygulamaları & Doğrulama

1. `Play Integrity API Checker` ile test et (`BASIC` + `DEVICE` yeşil olmalı; güncel keybox ile `STRONG` da geçer).
2. `/data/adb/tricky_store/target.txt` içine `com.google.android.gms`, `com.android.vending` ve kullanacağın banka uygulamalarının paket adlarını ekle.
3. Banka uygulamalarını **ilk kez açmadan önce** gizleme/Reddetme Listesine (DenyList) ekle. Eğer bir banka root tespit ederse uygulamanın verilerini temizleyip gizleme listesine aldıktan sonra tekrar aç.

---

## Opsiyonel Not: İleride KernelSU-Next İstersen
- Stok 4.14 kernelde **KernelSU-Next v3.4.2+ ÇALIŞMAZ** (manual hook desteği 3.4.2'de kaldırıldı, 4.19+ kernel ister).
- Özellikle KernelSU-Next istersen XDA konusu `4810498` (`Jan86`) üzerinden v3.12 için derlenmiş `boot-ginkgo-InfinityX-v3.12-KSUN-v3.4.0.img` + **KernelSU-Next Manager v3.4.0-legacy** kullanmalısın.

## Kamera Bonusu (`ginkgo`)
- Güncel A16 Infinity-X'te stok MIUI Camera bulunmuyor. En iyi 48MP / gece çekimi / 1080p-4K video için **`ginkgo` uyumlu GCam (LMC 8.4 veya BSG)** + `ginkgo` XML config kurmanı öneririz.
