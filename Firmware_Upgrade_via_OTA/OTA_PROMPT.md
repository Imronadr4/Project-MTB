# Prompt: OTA Firmware Upgrade di CYBT-213043-EVAL

> Cara pakai: salin seluruh isi file ini ke AI lain, lalu tulis pertanyaanmu di bagian "Pertanyaan saya" paling bawah.
> Kalau AI-nya bisa menerima file, lampirkan juga `makefile`, `wiced_bt_cfg.c`, dan `ota_firmware_upgrade.c`.

## Instruksi untuk AI

Kamu membantu saya menjalankan update firmware lewat Bluetooth LE (OTA) dengan ModusToolbox BTSDK.

- Jawab dalam bahasa Indonesia yang sederhana, langkah demi langkah.
- Bedakan fakta yang sudah dicek dengan dugaan. Bagian "Belum terbukti" di bawah jangan dianggap sudah berhasil.
- Kalau butuh informasi, minta log serial, screenshot aplikasi, atau isi file. Jangan menebak.
- Jangan menyarankan Program lewat USB pada langkah yang seharusnya hanya Build.

## Tujuan

Mengirim firmware baru dari HP Android ke board CYBT-213043-EVAL lewat Bluetooth LE, lalu membuktikan hasilnya dari teks versi di log serial.

## Lingkungan

| Item | Nilai |
|---|---|
| Project | `C:\Users\andriansyah\Documents\Lev3\Type2\Firmware_Upgrade_via_OTA` |
| Asal project | Contoh resmi Infineon "OTA Firmware Upgrade" (BTSDK) |
| PC | Windows 11, Bluetooth Intel |
| HP | Xiaomi, HyperOS 3, Android 16 |
| Board tujuan | CYBT-213043-EVAL (modul CYBT-213043-02, chip CYW20819) |
| Board sebelumnya | CYW920819M2EVB-01 |
| Port saat ini | COM20 = HCI UART (Program), COM21 = Peripheral UART (log, 115200) |
| Nama BLE | `OTA_FW_UPGRADE` |
| Library OTA | btsdk-ota release-v4.5.1 |
| Aplikasi Android | LeOTAApp (LE OTA App), sudah terpasang di HP |
| adb | `%USERPROFILE%\platform-tools\adb.exe` |

Nomor COM bisa berubah. Cek di Device Manager.

## Status terakhir (22 Desember 2026, 16:37)

Sudah:

- LeOTAApp terpasang di HP.
- `wiced_bt_cfg.c` baris 132: `.max_mtu_size = 247` (sebelumnya 517).
- `ota_firmware_upgrade.c` baris 240: teksnya `OTA V2 %s Start`.

Belum:

- `makefile` baris 50 masih `TARGET=CYW920819M2EVB-01`.
- `CYBT-213043-EVAL` belum ada di `SUPPORTED_TARGETS`.
- BSP CYBT-213043-EVAL belum ter-download.
- Belum ada `.ota.bin` untuk CYBT-213043-EVAL. File yang ada masih untuk board lama.

## Masalah yang sudah ditemukan

### Transfer macet di offset 514

- Gejala: LeOTAApp berhenti di `ProcessProgress offset: 514 of total: 53485`, dan log serial hanya berisi `app_timeout`.
- Penyebab yang paling mungkin: Android 14 ke atas meminta MTU 517. LeOTAApp mengirim MTU - 3 = 514 byte per paket, sedangkan batas satu nilai atribut GATT adalah 512 byte.
- Perbaikan: `max_mtu_size` di board diubah menjadi 247, sehingga ukuran paket menjadi 244 byte.
- Firmware dengan MTU 247 harus masuk ke board lewat USB dulu. OTA berikutnya baru memakai MTU itu.

### Install LeOTAApp di Android 15 ke atas

- APK memakai target SDK 23, jadi instalasi biasa ditolak. Solusinya `adb install --bypass-low-target-sdk-block`.
- Di Xiaomi, error `INSTALL_FAILED_USER_RESTRICTED` diatasi dengan mengaktifkan **Install via USB** di Developer options, lalu menyetujui popup di HP.

## Belum terbukti

