# Root & Play Integrity Gizleme Rehberi (`begonia` — Android 16)

Kullanıcı tercihi gereği:
1. **Birincil Hedef:** **KernelSU / KernelSU-Next** (kernel destekliyorsa — banka uygulamalarından gizlenmesi en temiz yöntem).
2. **Yedek Plan:** KernelSU desteği yoksa **Magisk**.
3. **Hedef Sonuç:** Türkiye banka uygulamaları, e-Devlet, WhatsApp ve NFC temassız ödeme sorunsuz çalışacak (`MEETS_BASIC_INTEGRITY` + `MEETS_DEVICE_INTEGRITY`, mümkünse `STRONG`).

---

## Adım 1: ROM'da KernelSU Desteği Var mı Kontrol Et

ROM açıldıktan sonra:
1. Project Infinity-X XDA/SourceForge sürüm notlarına bak (`KSU` / `KernelSU-Next` dahili mi yazıyor?).
2. Ayarlar → Telefon Hakkında → Android sürümü → **Çekirdek (Kernel) sürümü** satırına bak.
3. **KernelSU / KernelSU-Next Manager APK** yükleyip aç:
   - **"Working / Çalışıyor"** yazıyorsa → **KernelSU hazır!** Direkt Adım 3'e geç.
   - **"Not installed / Kurulu değil"** yazıyorsa → Ya `begonia` Android 16 uyumlu bir KSU kerneli flaşlanır, ya da riske girmeden **Adım 2 (Magisk Yedek Planı)** uygulanır.

---

## Adım 2 (Yedek Plan): Magisk Kurulumu

Eğer ROM kerneli KernelSU desteklemiyorsa en güvenli ve evrensel yol **Magisk**'tir:

1. Resmi GitHub deposundan (`topjohnwu/Magisk`) en güncel **Magisk APK** dosyasını indir ve telefona kur.
2. **En Temiz Yöntem (`boot.img` yamalama):**
   - İndirdiğin Project Infinity-X `.zip` dosyasından `boot.img` dosyasını çıkar (eğer `payload.bin` içindeyse `payload-dumper-go` ile çıkar) ve telefona at.
   - Magisk uygulamasını aç → **Yükle (Install)** → **Bir dosya seç ve yama (Select and Patch a File)** → `boot.img` seç.
   - Oluşan `magisk_patched-xxxxx.img` dosyasını PC'ye al.
   - Telefonu Fastboot'a al ve flaşla:
     ```powershell
     fastboot flash boot magisk_patched-xxxxx.img
     fastboot reboot
     ```
3. Telefon açılınca Magisk'i aç; ek kurulum isterse onayla ve yeniden başlat.
4. **Magisk Gizleme Ayarları:**
   - Ayarlar → **Magisk uygulamasını gizle** (rastgele bir isim ver, örn. "Ayarlar Yardımcısı").
   - **Zygisk** aç *(veya Zygisk Next / ReZygisk modülü kullan)*.

---

## Adım 3: Play Integrity & Banka Gizleme Modülleri

Hem **KernelSU / KernelSU-Next** hem de **Magisk** altında modül sekmesinden sırayla kurulacak çekirdek set:

1. **Zygisk Altyapısı:**
   - KernelSU kullanıyorsan: **Zygisk Next** veya **ReZygisk** modülünü kur.
   - Magisk kullanıyorsan: Dahili Zygisk veya **ReZygisk** + **Shamiko** (veya **Zygisk Assistant**).
2. **Play Integrity Fix (PIF):**
   - Güncel aktif fork'u (örn. `PlayIntegrityFix` / `PlayIntegrityFork`) modül olarak kur.
3. **TrickyStore (+ gerekirse güncel keybox):**
   - Bootloader kilidi açık bilgisini (`verifiedBootState`) gizlemek ve `DEVICE` / `STRONG` integrity almak için **TrickyStore** modülünü kur.
   - `/data/adb/tricky_store/target.txt` içine Google Play Services (`com.google.android.gms`), Google Play Store (`com.android.vending`) ve hassas banka uygulamalarının paket adlarını ekle.
4. **Cihazı Yeniden Başlat.**

---

## Adım 4: Doğrulama & Banka Uygulamaları

1. Play Store'dan **Play Integrity API Checker** indirip test et:
   - `MEETS_BASIC_INTEGRITY`: Yeşil ✅
   - `MEETS_DEVICE_INTEGRITY`: Yeşil ✅
   - `MEETS_STRONG_INTEGRITY`: Keybox aktifse Yeşil ✅
2. **Google Play Store → Ayarlar → Hakkında → Play Protect Sertifikası:** "Cihaz sertifikalı" görünmeli. *(Görünmüyorsa Play Store ve Google Play Hizmetleri'nin önbelleğini/verisini temizleyip telefonu yeniden başlat.)*
3. **Banka Uygulamaları & e-Devlet:**
   - **Önemli:** Banka uygulamalarını **ilk kez açmadan önce** KernelSU'da `Umount modules` (varsayılan olarak root verilmeyen uygulamalarda gizlidir) veya Magisk'te **Reddetme Listesi (DenyList)** içine ekle!
   - Bir uygulama root tespit ederse uygulamanın **Depolama → Verileri Temizle** yap, gizleme listesine ekle ve öyle aç.
   - Ekstra katı bankalar için **Hide My Applist (HMA)** (LSPosed ile) kullanılabilir.

---

## Kamera Bonusu (64MP / Geniş Açı)
- Eğer stok kamera uygulamasında ön/geniş açı çöküyorsa veya kalite düşükse:
  - `begonia` için popüler **LMC 8.4** veya **BSG GCam** + `begonia` XML config dosyasını kurarak 64MP ve tüm lensleri çok daha kaliteli kullanabilirsin.
