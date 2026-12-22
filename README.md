# Redmi Note 8 (`ginkgo`) — Custom ROM Operasyon Rehberi

> **Not:** Repo adı ilk başta `redmi-note-8-pro-custom-rom` olarak açılmıştı, ancak gerçek cihazın **düz Redmi Note 8 (`ginkgo` — Qualcomm Snapdragon 665)** olduğu netleşti. Tüm rehberler, scriptler ve USB bellekteki dosyalar **%100 `ginkgo` (Redmi Note 8)** için hazırlanmıştır!

Bu depo, **Xiaomi Redmi Note 8 (`ginkgo` — Snapdragon 665)** cihazına **Official Project Infinity-X 3.12 (Android 16 — GApps)** + **Root & Play Integrity gizleme** kurulumu için yapılan tüm XDA araştırmalarını, adım adım **Ubuntu 20.04** flaşlama rehberlerini ve **Antigravity devir-teslim (`AGENT_HANDOFF.md`)** dosyasını içerir.

> **Yarın okul PC'sinde (Ubuntu 20.04, RTX 5060) Antigravity'yi açtığında:**  
> Bu repoyu klonla (veya USB bellekteki `ginkgo-flash/repo/` klasörünü aç) ve Antigravity'ye sadece şunu söyle:  
> **"Bu repodaki `AGENT_HANDOFF.md` dosyasını oku, Redmi Note 8 (`ginkgo`) geldi, operasyona başlıyoruz."**

---

## Karar Özeti

| Konu | Karar / Durum |
| :--- | :--- |
| **Cihaz** | Xiaomi **Redmi Note 8** (`ginkgo` — Qualcomm Snapdragon 665) *(Unified `ginkgo`/`willow` desteği; yarın `preflight-check.sh` ile `ginkgo` doğrulanacak)* |
| **Mevcut Taban** | Stok **MIUI 12.5 (Android 11 — `V12.5.2.0.RCOMIXM`)** — Bootloader açık varsayılıyor |
| **Kullanım Profili** | Günlük/yedek akıcı kullanım + pil dengesi + oyun performansı + banka uygulamaları |
| **Hedef ROM** | **Official Project Infinity-X 3.12 (Android 16 — GApps, OFFICIAL)** (`tejas101k`) |
| **Partition & Recovery** | **Non-Dynamic** partition — **Official Stable OrangeFox `R12.0_1`** *(veya ROM AOSP Recovery)* + `adb sideload` |
| **Root & Play Integrity** | **Magisk v31.1** (resmi önerilen; stok 4.14 kernelde KSU gömülü değil) + **ReZygisk + PlayIntegrityFork + TrickyStore** |
| **Kurulum Ortamı** | Okuldaki **Ubuntu 20.04 LTS** PC (RTX 5060) + Ventoy Multiboot USB (`ginkgo-flash/` offline dosyaları hazır!) |

---

## Depo Yapısı

- [`AGENT_HANDOFF.md`](AGENT_HANDOFF.md) — **Yarınki Antigravity oturumu için tam bağlam ve yürütme planı**
- [`docs/XDA_RESEARCH.md`](docs/XDA_RESEARCH.md) — Resmi XDA (`4711908`) & `ProjectInfinity-X/official_devices` (`16`) araştırma özeti, bilinen buglar, HyperOS/OneUI port karşılaştırması
- [`docs/FLASHING_GUIDE.md`](docs/FLASHING_GUIDE.md) — Adım adım **Ubuntu 20.04 (Linux)** kurulum rehberi (`platform-tools`, `udev`, OrangeFox `R12.0_1`, `adb sideload`, zorunlu `Format Data`)
- [`docs/ROOT_AND_PLAY_INTEGRITY.md`](docs/ROOT_AND_PLAY_INTEGRITY.md) — **Magisk v31.1** + **ReZygisk + PlayIntegrityFork + TrickyStore** (ve isteğe bağlı KSU-Next v3.4.0-legacy XDA notu)
- [`docs/TROUBLESHOOTING_AND_UNBRICK.md`](docs/TROUBLESHOOTING_AND_UNBRICK.md) — Mi-logo bootloop (`vbmeta`), 5 GHz Wi-Fi, kamera/GCam, Linux `flash_all.sh` ile stok MIUI 12.5 kurtarma
- [`scripts/preflight-check.sh`](scripts/preflight-check.sh) — **Ubuntu 20.04 (Bash)** flaşlama öncesi `ginkgo` kod adı, Android 11 tabanı ve `unlocked: yes` kontrol scripti

---

## Offline Ventoy USB Bellek Envanteri (`ginkgo-flash/` + `ISOs/`)

Okul interneti kısıtlı olduğu için USB bellek **Ventoy v1.1.19 (GPT + Secure Boot)** ile kurulup tüm dosyalar önceden indirildi:

- `ginkgo-flash/rom/Project_Infinity-X-3.12-ginkgo-23.09.2026-GAPPS-OFFICIAL.zip` (`1,855.61 MB`, MD5: `13bd7099e487467ee88a8f2524691829`)
- `ginkgo-flash/recovery/OrangeFox-R12.0_1-ginkgo.zip` + çıkarılmış `OrangeFox-R12.0_1-ginkgo-recovery.img` (MD5: `3b1f534fded6146f4807355706b741bb`)
- `ginkgo-flash/tools/platform-tools-latest-linux.zip` (güncel Google Linux ADB & Fastboot)
- `ginkgo-flash/root-and-integrity/`: `Magisk-v31.1.apk`, `ReZygisk-v1.0.0-release.zip`, `PlayIntegrityFork-v19.zip`, `Tricky-Store-v1.4.1-245-72b2e84-release.zip`
- `ISOs/`: Hiren's BootCD PE v2.0.2, Ubuntu 24.04.4 LTS, GParted Live 1.8.1-6, SystemRescue 13.04, Clonezilla Live, Netboot.xyz v3.0.3, MemTest86+ v9.20
