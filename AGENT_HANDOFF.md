# AGENT HANDOFF — Redmi Note 8 (`ginkgo`) Custom ROM Operasyonu

> **Amaç:** Bu dosya, yarın okuldaki **Ubuntu 20.04** (RTX 5060) bilgisayarda açılacak yeni **Antigravity** oturumunun hiçbir bağlam kaybetmeden doğrudan aksiyona geçebilmesi için hazırlanmıştır.

---

## 1. Kullanıcı & Oturum Bağlamı

- **Dil / Ton:** Türkçe, samimi ama teknik olarak son derece titiz ve güvenlik odaklı.
- **Senaryo:** Kullanıcının arkadaşı eski telefonu olan **düz Redmi Note 8 (`ginkgo` — Qualcomm Snapdragon 665)** cihazını getirecek; birlikte **Official Project Infinity-X 3.12 (Android 16 — GApps)** + **Root & Play Integrity gizleme** kurulumu yapılacak.
- **Önemli Düzeltme:** Repo adı ilk başta `redmi-note-8-pro-custom-rom` açılmıştı, ancak gerçek cihaz **Redmi Note 8 (`ginkgo`)**'dir! Flaşlama öncesi `preflight-check.sh` ile cihazın gerçekten **`ginkgo`** (veya unified `willow` — Note 8T) olduğunu doğrula; eğer **`biloba`** (Note 8 2021 MediaTek) veya **`begonia`** (Note 8 Pro) çıkarsa **DUR ve flaşlama YAPMA!**
- **Bootloader Varsayımı:** Bootloader'ın önceden açılmış olduğu varsayılıyor, **ancak flaşlamaya başlamadan önce `fastboot getvar unlocked` ile mutlaka doğrulanmalıdır.**

---

## 2. Onaylanmış Kararlar

1. **Kullanım Hedefi:** Günlük/yedek akıcı kullanım + pil ömrü + oyun performansı + banka uygulamalarının çalışması.
2. **Cihaz & Mevcut Yazılım:**
   - Model: **Redmi Note 8** (`ginkgo` — Qualcomm Snapdragon 665, **Non-Dynamic** partition).
   - Gerekli Taban Firmware: Stok **MIUI 12.5 (Android 11 — `V12.5.2.0.RCOMIXM` Global)**.
3. **Seçilen ROM:** **Official Project Infinity-X 3.12 (Android 16 — GApps, OFFICIAL)** (Maintainer: `tejas101k`, resmi XDA konusu: `https://xdaforums.com/t/4711908/`).
   - *Not:* HyperOS 2/3 & OneUI portları repartition gerektirdiği ve Snapdragon 665'te ağır/buglı olabildiği için kullanıcı resmi **Project Infinity-X 3.12 (Android 16)** seçti.
4. **Root & Play Integrity Stratejisi:**
   - **Birincil (Kullanıcı Seçimi):** **KernelSU-Next v3.4.0-legacy** — `Jan86` (`flashouselabs`) tarafından `ginkgo` Infinity-X 3.12 için derlenen özel `boot-ginkgo-InfinityX-v3.12-KSUN-v3.4.0.img` + `KernelSU_Next_v3.4.0-spoofed_33294-release.apk` (banka gizliliği için en temiz yol). **Manager ASLA v3.4.2+'a güncellenmemelidir!**
   - **Anında Geri Dönüş / Yedek:** `boot-ginkgo-InfinityX-v3.12-stock.img` + **Magisk v31.1**.
   - **Modüller:** `ReZygisk-v1.0.0-release.zip` + `PlayIntegrityFork-v19.zip` + `Tricky-Store-v1.4.1-245-72b2e84-release.zip`.
5. **Kurulum Ortamı:**
   - Okuldaki **Ubuntu 20.04 LTS** PC (RTX 5060) + Ventoy USB (`ginkgo-flash/` içinde tüm dosyalar offline hazır!).
   - **Ubuntu 20.04 Uyarısı:** `apt` deposundaki `adb`/`fastboot` çok eskidir! Mutlaka USB bellekteki `ginkgo-flash/tools/platform-tools-latest-linux.zip` arşivini `$HOME/platform-tools` içine çıkarıp onu kullan.

---

## 3. Hazır Offline USB Bellek Dosyaları (`ginkgo-flash/`)

