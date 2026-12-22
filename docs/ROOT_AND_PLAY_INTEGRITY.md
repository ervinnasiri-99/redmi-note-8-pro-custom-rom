# Root & Play Integrity Gizleme Rehberi (`ginkgo` — Project Infinity-X 3.12 Android 16)

> **Birincil Seçim (En Temiz Banka Gizliliği):** **KernelSU-Next v3.4.0-legacy** (`Jan86` / `flashouselabs` özel `4.14` manual-hook `boot.img` + Manager `v3.4.0-spoofed_33294`).  
> **Yedek Plan:** **Magisk v31.1** + stok geri dönüş için **`boot-ginkgo-InfinityX-v3.12-stock.img`**.  
> *(Tüm dosyalar USB bellekteki `ginkgo-flash/root-and-integrity/` klasöründe SHA-256 doğrulamalı olarak offline hazır!)*

---

## Adım 1 (Birincil): KernelSU-Next v3.4.0-legacy Kurulumu

> ⚠️ **KRİTİK KURALLAR:**
> 1. Bu `boot.img` **YALNIZCA `ginkgo` + Project Infinity-X 3.12** içindir!
> 2. **Manager uygulamasını ASLA `v3.4.2+` sürümüne güncelleme!** (`v3.4.2+` manual hook desteğini kaldırdı ve 4.19+ kernel ister; `v3.4.0` build `33294` kullanılmalıdır.)

1. İlk ROM açılışı başarıyla tamamlandıktan sonra telefona USB'deki Manager APK'sını kur:
   ```bash
   USB="/media/$USER/Ventoy/ginkgo-flash"
   adb install "$USB/root-and-integrity/KernelSU_Next_v3.4.0-spoofed_33294-release.apk"
   ```
2. Telefonu Fastboot'a al (`adb reboot bootloader`).
3. **Önce Kalıcı Yazmadan Test Et (Güvenli Deneme):**
   ```bash
   fastboot boot "$USB/root-and-integrity/boot-ginkgo-InfinityX-v3.12-KSUN-v3.4.0.img"
   ```
   Telefon açılınca KernelSU-Next Manager'ı aç → **`Working — BUILT-IN (LEGACY)`** görünüyorsa her şey kusursuz!
4. **Kalıcı Olarak Flaşla:**
   ```bash
   adb reboot bootloader
   fastboot flash boot "$USB/root-and-integrity/boot-ginkgo-InfinityX-v3.12-KSUN-v3.4.0.img"
   fastboot reboot
   ```
5. *(Gerekirse Anında Stok Geri Dönüş)*:
   ```bash
   fastboot flash boot "$USB/root-and-integrity/boot-ginkgo-InfinityX-v3.12-stock.img"
   fastboot reboot
   ```

---

## Adım 2: Play Integrity & Banka Gizleme Modülleri

KernelSU-Next Manager → **Modüller → Yükle** sırasıyla USB'deki (`ginkgo-flash/root-and-integrity/`) şu 3 modülü kur ve yeniden başlat:
1. `ReZygisk-v1.0.0-release.zip` *(Zygisk altyapısı)*
2. `PlayIntegrityFork-v19.zip` *(Play Integrity spoof)*
3. `Tricky-Store-v1.4.1-245-72b2e84-release.zip` *(Bootloader kilidi gizleme / `DEVICE` & `STRONG` integrity)*

---

## Adım 3: Banka Uygulamaları & Doğrulama

1. `Play Integrity API Checker` ile test et (`BASIC` + `DEVICE` yeşil olmalı; güncel keybox ile `STRONG` da geçer).
2. `/data/adb/tricky_store/target.txt` içine `com.google.android.gms`, `com.android.vending` ve kullanacağın banka uygulamalarının paket adlarını ekle.
3. KernelSU-Next'te root verilmeyen uygulamalar varsayılan olarak **`Umount modules`** ile gizlenir — banka uygulamalarına root yetkisi **verme**! Eğer bir banka uygulaması daha önce root gördüyse **Depolama → Verileri Temizle** yapıp tekrar aç.

---

## Yedek Plan: Magisk v31.1 (İstenirse)
1. Önce `boot-ginkgo-InfinityX-v3.12-stock.img` ile stok kernele dön.
2. `Magisk-v31.1.apk` dosyasını kur, `boot-ginkgo-InfinityX-v3.12-stock.img` dosyasını Magisk ile yama ve `fastboot flash boot magisk_patched-*.img` ile flaşla.
3. Magisk'i gizle + yukarıdaki aynı 3 modülü (`ReZygisk`, `PlayIntegrityFork`, `TrickyStore`) kur.

## Kamera Bonusu (`ginkgo`)
- Güncel A16 Infinity-X'te stok MIUI Camera bulunmuyor. En iyi 48MP / gece çekimi / 1080p-4K video için **`ginkgo` uyumlu GCam (LMC 8.4 veya BSG)** + `ginkgo` XML config kurmanı öneririz.
