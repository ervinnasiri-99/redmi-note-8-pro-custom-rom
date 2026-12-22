# Sorun Giderme & MediaTek (`begonia`) Kurtarma (Unbrick) Rehberi

Redmi Note 8 Pro (`begonia`) MediaTek Helio G90T kullandığı için kurtarma adımlarını önceden bilmek hayat kurtarır.

---

## 1. Recovery'de ROM Kurulumu Başlamadan Hata Veriyorsa (`Error 1` / Dynamic Partition Hatası)

- **Sebep:** **Dynamic** partition kullanan Project Infinity-X (Android 16) zip'ini standart **Static** bir TWRP/PBRP ile flaşlamaya çalışıyorsun.
- **Çözüm:** Fastboot'a dönüp **`PBRP-4.0-krispgece.img`** (veya ROM'un kendi konusunda verilen dynamic-destekli recovery) imajını flaşla, `Format Data -> yes` yap ve tekrar dene.

---

## 2. Kurulum Sonrası Recovery'ye Geri Atıyorsa (Recovery Loop)

- **Sebep 1:** `Format Data -> yes` adımı atlanmış (şifreleme çakışması).
  - **Çözüm:** Recovery → `Wipe` → `Format Data` → `yes` → `Reboot System`.
- **Sebep 2:** `vbmeta` doğrulama hatası.
  - **Çözüm:** ROM paketinden veya MIUI 12.5 tabanından uyumlu `vbmeta.img` dosyasını Fastboot ile doğrulama kapalı şekilde flaşla:
    ```powershell
    fastboot --disable-verity --disable-verification flash vbmeta vbmeta.img
    ```

---

## 3. Bootloop (Açılış Logosunda 20+ Dakika Takılma)

1. Güç tuşuna ~10–15 saniye basılı tutarak telefonu yeniden başlatıp **Güç + Ses Açma** ile Recovery'ye gir.
2. `Format Data -> yes` yapıp tekrar başlatmayı dene.
3. Hâlâ açılmıyorsa **Fastboot**'a gir (`Güç + Ses Kısma`).

---

## 4. Temiz Stok MIUI 12.5'e Dönüş (Soft Brick Kurtarma)

Fastboot çalıştığı sürece telefon **kesinlikle kurtarılır**:

1. Resmi **Redmi Note 8 Pro (`begonia`) Global MIUI 12.5 (Android 11) Fastboot ROM** (`.tgz` arşivi) indir ve `C:\miui-stock\` gibi boşluksuz kısa bir yola çıkar.
2. **Mi Flash Tool**'u aç.
3. **ÇOK ÖNEMLİ:** Sağ altta **ASLA `clean all and lock` seçme!** Mutlaka **`clean all`** (`flash_all.bat`) seçili olsun ki bootloader kilitlenmesin.
4. `Refresh` → `Flash` ile stok MIUI 12.5'e dön, ardından sıfırdan temiz başla.

---

## 5. Hard Brick'ten Kaçınma Kuralları (Kırmızı Liste)

- **ASLA** Android 9/10 MIUI üzerinden Android 11+ AOSP/Recovery flaşlama.
- **ASLA** `begonia` (Global) yerine `ginkgo` (düz Note 8) dosyası flaşlama!
- **ASLA** Mi Flash Tool'da `clean all and lock` seçeneğini bırakma (özellikle custom ROM sonrası).
- **ASLA** emin olmadığın bir `preloader.img` veya `lk.img` dosyasını manuel flaşlama.

---

## 6. Sık Karşılaşılan Kurulum Sonrası Sorunlar

- **Kamera çöküyor (Ön / Geniş Açı):** Bazı `begonia` üretim revizyonlarında stok AOSP kamera çökebilir. Çözüm: `begonia` uyumlu **GCam (LMC 8.4 / BSG)** + `begonia` XML config kur.
- **NFC açılıyor ama kart okumuyor:** Farklı bir kart / POS ile test et; Play Integrity `DEVICE` geçtiğinden emin ol; banka uygulamasının varsayılan temassız ödeme servisi olarak seçildiğini kontrol et.
- **USB PC'de görünmüyor:** Farklı bir USB 2.0/3.0 arka port ve veri aktarımlı kablo dene; Windows Aygıt Yöneticisi'nden sürücüyü güncelle (`Android Bootloader Interface`).
