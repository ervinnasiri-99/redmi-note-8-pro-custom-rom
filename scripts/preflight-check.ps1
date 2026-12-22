<#
.SYNOPSIS
    Redmi Note 8 Pro (begonia) Custom ROM Preflight Check Script
.DESCRIPTION
    Checks ADB/Fastboot availability on Windows and inspects connected device
    codename, Android version, and bootloader unlock status before flashing.
#>

$ErrorActionPreference = "Continue"

Write-Host "============================================================" -ForegroundColor Cyan
Write-Host " Redmi Note 8 Pro (begonia) - Preflight Check" -ForegroundColor Cyan
Write-Host "============================================================" -ForegroundColor Cyan
Write-Host ""

# 1. Check ADB & Fastboot
$adb = Get-Command adb -ErrorAction SilentlyContinue
$fastboot = Get-Command fastboot -ErrorAction SilentlyContinue

if (-not $adb) {
    Write-Host "[HATA] 'adb' PATH icinde bulunamadi!" -ForegroundColor Red
    Write-Host "       Kurmak icin: winget install Google.PlatformTools" -ForegroundColor Yellow
} else {
    Write-Host "[OK] adb bulundu: $($adb.Source)" -ForegroundColor Green
    & adb version | Select-Object -First 2
}

if (-not $fastboot) {
    Write-Host "[HATA] 'fastboot' PATH icinde bulunamadi!" -ForegroundColor Red
    Write-Host "       Kurmak icin: winget install Google.PlatformTools" -ForegroundColor Yellow
} else {
    Write-Host "[OK] fastboot bulundu: $($fastboot.Source)" -ForegroundColor Green
    & fastboot --version | Select-Object -First 1
}

Write-Host ""
Write-Host "--- ADB Cihaz Kontrolu ---" -ForegroundColor Cyan
if ($adb) {
    $adbDevices = & adb devices
    $adbDevices | ForEach-Object { Write-Host $_ }

    $connectedAdb = $adbDevices | Where-Object { $_ -match "\tdevice$" }
    if ($connectedAdb) {
        $device = (& adb shell getprop ro.product.device).Trim()
        $model = (& adb shell getprop ro.product.model).Trim()
        $androidVer = (& adb shell getprop ro.build.version.release).Trim()
        $miuiVer = (& adb shell getprop ro.miui.ui.version.name).Trim()
        $incVer = (& adb shell getprop ro.build.version.incremental).Trim()

        Write-Host ""
        Write-Host "Cihaz Kod Adi : $device" -ForegroundColor White
        Write-Host "Model         : $model" -ForegroundColor White
        Write-Host "Android Surum : $androidVer" -ForegroundColor White
        Write-Host "MIUI Surumu   : $miuiVer ($incVer)" -ForegroundColor White

        if ($device -ne "begonia") {
            Write-Host "[UYARI] Cihaz kod adi 'begonia' DEGIL! ($device) Flaslama YAPMA!" -ForegroundColor Red
        } else {
            Write-Host "[OK] Cihaz kod adi dogrulandi: begonia" -ForegroundColor Green
        }

        if ($androidVer -lt "11") {
            Write-Host "[KRITIK UYARI] Android surumu 11'den dusuk ($androidVer)!" -ForegroundColor Red
            Write-Host "               Once stok MIUI 12.5 (Android 11) yuklenmelidir!" -ForegroundColor Red
        } else {
            Write-Host "[OK] Android tabani uygun ($androidVer)" -ForegroundColor Green
        }
    } else {
        Write-Host "[BILGI] ADB modunda bagli/yetkili cihaz yok (Fastboot modundaysa normal)." -ForegroundColor Yellow
    }
}

Write-Host ""
Write-Host "--- Fastboot Cihaz Kontrolu ---" -ForegroundColor Cyan
if ($fastboot) {
    $fbDevices = & fastboot devices
    if ($fbDevices) {
        $fbDevices | ForEach-Object { Write-Host $_ }
        Write-Host ""
        Write-Host "Fastboot degiskenleri okunuyor..." -ForegroundColor White
        & fastboot getvar product 2>&1 | ForEach-Object { Write-Host $_ }
        & fastboot getvar unlocked 2>&1 | ForEach-Object { Write-Host $_ }
        & fastboot getvar anti 2>&1 | ForEach-Object { Write-Host $_ }
    } else {
        Write-Host "[BILGI] Fastboot modunda bagli cihaz yok." -ForegroundColor Yellow
    }
}

Write-Host ""
Write-Host "============================================================" -ForegroundColor Cyan
Write-Host " Kontrol tamamlandi. Flaslama oncesi tum [OK] sartlarini teyit et!" -ForegroundColor Cyan
Write-Host "============================================================" -ForegroundColor Cyan