- Perbaikan MTU 247 belum dikonfirmasi berhasil.
- Build dan OTA di CYBT-213043-EVAL belum pernah dicoba.
- CYBT-213043-EVAL tidak ada di daftar board resmi project ini. Alasan mencobanya: chip-nya sama (CYW20819) dan kode library OTA punya konfigurasi untuk board ini.

## Langkah kerja

### 1. Ganti BSP

1. Di `makefile`, tambahkan board ke akhir `SUPPORTED_TARGETS`. Perhatikan tanda `\` di baris sebelumnya:

   ```make
     CYW920820M2EVB-01 \
     CYBT-213043-EVAL
   ```

2. Buka Library Manager, tambahkan BSP **CYBT-213043-EVAL**, jadikan **Active**, lalu klik **Update**.
3. Pastikan `makefile` berisi `TARGET=CYBT-213043-EVAL`.
4. Di Quick Panel, klik **Generate Launches**.

### 2. Program firmware awal (V2) lewat USB

1. Masuk mode Recover: tahan **Recover**, tahan **Reset**, lepas **Reset**, tunggu 1 detik, lepas **Recover**.
2. Klik **Program**.
3. Buka COM21 dengan baud 115200, lalu tekan **Reset**.
4. Log harus menampilkan `OTA V2 OTA_FW_UPGRADE Start`.

### 3. Buat firmware baru (V3)

1. Ubah `ota_firmware_upgrade.c` baris 240:

   ```c
   WICED_BT_TRACE("OTA V3 %s Start\n", app_cfg_settings.device_name);
   ```

2. Save, lalu **Build saja, jangan Program**.

### 4. Kirim file ke HP

Aktifkan USB debugging di HP, lalu jalankan di PowerShell:

```powershell
cd $env:USERPROFILE\platform-tools
.\adb push "C:\Users\andriansyah\Documents\Lev3\Type2\Firmware_Upgrade_via_OTA\build\CYBT-213043-EVAL\Debug\OTA_FirmwareUpgrade_CYBT-213043-EVAL.ota.bin" /sdcard/Download/
```

Jangan memakai file yang namanya berisi `CYW920819M2EVB-01`, karena itu untuk board lama.

### 5. Jalankan OTA dari HP

1. Nyalakan Bluetooth dan Lokasi. Tutup LE OTA App dari recent apps, lalu buka lagi.
2. Tap **Tap to select OTA image**, lalu pilih file `.ota.bin` untuk CYBT-213043-EVAL di folder Download.
3. Tap **Tap to select a device**, lalu pilih `OTA_FW_UPGRADE`.
4. Tap **Connect** dan tunggu sampai `Connected`.
5. Tap **Update** satu kali. Tombolnya berubah menjadi **Abort**. Itu normal dan jangan ditekan.
6. Offset harus naik per 244 byte sampai muncul `Success`.
7. Jangan cabut USB sampai board selesai reboot. Firmware baru disalin di flash internal saat reboot.

## Kriteria berhasil

Setelah board reboot sendiri, COM21 menampilkan:

```
OTA V3 OTA_FW_UPGRADE Start
```

## Kalau bermasalah

| Gejala | Yang dicek |
|---|---|
| `TARGET ... not supported` saat build | `SUPPORTED_TARGETS` di `makefile` |
| Gagal Program | Ulangi mode Recover, lalu cek port HCI UART |
| Tidak ada log | Port Peripheral UART dan baud 115200 |
| `OTA_FW_UPGRADE` tidak muncul | Lokasi, izin aplikasi, koneksi dari perangkat lain, lalu Reset board |
| `Invalid Image File` | File OTA belum dipilih |
| Macet di offset 514 | Board masih memakai firmware dengan MTU 517 |
| `Aborted` | Tombol Abort tertekan atau verifikasi gagal. Lihat log serial |

## Catatan keamanan

Konfigurasi ini hanya untuk belajar. OTA bisa dilakukan tanpa pairing, dan firmware hanya dicek dengan CRC32. Untuk produk, aktifkan `OTA_SEC_FW_UPGRADE=1` dengan pasangan key sendiri dan wajibkan pairing.

## Pertanyaan saya

[Tulis di sini: posisi langkah sekarang, pesan error, dan isi log COM21]
