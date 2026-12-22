# Redmi Note 8 Pro (`begonia`) — Custom ROM Operasyon Rehberi

Bu depo, **Redmi Note 8 Pro (`begonia` — MediaTek Helio G90T)** cihazına **Project Infinity-X (Android 16 — GApps)** + **Root & Play Integrity gizleme** kurulumu için yapılan tüm XDA/forum araştırmalarını, tasarım kararlarını, adım adım flaşlama rehberlerini ve **Antigravity devir-teslim (`AGENT_HANDOFF.md`)** dosyasını içerir.

> **Yarın okul PC'sinde (RTX 5060) Antigravity'yi açtığında:**  
> Bu repoyu klonla (veya URL'sini paylaş) ve Antigravity'ye sadece şunu söyle:  
> **"Bu repodaki `AGENT_HANDOFF.md` dosyasını oku, telefon geldi, operasyona başlıyoruz."**

---

## Karar Özeti (`/grill-me` Sonuçları)

| Konu | Karar / Durum |
| :--- | :--- |
| **Cihaz** | Xiaomi Redmi Note 8 Pro (`begonia`, Global / NFC'li, MediaTek Helio G90T) |
| **Mevcut Taban** | Stok **MIUI 12.5 (Android 11)** — Resmi kayıtlı (IMEI repair yok), Bootloader açık varsayılıyor |
| **Kullanım Profili** | Günlük ana/yedek kullanım + pil dengesi + Helio G90T oyun akıcılığı + banka uygulamaları |
| **Hedef ROM** | **Project Infinity-X (Android 16 — GApps dahili)** *(eski Android 14 ROM'ları elendi)* |
| **Partition & Recovery** | **Dynamic** veya **Static** seçimine uygun **`PBRP-4.0-krispgece`** (Dynamic destekli recovery) |
| **Root Stratejisi** | Önce **KernelSU / KernelSU-Next** (ROM/kernel destekliyorsa); desteklemiyorsa **Magisk** |
| **Banka & Play Integrity** | Baştan **Play Integrity Fix (PIF) + TrickyStore** ve gizleme modülleri kurulacak |
| **Kurulum Ortamı** | Okuldaki **Ubuntu 20.04** PC (RTX 5060) + USB kablo (`adb sideload` / Fastboot — güncel Google Linux `platform-tools`) |

---

## Depo Yapısı

- [`AGENT_HANDOFF.md`](AGENT_HANDOFF.md) — **Yarınki Antigravity oturumu için tam bağlam ve yürütme planı**
- [`docs/XDA_RESEARCH.md`](docs/XDA_RESEARCH.md) — XDA, Reddit, SourceForge ve MIUITurkiye araştırma özeti (ROM karşılaştırmaları, bilinen hatalar, MediaTek uyarıları)
- [`docs/FLASHING_GUIDE.md`](docs/FLASHING_GUIDE.md) — Adım adım **Ubuntu 20.04 (Linux)** kurulum rehberi (güncel `platform-tools`, `udev`, recovery, wipe/format, sideload)
- [`docs/ROOT_AND_PLAY_INTEGRITY.md`](docs/ROOT_AND_PLAY_INTEGRITY.md) — KernelSU / KernelSU-Next, Magisk yedeği, Play Integrity Fix & TrickyStore kurulumu
- [`docs/TROUBLESHOOTING_AND_UNBRICK.md`](docs/TROUBLESHOOTING_AND_UNBRICK.md) — Bootloop, kamera/NFC sorunları ve MediaTek anti-brick kurtarma rehberi (Linux `flash_all.sh` dahil)
- [`scripts/preflight-check.sh`](scripts/preflight-check.sh) — **Ubuntu 20.04 (Bash)** flaşlama öncesi ADB/Fastboot, cihaz kod adı (`begonia`) ve bootloader kilidi doğrulama scripti *(Windows yedeği: [`scripts/preflight-check.ps1`](scripts/preflight-check.ps1))*

---

## Kritik MediaTek (`begonia`) Altın Kuralları

1. **Android 11 (MIUI 12.5) tabanı şarttır:** Android 10/9 tabanından doğrudan modern AOSP/Recovery flaşlamak **hard brick** riskidir.
2. **Dynamic vs Static Recovery uyumu:** Project Infinity-X (Android 16) `begonia` build'leri **Dynamic** ve **Static** olarak ayrılır. Dynamic build için mutlaka uyumlu recovery (`PBRP-4.0-krispgece` veya geliştiricinin önerdiği güncel dynamic recovery) kullanılmalıdır; standart static recovery kurulumu reddeder.
3. **CFW kullanma:** Eski CFW (Custom Firmware) yöntemi tarihe karıştı; yalnızca modern **Non-CFW** paketleri kullan.
4. **Format Data zorunlu:** İlk geçişte şifrelemeyi temizlemek için recovery içinden `Format Data` → `yes` yapılmalıdır.
