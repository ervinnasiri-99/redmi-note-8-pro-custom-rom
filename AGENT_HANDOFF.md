# AGENT HANDOFF — Redmi Note 8 Pro (`begonia`) Custom ROM Operasyonu

> **Amaç:** Bu dosya, yarın okuldaki **Ubuntu 20.04** (RTX 5060) bilgisayarda açılacak yeni **Antigravity** oturumunun hiçbir bağlam kaybetmeden doğrudan aksiyona geçebilmesi için hazırlanmıştır.

---

## 1. Kullanıcı & Oturum Bağlamı

- **Dil / Ton:** Türkçe, samimi ama teknik olarak son derece titiz ve güvenlik odaklı (MediaTek cihazda brick riski sıfıra indirilmeli).
- **Senaryo:** Kullanıcının arkadaşı eski telefonu olan **Redmi Note 8 Pro**'yu getirecek; birlikte güncel bir Custom ROM + Root + Play Integrity gizleme kurulumu yapılacak.
- **Bootloader Varsayımı:** Bootloader'ın önceden açılmış olduğu varsayılıyor, **ancak flaşlamaya başlamadan önce `fastboot getvar unlocked` ile mutlaka doğrulanmalıdır.**

---

## 2. Onaylanmış Kararlar (`/grill-me` Çıktısı)

