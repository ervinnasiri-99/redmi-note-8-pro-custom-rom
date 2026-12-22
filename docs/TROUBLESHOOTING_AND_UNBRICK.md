# Sorun Giderme & Kurtarma Rehberi — Redmi Note 8 (`ginkgo` — Snapdragon 665)

Snapdragon 665 (`ginkgo`) MediaTek'e göre çok daha güvenlidir; Fastboot çalıştığı sürece neredeyse her sorun dakikalar içinde kurtarılır!

---

## 1. MIUI'den Geçerken Mi Logosunda Takılma (AVB / `vbmeta` Hatası)

- **Sebep:** Stok MIUI'nin Android Verified Boot (AVB) koruması yeni recovery/ROM'u engelliyor.
- **Çözüm:** Fastboot'a gir (`Güç + Ses Kısma`) ve MIUI 12.5'ten uyumlu `vbmeta.img` ile doğrulamayı kapat:
  ```bash
  fastboot --disable-verity --disable-verification flash vbmeta vbmeta.img
  fastboot reboot recovery
  ```

---

## 2. Kurulum Sonrası Bootloop veya Recovery Loop

- **Sebep 1:** `Format Data -> yes` atlanmış (sadece Wipe yapılmış).
  - **Çözüm:** OrangeFox → `Wipe` → `Format Data` → `yes` → `Reboot System`.
- **Sebep 2:** Yanlışlıkla **Dynamic** recovery kullanılmış (Infinity-X `ginkgo` **Non-Dynamic**'tir!).
  - **Çözüm:** USB'deki `OrangeFox-R12.0_1-ginkgo-recovery.img` (Non-Dynamic) imajını tekrar flaşla.
- **Sebep 3:** Dirty flash (önceki ROM üzerine temizlemeden kurulum).
  - **Çözüm:** `Dalvik`, `Cache`, `System`, `Vendor`, `Data` temizle → `adb sideload` → `Format Data -> yes`.

---

## 3. Bilinen `ginkgo` Android 16 Pürüzleri

- **OrangeFox'ta dahili hafıza garip/şifreli görünüyor:** v3.7+ A16 şifreleme farkından kaynaklanır; ROM ve Magisk flaşlarken dahili hafıza yerine her zaman **`adb sideload`** kullan!
- **5 GHz Wi-Fi'de ünlem / bağlanmama:** Önce 2.4 GHz ile test et; 5 GHz'de modem kanalını 36/40/44 (DFS dışı) yapmak genelde çözer.
- **Kamera kalitesi / video:** Stok AOSP kamera yerine `ginkgo` uyumlu **LMC 8.4 / BSG GCam** kur.

---

## 4. Temiz Stok MIUI 12.5'e Dönüş (Ubuntu 20.04)

1. Resmi **Redmi Note 8 (`ginkgo`) Global MIUI 12.5 (`V12.5.2.0.RCOMIXM`) Fastboot ROM** (`.tgz`) indir ve çıkar:
   ```bash
   mkdir -p ~/miui-stock && tar -xzf ginkgo_global_images_*.tgz -C ~/miui-stock/
   ```
2. **ASLA `flash_all_lock.sh` çalıştırma!** Bootloader'ı açık bırakan **`flash_all.sh`** scriptini çalıştır:
   ```bash
   cd ~/miui-stock/ginkgo_global_images_*
   chmod +x flash_all.sh
   export PATH="$HOME/platform-tools:$PATH"
   ./flash_all.sh
   ```

---

## 5. Kırmızı Çizgiler (ASLA Yapma)
- **ASLA** `ginkgo` yerine `begonia` (Note 8 Pro) veya `biloba` (Note 8 2021) ROM'u flaşlama!
- **ASLA** `flash_all_lock.sh` / Mi Flash `clean all and lock` çalıştırma!
- **ASLA** Ubuntu 20.04'ün eski `/usr/bin/adb` paketini kullanma — USB'deki `platform-tools-latest-linux.zip` paketini kullan!
