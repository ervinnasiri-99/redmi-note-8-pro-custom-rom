# Adım Adım Flaşlama Rehberi (Ubuntu 20.04) — Redmi Note 8 (`ginkgo`) → Official Project Infinity-X 3.12 (Android 16)

> **Hedef Cihaz:** Redmi Note 8 (`ginkgo`, Qualcomm Snapdragon 665, **Non-Dynamic**, MIUI 12.5 Android 11 `V12.5.2.0.RCOMIXM`, Bootloader Açık)  
> **Hedef ROM:** Official Project Infinity-X 3.12 (Android 16 — GApps)  
> **Kurulum PC:** Okuldaki **Ubuntu 20.04 LTS** PC (RTX 5060) + **Ventoy USB** (`ginkgo-flash/` offline dosyaları hazır!)

---

## Faz 0: Ubuntu 20.04 Offline Hazırlık (İnternet Gerekmez!)

1. **USB Bellekteki Güncel Google Platform Tools'u Aç:**
   - ⚠️ Ubuntu 20.04'ün eski `apt` `adb`/`fastboot` paketini KULLANMA! Ventoy USB'deki hazır paketi çıkar:
     ```bash
     USB="/media/$USER/Ventoy/ginkgo-flash"
     unzip -o "$USB/tools/platform-tools-latest-linux.zip" -d "$HOME/"
     export PATH="$HOME/platform-tools:$PATH"
     adb version
     fastboot --version
     ```
2. **USB İzinleri (`udev` Kuralı — `no permissions` Hatasını Önler):**
   ```bash
   sudo tee /etc/udev/rules.d/51-android.rules >/dev/null <<'EOF'
   SUBSYSTEM=="usb", ATTR{idVendor}=="2717", MODE="0666", GROUP="plugdev"
   SUBSYSTEM=="usb", ATTR{idVendor}=="18d1", MODE="0666", GROUP="plugdev"
   EOF
   sudo udevadm control --reload-rules
   sudo udevadm trigger
   ```
   *(İstersen `fastboot` komutlarını `sudo "$HOME/platform-tools/fastboot" ...` şeklinde de çalıştırabilirsin.)*
3. **Veri Yedeği & Şarj:**
   - Tüm verilerin yedekli olduğundan ve telefonun **en az %50–60 şarjlı** olduğundan emin ol!

---

## Faz 1: Ön Kontrol (Preflight Check)

1. Telefonda **Geliştirici Seçenekleri → USB Hata Ayıklama** aç ve kasa arkası sağlam bir USB portuna bağla.
2. Kontrol scriptini çalıştır:
   ```bash
   chmod +x scripts/preflight-check.sh
   ./scripts/preflight-check.sh
   ```
3. Doğrulanması gereken çıktılar:
   - `product`: **`ginkgo`** *(Note 8T ise `willow`; **`biloba` veya `begonia` çıkarsa DUR!**)*
   - `Android`: **`11`** (MIUI 12.5 — `V12.5.2.0.RCOMIXM`)
   - `unlocked`: **`yes`**

---

## Faz 2: Official Non-Dynamic OrangeFox (`R12.0_1`) Recovery Flaşlama

1. Telefonu **Fastboot** moduna al:
   ```bash
   adb reboot bootloader
   ```
   *(veya kapalıyken **Güç + Ses Kısma**)*
2. Bağlantıyı ve kilidi doğrula:
   ```bash
   fastboot devices
   fastboot getvar product
   fastboot getvar unlocked
   ```
3. Official Non-Dynamic OrangeFox recovery'yi flaşla:
   ```bash
   fastboot flash recovery "$USB/recovery/OrangeFox-R12.0_1-ginkgo-recovery.img"
   ```
4. **KRİTİK ADIM — Doğrudan Recovery'ye Gir:**
   - Sistemi normal başlatma!
   - `fastboot reboot recovery` komutunu dene **VEYA** hemen **Güç + Ses Açma** tuşlarına basılı tutarak OrangeFox logosu gelene kadar bekle.

---

## Faz 3: Temizleme (Wipe) & `adb sideload` ile ROM Flaşlama

OrangeFox açıldığında:

1. **Wipe** menüsüne girip şunları seç ve temizle:
   - `Dalvik / ART Cache`
   - `Cache`
   - `System`
   - `Vendor`
   - `Data`
2. **ADB Sideload Başlat:** OrangeFox'ta **Menu (☰) → ADB & Sideload** → çubuğu kaydır. *(OrangeFox'ta Android 16 şifreleme sorununa takılmamak için en temiz yöntem `adb sideload`'dur!)*
3. Ubuntu terminalinden ROM'u gönder:
   ```bash
   adb sideload "$USB/rom/Project_Infinity-X-3.12-ginkgo-23.09.2026-GAPPS-OFFICIAL.zip"
   ```
   *(İşlem `%47` civarında kısa süre duraksayabilir — **kabloyu çekme!**)*
4. **ZORUNLU ADIM — Format Data:**
   - Sideload bittikten sonra **Wipe → Format Data** → **`yes`** yazıp onayla! *(Basit wipe bootloop'a yol açar; `Format Data` şarttır.)*
5. **Reboot → System** seç! *(Root'u ilk başarılı açılıştan SONRA kuracağız.)*

---

## Faz 4: İlk Açılış & Donanım Testi

1. İlk açılış **5–15 dakika** sürebilir — sabırla bekle.
2. *(Eğer MIUI'den geçerken Mi logosunda takılırsa [`TROUBLESHOOTING_AND_UNBRICK.md`](TROUBLESHOOTING_AND_UNBRICK.md) içindeki `vbmeta` adımını uygula.)*
3. Kurulum sihirbazı bitince test et:
   - [ ] Wi-Fi (2.4 GHz & 5 GHz) + Mobil Veri / VoLTE
   - [ ] Parmak izi okuyucu
   - [ ] Kamera (ön/arka + video — kalite için GCam kurulabilir)
   - [ ] Bluetooth, ses, hızlı şarj

Her şey sağlamsa [`ROOT_AND_PLAY_INTEGRITY.md`](ROOT_AND_PLAY_INTEGRITY.md) rehberine geç!
