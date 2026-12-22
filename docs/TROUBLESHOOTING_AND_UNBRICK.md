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

## 4. Temiz Stok MIUI 12.5'e Dönüş (Soft Brick Kurtarma — Ubuntu 20.04)

Fastboot çalıştığı sürece telefon **kesinlikle kurtarılır**:

1. Resmi **Redmi Note 8 Pro (`begonia`) Global MIUI 12.5 (Android 11) Fastboot ROM** (`.tgz` arşivi) indir ve `~/miui-stock/` klasörüne çıkar:
   ```bash
   mkdir -p ~/miui-stock && tar -xzf begonia_global_images_*.tgz -C ~/miui-stock/
   ```
2. Çıkan klasöre gir ve **ASLA `flash_all_lock.sh` çalıştırma!** Mutlaka bootloader kilidini açık bırakan **`flash_all.sh`** scriptini çalıştır:
   ```bash
   cd ~/miui-stock/begonia_global_images_*
   chmod +x flash_all.sh
   export PATH="$HOME/platform-tools:$PATH"
   ./flash_all.sh
   ```
   *(Windows PC kullanılıyorsa Mi Flash Tool'da sağ alttan mutlaka `clean all` seçilmelidir; `clean all and lock` ASLA seçilmemelidir.)*
3. Stok MIUI 12.5'e döndükten sonra sıfırdan temiz başlayabilirsin.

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
- **USB PC'de görünmüyor (Ubuntu 20.04):** `lsusb` ile Xiaomi (`2717`) veya MediaTek (`0e8d`) görünüyor mu bak; `no permissions` hatası için `docs/FLASHING_GUIDE.md` içindeki `udev` kuralını ekle veya `sudo "$HOME/platform-tools/fastboot" devices` dene. Farklı bir USB 2.0/3.0 arka port ve veri aktarımlı kablo kullan.
