# XDA & Topluluk Araştırma Raporu — Redmi Note 8 (`ginkgo`)

**Araştırma Tarihi:** Aralık 2026 (Tarayıcı ile XDA & `ProjectInfinity-X/official_devices` üzerinden doğrulandı)  
**Cihaz:** Xiaomi Redmi Note 8 (`ginkgo` — Qualcomm Snapdragon 665, Non-Dynamic) / Unified Note 8T (`willow`)

---

## 1. Resmi Seçilen ROM: Official Project Infinity-X 3.12 (Android 16)

- **Resmi XDA Konusu:** `https://xdaforums.com/t/rom-15-official-unified-project-infinity-x-for-redmi-note-8-8t.4711908/`
- **Maintainer:** `tejas101k`
- **Resmi GitHub Branch (`16`):** `https://github.com/ProjectInfinity-X/official_devices/tree/16`
- **Son Android 16 Build (Final v3.12):** `Project_Infinity-X-3.12-ginkgo-23.09.2026-GAPPS-OFFICIAL.zip` (`1,855.61 MB`, MD5: `13bd7099e487467ee88a8f2524691829`)
- **Partition Düzeni:** **Non-Dynamic** (`tejas101k` tarafından XDA `#15`'te doğrulandı — dynamic recovery KULLANILMAMALI!)
- **Gerekli Taban Firmware:** Stok **Android 11 MIUI 12.5 (`V12.5.2.0.RCOMIXM` Global)**
- **Önerilen Recovery:** **Official Stable Non-Dynamic OrangeFox `R12.0_1`** (veya `flashguide/ginkgo.txt`'de önerilen AOSP ROM recovery) + **`adb sideload`** + **zorunlu `Format Data`**.

---

## 2. XDA'da Raporlanan Bilinen Notlar & Pürüzler (`ginkgo` Android 16)

- **Genel Durum:** SELinux Enforcing, parmak izi, arama/VoLTE, Circle to Search çalışıyor. v3.12'de bildirim çakışması, klasör hizalama, saat widget'ı ve SystemUI medya çökmesi düzeltildi.
- **Kamera:** Güncel A16 build'lerde stok MIUI Camera yok; daha kaliteli fotoğraf ve 1080p/4K video için `ginkgo` uyumlu **GCam** (LMC 8.4 / BSG) önerilir.
- **Play Integrity & Banka Uygulamaları:** Kutudan çıktığı gibi Play Integrity tüm bankalarda geçmeyebilir; **Magisk v31.1 + ReZygisk + PlayIntegrityFork + TrickyStore** ile `DEVICE` / `STRONG` integrity alınabilir.
- **Dirty Flash Uyarısı:** Sürümler arası kirli güncelleme (dirty flash) GApps build'lerde bootloop/ekran titremesi yapabiliyor — **mutlaka Clean Flash + Format Data** yapılmalı!
- **OrangeFox Şifreleme Notu:** v3.7+ sürümlerde OrangeFox şifre çözme ekranı bazen çıkmayabiliyor; bu yüzden zip flaşlarken dahili depolama yerine **`adb sideload`** kullanmak en temiz yöntemdir.
- **5 GHz Wi-Fi / IR Blaster:** Bazı kullanıcılar 5 GHz Wi-Fi'de ünlem işareti veya IR blaster sorunları bildirmiş; kurulum sonrası test edilmelidir.

---

## 3. Root Durumu: Magisk vs KernelSU-Next (`4.14` Kernel)

- Stok Infinity-X v3.12 kerneli (`4.14.357-openela-perf`) **`CONFIG_KSU` kapalı** ve non-GKI (4.14) olduğu için **stok halde KernelSU desteklemez**.
- **Resmi Önerilen:** **Magisk v31.1** (XDA OP ve `flashguide` tarafından önerilir).
- **Topluluk KSU-Next Seçeneği:** XDA konusu `4810498` (`Jan86`) üzerinden v3.12 için manual-hook'lu özel `boot-ginkgo-InfinityX-v3.12-KSUN-v3.4.0.img` + **KernelSU-Next Manager v3.4.0-legacy** mevcuttur *(v3.4.2+ 4.14 kernelde çalışmaz)*.

---

## 4. Alternatif OEM Arayüz Portları Neden Seçilmedi?

- **HyperOS 2.0 / 3.0 Portları (`RafitaDev` vb.):** `ginkgo`'da mevcut ancak sistem boyutu yüzünden **Repartitioner (disk bölümleme değişikliği)** gerektiriyor ve Snapdragon 665 + 4 GB RAM'de AOSP'ye göre daha ağır kalıyor.
- **OneUI / ColorOS / OxygenOS Portları:** Deneysel çapraz-marka portları; repartition gerektirir ve günlük kullanım/kamera/banka tarafında yüksek bug riski taşır.
- **Official Project Infinity-X 3.12 (Android 16):** Repartition gerektirmez, resmi desteklidir, akıcı ve dengelidir.
