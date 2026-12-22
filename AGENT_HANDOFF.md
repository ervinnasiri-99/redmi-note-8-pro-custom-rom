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

### Faz 2: Güncel Dosyaları İndirme (XDA / SourceForge)
1. **Project Infinity-X (`begonia`, Android 16, GApps)** en güncel build'ini (örn. `krispgece` SourceForge / XDA konusundan) indir.
2. **Partition tipini kontrol et:**
   - İndirilen zip **Dynamic** ise (standart güncel build'ler) → mutlaka **`PBRP-4.0-krispgece`** (veya geliştiricinin XDA/SourceForge konusunda belirttiği dynamic-destekli recovery) imajını indir.
   - İndirilen zip **Static** (`static/` klasöründen) ise → yine `PBRP-4.0-krispgece` (ikisini de destekler) veya önerilen A11 static recovery kullan.
3. İndirilen dosyaların SHA256 / boyut bütünlüğünü kontrol et (yarım inmiş zip flaşlama!).
4. XDA konusundaki changelog'da **KernelSU / KernelSU-Next** yerleşik mi kontrol et:
   - Yerleşikse: İlgili **KernelSU / KernelSU-Next Manager APK** indir.
   - Yerleşik değilse: Uyumlu KSU kernel var mı bak; yoksa **Magisk APK** indir ve ROM içindeki `boot.img` dosyasını yamalamaya hazırlan.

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