Okul interneti kısıtlı olduğu için tüm dosyalar **önceden indirilip doğrulanarak Ventoy USB belleğe** konuldu (Ubuntu'da genelde `/media/$USER/Ventoy/ginkgo-flash/` altında mount olur):

- **ROM (Official Android 16 GApps — Non-Dynamic):**  
  `ginkgo-flash/rom/Project_Infinity-X-3.12-ginkgo-23.09.2026-GAPPS-OFFICIAL.zip`  
  *(1,855.61 MB — Resmi MD5: `13bd7099e487467ee88a8f2524691829`)*
- **Recovery (Official Stable Non-Dynamic OrangeFox `R12.0_1`):**  
  `ginkgo-flash/recovery/OrangeFox-R12.0_1-ginkgo-recovery.img` *(Fastboot flaşlamak için zip'ten çıkarıldı)*  
  `ginkgo-flash/recovery/OrangeFox-R12.0_1-ginkgo.zip` *(61.62 MB — Resmi MD5: `3b1f534fded6146f4807355706b741bb`)*
- **Güncel Linux Platform Tools (Ubuntu 20.04):**  
  `ginkgo-flash/tools/platform-tools-latest-linux.zip` *(9.13 MB)*
- **Offline Root & Play Integrity Seti (`ginkgo-flash/root-and-integrity/`):**
  - `boot-ginkgo-InfinityX-v3.12-KSUN-v3.4.0.img` (64 MB — **birincil KSU-Next kerneli**, SHA256: `51742e4d83bfcccb8bef9b47bb1f2a90b7077c3ae24562a46f467b15033d2127`)
  - `boot-ginkgo-InfinityX-v3.12-stock.img` (64 MB — **stok geri dönüş boot imajı**, SHA256: `8a0d27364ab4f1ed0543669bb69aeff4c0ef7b17ed29c7b9e113fcfa4bd23402`)
  - `KernelSU_Next_v3.4.0-spoofed_33294-release.apk` (11.31 MB — **v3.4.0-legacy, ASLA v3.4.2+'a güncelleme!**)
  - `Magisk-v31.1.apk` (10.18 MB — yedek plan)
  - `ReZygisk-v1.0.0-release.zip` (0.48 MB)
  - `PlayIntegrityFork-v19.zip` (0.33 MB)
  - `Tricky-Store-v1.4.1-245-72b2e84-release.zip` (2.71 MB)
- **Resmi Referans Linkleri:**
  - XDA ROM Konusu: `https://xdaforums.com/t/4711908/`
  - Resmi Flash Guide: `https://raw.githubusercontent.com/ProjectInfinity-X/official_devices/refs/heads/16/flashguide/ginkgo.txt`
  - Resmi Changelog: `https://raw.githubusercontent.com/ProjectInfinity-X/official_devices/refs/heads/16/changelog/ginkgo.txt`

---

## 4. Yarınki Antigravity Ajanı İçin Adım Adım Yürütme Planı

### Faz 1: Ortam & Cihaz Doğrulama (Ubuntu 20.04)
1. USB belleği bul (`/media/$USER/Ventoy/ginkgo-flash/`), `platform-tools-latest-linux.zip` dosyasını `~/platform-tools/` içine çıkar ve `export PATH="$HOME/platform-tools:$PATH"` yap.
2. `./scripts/preflight-check.sh` çalıştır ve şunları **kesin doğrula**:
   - `product` = `ginkgo` (veya unified `willow` — **ASLA `biloba` veya `begonia` değil!**)
   - `unlocked` = `yes`
   - Mevcut Android sürümü = **Android 11 / MIUI 12.5 (`V12.5.2.0.RCOMIXM`)**
   - Önemli veriler yedeklenmiş ve şarj **%50+** olmalı!

### Faz 2: Recovery & ROM Flaşlama (`docs/FLASHING_GUIDE.md`)
1. Fastboot moduna al (`Güç + Ses Kısma`).
2. Official Non-Dynamic OrangeFox recovery'yi flaşla:
   ```bash
   fastboot flash recovery /media/$USER/Ventoy/ginkgo-flash/recovery/OrangeFox-R12.0_1-ginkgo-recovery.img
   ```
3. **Anında** Recovery'ye gir (`Güç + Ses Açma`).
4. **Clean Flash (Önerilen — `adb sideload` + zorunlu `Format Data`):**
   - Wipe: `Dalvik`, `Cache`, `System`, `Vendor`, `Data`
   - `ADB Sideload` başlat → `adb sideload Project_Infinity-X-3.12-ginkgo-23.09.2026-GAPPS-OFFICIAL.zip`
   - **ZORUNLU:** `Wipe` → `Format Data` → `yes` *(basit wipe bootloop'a yol açar!)*
   - **Reboot System** — ilk açılış 5–15 dk sürebilir. *(Not: Root'u ilk başarılı açılıştan SONRA kur!)*
   - *(Eğer MIUI'den gelirken Mi logosunda döngüye girerse Fastboot'tan `fastboot --disable-verity --disable-verification flash vbmeta vbmeta.img` uygula.)*

### Faz 3: Root (KernelSU-Next v3.4.0-legacy), Play Integrity & Testler (`docs/ROOT_AND_PLAY_INTEGRITY.md`)
1. İlk açılış başarılı olunca `KernelSU_Next_v3.4.0-spoofed_33294-release.apk` kur.
2. Fastboot'tan önce **`fastboot boot boot-ginkgo-InfinityX-v3.12-KSUN-v3.4.0.img`** ile test et (`Working — BUILT-IN (LEGACY)` doğrula), ardından **`fastboot flash boot ...`** ile kalıcı flaşla. *(Sorun çıkarsa `boot-ginkgo-InfinityX-v3.12-stock.img` ile anında dön ve Magisk v31.1'e geç.)*
3. **ReZygisk + PlayIntegrityFork v19 + TrickyStore v1.4.1** modüllerini kur ve yeniden başlat.
4. Kritik testleri yap: Wi-Fi (2.4 & 5 GHz), parmak izi, kamera (MIUI Camera yoksa `ginkgo` uyumlu GCam kur), VoLTE/arama, Play Integrity (`DEVICE`/`STRONG`) ve banka uygulamaları.
