# XDA & Topluluk Araştırma Raporu — Redmi Note 8 Pro (`begonia`)

**Araştırma Tarihi:** Aralık 2026  
**Cihaz:** Xiaomi Redmi Note 8 Pro (`begonia` — Global/NFC | `begoniain` — Hindistan/NFC'siz)  
**İşlemci:** MediaTek Helio G90T (`MT6785`)

---

## 1. Güncel Custom ROM Manzarası (XDA, SourceForge, Reddit, MIUITurkiye)

### A. Android 15 & Android 16 (Güncel Nesil — Tercih Edilen Lig)

| ROM | Android Sürümü | Durum | Öne Çıkan Özellikler | Notlar |
| :--- | :--- | :--- | :--- | :--- |
| **Project Infinity-X** *(Seçilen)* | **Android 16** (v3.x / v3.12+) | Aktif Unofficial (örn. *krispgece*) | GApps & Vanilla seçenekleri, zengin özelleştirme, modern arayüz, akıcı performans, aktif XDA & SourceForge desteği | Eylül 2026 sonrası **Dynamic** ve **Static** partition olarak ayrıldı. Dynamic için **`PBRP-4.0-krispgece`** gerekir. |
| **AxionOS** | Android 15 / 16 | Aktif Topluluk Portu | Temiz AOSP/Pixel arayüzü, akıcı performans, bazı build'lerde Dolby Audio & Leica kamera | Alternatif olarak çok beğeniliyor. |
| **LineageOS 23.x** | Android 16 | Unofficial (örn. *SaalimQuadri*) | Sıfır bloat, saf AOSP/Lineage deneyimi, ham performans | **Dikkat:** `begonia` için *resmi* LineageOS yoktur (resmi destek düz Note 8 `ginkgo` içindir). |
| **VoltageOS / Styx / Halcyon** | Android 15 / 16 | Deneysel / Topluluk | Minimalist veya erken test build'leri | Günlük ana kullanım için Infinity-X daha olgun. |

### B. Android 14 (Olgun Ama Eski Nesil — Kullanıcı Tarafından Elendi)
- **crDroid 10.x (Android 14 — Official):** Resmi destek 2024 ortasında (v10.6 civarı) tamamlandı; stabilite ve oyun akıcılığı çok yüksek olsa da Android sürümü ve güvenlik yamaları eskidi.
- **PixelOS / CherishOS (Android 14):** Temiz ve stabil, ancak artık eski nesil.
- **Pixel Experience:** Resmi olarak sonlandırıldı (discontinued).

---

## 2. `begonia` (MediaTek Helio G90T) Kritik Teknik Özellikler

### CFW vs Non-CFW
- **CFW (Custom Firmware):** Eski Android 10/11 döneminden kalma, manuel firmware flaşlama gerektiren ve hata payı yüksek yöntem. **Artık kullanılmamalıdır.**
- **Non-CFW (Modern Standart):** Güncel ROM'lar (Project Infinity-X dahil) Non-CFW yapısındadır ve gerekli firmware bileşenlerini (`preloader`, `lk`, `tee`, `tz` vb.) uyumlu şekilde yönetir.

### Dynamic vs Static Partitions (Project Infinity-X Android 16)
- **Dynamic Partition Build'leri (Standart):** Stok system ve vendor alanlarını kullanarak GPT tablosunu bozmadan `super` dinamik bölümü oluşturur.
  - **Zorunlu Recovery:** **`PBRP-4.0-krispgece`** (veya geliştiricinin XDA/SourceForge sayfasında yayınladığı dynamic destekli recovery). Standart static PBRP/TWRP kurulumu en başta iptal eder.
- **Static Partition Build'leri:** `static/` klasörü altında yayınlanır; klasik bölümleme düzeninde kalmak isteyenler içindir. `PBRP-4.0-krispgece` her ikisini de destekler.

### Taban Firmware Kuralı
- Flaşlama öncesinde cihaz **stok MIUI 12.5 (Android 11)** üzerinde olmalıdır.
- Android 10 veya 9 MIUI tabanından doğrudan modern recovery/ROM flaşlamak MediaTek'te **hard brick** (Fastboot/Recovery'nin tamamen ölmesi, Yetkili Mi Hesabı / SP Flash Tool bypass gerektiren durum) ile sonuçlanabilir.

---

## 3. Bilinen `begonia` Pürüzleri ve Çözüm Yolları

1. **Play Integrity & Banka Uygulamaları:**
   - Google'ın sıkılaşan attestation kontrolleri nedeniyle custom ROM'lar kutudan çıktığı gibi `MEETS_DEVICE_INTEGRITY` veya `STRONG` testinde zamanla düşebilir.
   - **Çözüm:** KernelSU / KernelSU-Next (veya Magisk + Zygisk) ile **Play Integrity Fix (PIF)** + **TrickyStore** kurulumu.
2. **Kamera Sensör Revizyonları:**
   - Redmi Note 8 Pro'nun farklı üretim partilerinde özellikle ön kamera sensör farkları nedeniyle bazı AOSP stok kameraları çökebiliyor (Force Close) veya 64MP / geniş açı çalışmayabiliyor.
   - **Çözüm:** ROM'da dahili MIUI/Leica kamera portu varsa onu kullanmak, yoksa `begonia` uyumlu **GCam (BSG / Shamim / LMC8.4 + begonia XML)** kurmak.
3. **NFC:**
   - Global (`begonia`) cihazda NFC donanımı mevcuttur; bazı eksik device tree'lerde NFC açılıp kart okumayabilir. Flaşlama sonrası fiziksel temassız kart / POS / banka NFC testi mutlaka yapılmalıdır.

---

## 4. Başlıca Kaynaklar

- XDA Forums — Redmi Note 8 Pro Ana Bölüm: `https://xdaforums.com/c/redmi-note-8-pro.9380/`
- XDA Forums — ROMs, Kernels, Recoveries: `https://xdaforums.com/f/redmi-note-8-pro-roms-kernels-recoveries-other.9301/`
- Project Infinity-X Resmi Sitesi: `https://projectinfinity-x.com/`
- SourceForge (`begonia` Project Infinity-X / `krispgece` build'leri ve `PBRP-4.0-krispgece` recovery araması)
- MIUITurkiye Forum (`begonia` Android 16 / Project Infinity-X Türkçe kurulum notları)
