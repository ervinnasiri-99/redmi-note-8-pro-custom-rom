# Adım Adım Flaşlama Rehberi (Ubuntu 20.04) — Redmi Note 8 Pro (`begonia`) → Project Infinity-X (Android 16)

> **Hedef Cihaz:** Redmi Note 8 Pro (`begonia`, Global NFC, MIUI 12.5 Android 11, Bootloader Açık)  
> **Hedef ROM:** Project Infinity-X (Android 16 — GApps)  
> **Kurulum PC:** Okuldaki **Ubuntu 20.04 LTS** PC (RTX 5060)

---

## Faz 0: Ubuntu 20.04 Hazırlığı ve Dosyalar

1. **Güncel Google Android Platform Tools (ADB & Fastboot) Kurulumu:**
   - ⚠️ **ÖNEMLİ:** Ubuntu 20.04'ün `sudo apt install adb fastboot` paketleri çok eskidir ve Android 16 `adb sideload` / dynamic partition işlemlerinde hata verebilir. Doğrudan Google'ın güncel Linux arşivini indir:
     ```bash
     curl -LO https://dl.google.com/android/repository/platform-tools-latest-linux.zip
     unzip -o platform-tools-latest-linux.zip -d "$HOME/"
     export PATH="$HOME/platform-tools:$PATH"
     adb version
     fastboot --version
     ```
2. **USB İzinleri (`udev` Kuralı — `no permissions` Hatasını Önler):**
   - Xiaomi (`2717`) ve MediaTek (`0e8d`) cihazları için (eğer okul PC'sinde `sudo` yetkin varsa):
     ```bash
     sudo tee /etc/udev/rules.d/51-android.rules >/dev/null <<'EOF'
     SUBSYSTEM=="usb", ATTR{idVendor}=="2717", MODE="0666", GROUP="plugdev"
     SUBSYSTEM=="usb", ATTR{idVendor}=="0e8d", MODE="0666", GROUP="plugdev"
     SUBSYSTEM=="usb", ATTR{idVendor}=="18d1", MODE="0666", GROUP="plugdev"
     EOF
     sudo udevadm control --reload-rules
     sudo udevadm trigger
     ```
   - *Eğer `udev` ayarlamak istemezsen `fastboot` komutlarını `sudo "$HOME/platform-tools/fastboot" ...` şeklinde de çalıştırabilirsin.*
3. **İndirilecek Dosyalar (Tek bir `~/begonia-flash/` klasörüne topla):**
   - **ROM:** En güncel `Project Infinity-X` Android 16 **GApps** `.zip` dosyası (`begonia` — Dynamic veya Static seçimini not et).
   - **Recovery:** ROM konusuyla birebir uyumlu **`PBRP-4.0-krispgece.img`** (Dynamic + Static destekli recovery).
   - **Root (Sonraki faz için):** KernelSU / KernelSU-Next Manager `.apk` (veya yedek olarak Magisk `.apk`) + `PIF` & `TrickyStore` modül `.zip` dosyaları.
4. **Veri Yedeği:**
   - Telefonun içindeki tüm fotoğraf, WhatsApp yedeği, rehber ve dosyaların yedeği alındığından emin ol — **`Format Data` dahili hafızayı tamamen siler!**

---

## Faz 1: Ön Kontrol (Preflight Check)

1. Telefonda **Geliştirici Seçenekleri → USB Hata Ayıklama** aç ve PC'ye bağla (mümkünse kasa arkası sağlam bir USB portu kullan).
2. Bu repodaki Bash kontrol scriptini çalıştır:
   ```bash
   chmod +x scripts/preflight-check.sh
   ./scripts/preflight-check.sh
   ```
3. Doğrulanması gereken çıktılar:
   - `product`: `begonia`
   - `Android`: `11` (MIUI 12.5)
   - `unlocked`: `yes`

---

## Faz 2: Custom Recovery (`PBRP-4.0-krispgece`) Flaşlama

1. Telefonu **Fastboot** moduna al:
   - ADB üzerinden: `adb reboot bootloader`
   - Veya telefon kapalıyken **Güç + Ses Kısma** tuşlarına basılı tut.
2. Fastboot bağlantısını ve kilidi teyit et:
   ```bash
   fastboot devices
   fastboot getvar product
   fastboot getvar unlocked
   ```
3. Recovery imajını flaşla:
   ```bash
   fastboot flash recovery ~/begonia-flash/PBRP-4.0-krispgece.img
   ```
   *(Dosya adı farklıysa kendi indirdiğin `.img` adını yaz.)*
4. **KRİTİK ADIM — Doğrudan Recovery'ye Gir:**
   - Sistemi normal başlatma! Yoksa stok MIUI recovery'yi geri yazar.
   - `fastboot reboot recovery` komutunu dene **VEYA** telefon yeniden başlarken hemen **Güç + Ses Açma** tuşlarına basılı tut ve PBRP logosu gelene kadar bırakma.

---

## Faz 3: Temizleme (Wipe & Format Data)

PBRP / Custom Recovery açıldığında:

1. **Wipe → Format Data** seçeneğine gir.
2. Kutucuğa **`yes`** yazıp onayla. *(Şifrelemeyi tamamen kaldırır ve temiz kurulum hazırlar.)*
3. Geri dön → **Reboot → Recovery** yap. *(Yeni bölümleme ve dosya sisteminin temiz mount edilmesi için önerilir.)*
4. *(İsteğe bağlı / ROM konusunda belirtildiyse)* **Wipe → Advanced Wipe** içinden `Dalvik / ART Cache`, `Cache`, `Data` seçip temizle.

---

## Faz 4: Project Infinity-X (Android 16 GApps) Flaşlama

### Yöntem A — ADB Sideload (Önerilen, Şifreleme Sorunu Olmaz)
1. Recovery içinde **Advanced → ADB Sideload** seç, alt çubuğu kaydırarak sideload'u başlat.
2. Ubuntu terminalinden ROM dosyasını gönder:
   ```bash
   adb sideload ~/begonia-flash/Project_Infinity-X-<surum>-begonia-GAPPS.zip
   ```
3. İşlem `%47` civarında kısa süre bekleyebilir — **kabloyu çekme!** `Total xfer: 1.00x` veya başarı mesajı gelene kadar bekle.

### Yöntem B — MicroSD Kart / USB OTG (Varsa)
1. ROM `.zip` dosyasını MicroSD/OTG'ye kopyala.
2. Recovery içinde **Install** → depolamayı MicroSD/OTG seç → ROM `.zip` dosyasına dokun ve kaydırarak flaşla.

---

## Faz 5: İlk Açılış ve Doğrulama

1. Flaşlama bitince (ROM konusunda ekstra `Format Data` isteniyorsa tekrar `Format Data -> yes` yap, istenmiyorsa direkt geç) **Reboot → System** seç.
2. **İlk açılış 5–15 dakika sürebilir.** Panik yapma, kapatmaya çalışma!
3. Kurulum sihirbazını geçtikten sonra şunları hemen test et:
   - [ ] Wi-Fi & Mobil Veri / Arama / VoLTE
   - [ ] Parmak izi okuyucu
   - [ ] Arka kamera (ana + geniş açı) & Ön kamera
   - [ ] NFC açma/kapama
   - [ ] Ses & Bluetooth
   - [ ] Hızlı şarj göstergesi

Her şey sağlamsa [`ROOT_AND_PLAY_INTEGRITY.md`](ROOT_AND_PLAY_INTEGRITY.md) rehberine geç!
