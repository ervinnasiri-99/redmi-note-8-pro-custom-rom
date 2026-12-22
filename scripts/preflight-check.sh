#!/usr/bin/env bash
# Redmi Note 8 Pro (begonia) Custom ROM Preflight Check — Ubuntu 20.04 (Linux)

set -u

echo "============================================================"
echo " Redmi Note 8 Pro (begonia) - Ubuntu 20.04 Preflight Check"
echo "============================================================"
echo ""

# 1. Check ADB & Fastboot
ADB_BIN="$(command -v adb || true)"
FB_BIN="$(command -v fastboot || true)"

if [[ -z "$ADB_BIN" ]]; then
  echo "[HATA] 'adb' PATH icinde bulunamadi!"
  echo "       Ubuntu 20.04 apt surumu eskidir; guncel Google platform-tools indir:"
  echo "       curl -LO https://dl.google.com/android/repository/platform-tools-latest-linux.zip"
  echo "       unzip -o platform-tools-latest-linux.zip -d ~/ && export PATH=\"\$HOME/platform-tools:\$PATH\""
else
  echo "[OK] adb bulundu: $ADB_BIN"
  adb version | head -n 2
  if [[ "$ADB_BIN" == "/usr/bin/adb" ]]; then
    echo "[UYARI] /usr/bin/adb (Ubuntu 20.04 apt surumu) eski olabilir! Android 16 sideload icin ~/platform-tools onerilir."
  fi
fi

if [[ -z "$FB_BIN" ]]; then
  echo "[HATA] 'fastboot' PATH icinde bulunamadi!"
else
  echo "[OK] fastboot bulundu: $FB_BIN"
  fastboot --version | head -n 1
fi

echo ""
echo "--- ADB Cihaz Kontrolu ---"
if [[ -n "$ADB_BIN" ]]; then
  adb devices
  if adb devices | grep -qE $'\tdevice$'; then
    DEVICE="$(adb shell getprop ro.product.device | tr -d '\r\n')"
    MODEL="$(adb shell getprop ro.product.model | tr -d '\r\n')"
    ANDROID_VER="$(adb shell getprop ro.build.version.release | tr -d '\r\n')"
    MIUI_VER="$(adb shell getprop ro.miui.ui.version.name | tr -d '\r\n')"
    INC_VER="$(adb shell getprop ro.build.version.incremental | tr -d '\r\n')"

    echo ""
    echo "Cihaz Kod Adi : $DEVICE"
    echo "Model         : $MODEL"
    echo "Android Surum : $ANDROID_VER"
    echo "MIUI Surumu   : $MIUI_VER ($INC_VER)"

    if [[ "$DEVICE" != "begonia" ]]; then
      echo "[UYARI] Cihaz kod adi 'begonia' DEGIL! ($DEVICE) Flaslama YAPMA!"
    else
      echo "[OK] Cihaz kod adi dogrulandi: begonia"
    fi

    if [[ "${ANDROID_VER%%.*}" -lt 11 ]]; then
      echo "[KRITIK UYARI] Android surumu 11'den dusuk ($ANDROID_VER)!"
      echo "               Once stok MIUI 12.5 (Android 11) yuklenmelidir!"
    else
      echo "[OK] Android tabani uygun ($ANDROID_VER)"
    fi
  else
    echo "[BILGI] ADB modunda bagli/yetkili cihaz yok (no permissions goruyorsan udev veya sudo gerekebilir)."
  fi
fi

echo ""
echo "--- Fastboot Cihaz Kontrolu ---"
if [[ -n "$FB_BIN" ]]; then
  FB_OUT="$(fastboot devices 2>&1 || true)"
  if [[ -n "$FB_OUT" ]]; then
    echo "$FB_OUT"
    if echo "$FB_OUT" | grep -qi "no permissions"; then
      echo "[UYARI] USB izni yok! 'sudo $(command -v fastboot) devices' dene veya Xiaomi/Google udev kurali ekle."
    else
      echo ""
      echo "Fastboot degiskenleri okunuyor..."
      fastboot getvar product 2>&1 || true
      fastboot getvar unlocked 2>&1 || true
      fastboot getvar anti 2>&1 || true
    fi
  else
    echo "[BILGI] Fastboot modunda bagli cihaz yok (veya sudo fastboot devices dene)."
  fi
fi

echo ""
echo "============================================================"
echo " Kontrol tamamlandi. Flaslama oncesi tum [OK] sartlarini teyit et!"
echo "============================================================"