1. **Kullanım Hedefi:** Günlük/yedek akıcı kullanım + pil ömrü + Helio G90T oyun performansı + banka uygulamalarının çalışması.
2. **Cihaz & Mevcut Yazılım:**
   - Model: **Redmi Note 8 Pro** (Kod adı: **`begonia`** — Global / NFC'li varyant; Hindistan `begoniain` değil).
   - Mevcut Sistem: Stok **MIUI 12.5 (Android 11)**.
   - IMEI Durumu: Resmi kayıtlı, **IMEI repair yok** *(yine de ekstra güvenlik için NVRAM/NVDATA yedeği önerilebilir)*.
3. **Seçilen ROM:** **Project Infinity-X (Android 16 — GApps dahili)**.
   - *Not:* Kullanıcı Android 14 ROM'larını (crDroid 10.x, PixelOS A14) eski bulup açıkça reddetti; kesinlikle **Android 15/16** ve öncelikli olarak **Project Infinity-X (Android 16)** istiyor.
4. **Root Stratejisi:**
   - **Birincil tercih:** **KernelSU / KernelSU-Next** (ROM'un kerneli destekliyorsa veya uyumlu `begonia` A16 KSU kerneli varsa).
   - **Yedek plan:** KernelSU desteklemiyorsa **Magisk** (`boot.img` yamalama / zip).
5. **Play Integrity & Banka Uygulamaları:**
   - Baştan **Play Integrity Fix (PIF)** + **TrickyStore** (+ gerekirse Zygisk Next / ReZygisk / Shamiko / Hide My Applist) kurulup Türkiye banka uygulamaları, e-Devlet ve NFC test edilecek.
6. **Kurulum Ortamı:**
   - Okuldaki **Ubuntu 20.04 (Linux)** PC (RTX 5060) + USB kablo (`adb` / `fastboot` / `adb sideload`).
   - **Önemli Ubuntu 20.04 Notu:** `apt` deposundaki `adb`/`fastboot` paketleri çok eskidir (2018-2019 dönemi) ve Android 16 `adb sideload` / dynamic partition işlemlerinde hata verebilir. Mutlaka Google'ın güncel `platform-tools-latest-linux.zip` paketi indirilip kullanılmalıdır (`~/platform-tools`).

---

## 3. Yarınki Antigravity Ajanı İçin Adım Adım Yürütme Planı

Telefon PC'ye bağlandığında şu sırayı **atlamadan** takip et:

### Faz 1: Ortam & Cihaz Doğrulama (Flaşlama Öncesi — Ubuntu 20.04)
1. Google'ın güncel Linux `platform-tools` paketini indirip PATH'e ekle (Ubuntu 20.04'ün eski `apt` sürümünü kullanma!), ardından `chmod +x scripts/preflight-check.sh && ./scripts/preflight-check.sh` çalıştır.
2. USB izinlerini kontrol et (`no permissions` hatası alınırsa `51-android.rules` udev kuralı ekle veya `sudo ~/platform-tools/fastboot` kullan).
3. Telefon açıkken (USB Hata Ayıklama açık) veya Fastboot'ta şunları **kesin doğrula**:
   - `product` = `begonia`
   - `unlocked` = `yes`
   - Mevcut Android sürümü = **Android 11 / MIUI 12.5**
   - Önemli veriler yedeklenmiş olmalı!

### Faz 2: Hazır Offline USB Bellek Dosyaları (İndirme Gerekmez!)
Okul interneti kısıtlı olduğu için tüm büyük dosyalar **önceden indirilip doğrulanarak USB belleğe (`begonia-flash/`) konuldu** (Ubuntu'da genelde `/media/$USER/<usb-adi>/begonia-flash/` altında mount olur):

- **ROM (Dynamic — Android 16 GApps, 2026-10-01 güvenlik yaması):**  
  `begonia-flash/rom/Project_Infinity-X-3.12-begonia-12.10.2026-GAPPS-UNOFFICIAL.zip`  
  *(2,280.31 MB — MD5 doğrulandı: `439487d4e7333194c8fd31d7cca39c90`)*
- **Recovery (Dynamic + Static destekli):**  
  `begonia-flash/recovery/PBRP-4.0-begonia-20261011-krispgece-UNOFFICIAL.img`  
  *(64.00 MB — SHA256 doğrulandı: `150c3fa2de776a2a9eb1b6e1521d9f619dc54502c42d00ac04d32fdf9641ea7a`)*
- **Güncel Linux Platform Tools (Ubuntu 20.04 için):**  
  `begonia-flash/tools/platform-tools-latest-linux.zip` *(9.13 MB — direkt `unzip` edip PATH'e ekle)*
- **Offline Root & Play Integrity Seti (`begonia-flash/root-and-integrity/`):**
  - `KernelSU_Next_v3.4.2-spoofed_33355-release.apk` (15.91 MB)
  - `Magisk-v31.1.apk` (10.18 MB — *Not: ROM'un kerneli OpenELA 4.14 LTS non-GKI olduğu için KSU kernelde gömülü değilse Magisk v31.1 ile `boot.img` yamalayıp devam et*)
  - `ReZygisk-v1.0.0-release.zip` (0.48 MB)
  - `PlayIntegrityFork-v19.zip` (0.33 MB)
  - `Tricky-Store-v1.4.1-245-72b2e84-release.zip` (2.71 MB)
- **Offline Repo Kopyası & Geliştirici Notu:**  
  `begonia-flash/repo/` ve `begonia-flash/SOURCEFORGE_README.md`
- **Resmi Referanslar:**  
  - XDA ROM Konusu: `https://xdaforums.com/t/4802620/`  
  - XDA Recovery Konusu: `https://xdaforums.com/t/4804111/`  
  - OTA Changelog: `https://github.com/krispgece/infinity_ota/blob/16/changelog/begonia.md`

> ⚠️ **KRİTİK UYARI (`SOURCEFORGE_README.md`):** Bu ROM zip'i `preloader` ve `lk` dahil firmware'i otomatik flaşlar! Flaşlamadan önce telefonun **en az %60 şarjlı** olduğundan emin ol ve kurulumu **ASLA yarıda kesme!**

### Faz 3: Flaşlama (`docs/FLASHING_GUIDE.md`)
1. Fastboot moduna al (`Güç + Ses Kısma`).
2. Recovery flaşla: `fastboot flash recovery <recovery>.img`
3. **Anında** Recovery'ye gir (`Güç + Ses Açma` — MIUI'nin recovery'yi ezmesine izin verme!).
4. `Wipe` → `Format Data` → `yes` (şifrelemeyi kaldır).
5. Recovery'yi yeniden başlat (`Reboot` → `Recovery`) — özellikle Dynamic partition / şifreleme sonrası temiz mount için iyi pratik.
6. `ADB Sideload` (veya MicroSD/OTG) ile **Project Infinity-X (Android 16 GApps)** zip'ini flaşla.
7. İlk açılışı yap (5–15 dakika sürebilir, sabırlı ol).

### Faz 4: Root, Play Integrity & Donanım Testleri (`docs/ROOT_AND_PLAY_INTEGRITY.md`)
1. KernelSU / KernelSU-Next (veya Magisk) kurulumunu tamamla.
2. **Play Integrity Fix (PIF)** + **TrickyStore** (+ Zygisk/gizleme) kur, Play Integrity Checker ile `BASIC` / `DEVICE` (ve mümkünse `STRONG`) doğrula.
3. Kritik donanım testlerini kullanıcıyla birlikte yap:
   - Ön + arka 64MP + geniş açı kamera (çöküyorsa `begonia` uyumlu GCam + XML kur)
   - NFC okuma / ödeme
   - Wi-Fi, Bluetooth, mobil veri / VoLTE, parmak izi, hızlı şarj
   - Banka uygulaması & e-Devlet açılış testi

---

## 4. Kırmızı Çizgiler (ASLA Yapma)

- Bootloader `unlocked: yes` doğrulanmadan hiçbir imaj flaşlama.
- Android 10 / 9 MIUI tabanında olduğu tespit edilirse önce resmi **MIUI 12.5 (Android 11) Global Fastboot ROM**'a yükseltmeden custom recovery/ROM flaşlama.
- Dynamic partition build'ini standart static recovery ile flaşlamaya çalışma.
- MediaTek `preloader` / `lk` partisyonlarına rastgele/uyumsuz imaj yazma.
- PC uyku moduna geçmesin; USB 2.0 / anakart arka portu (mümkünse kesintisiz kablo) kullan.
