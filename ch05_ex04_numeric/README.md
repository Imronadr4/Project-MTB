# ch05_ex04_numeric

Contoh aplikasi BLE peripheral untuk pairing dengan metode Numeric Comparison. Aplikasi juga mendemonstrasikan penyimpanan bonding data di NVRAM, layanan GATT sederhana, notifikasi counter, dan indikator LED.

## Perangkat dan project

- Project ModusToolbox dengan target default `CYW920819M2EVB-01` (lihat `TARGET` di `makefile`).
- Source utama aplikasi: `app.c`.
- Build dan program project melalui ModusToolbox sesuai konfigurasi board dan SDK yang terpasang.

## Alur Numeric Comparison

1. Aplikasi mulai mengiklankan diri sebagai BLE peripheral.
2. Saat proses pairing meminta konfirmasi, stack mengirim event `BTM_USER_CONFIRMATION_REQUEST_EVT`.
3. Kode angka 6 digit ditampilkan melalui debug UART. Bandingkan angka pada terminal dengan angka pada perangkat BLE yang melakukan pairing.
4. Jika angkanya sama, kirim karakter `y` melalui PUART. Jika berbeda, kirim `n`.
5. Aplikasi meneruskan pilihan ke stack menggunakan `wiced_bt_dev_confirm_req_reply()`.

IO capability dikonfigurasi sebagai `BTM_IO_CAPABILITIES_DISPLAY_AND_YES_NO_INPUT`, dengan Secure Connections, MITM, dan bonding diminta pada konfigurasi pairing.

## Kontrol aplikasi

| Input/aksi | Hasil |
| --- | --- |
| Tekan tombol `USER_BUTTON1` | Menambah nilai counter. Jika client terhubung dan notification pada CCCD aktif, counter dikirim sebagai notifikasi GATT. |
| Tulis karakter LED melalui GATT | Mengubah keadaan `LED2`. |
| Kirim `y` melalui PUART | Menerima konfirmasi Numeric Comparison. |
| Kirim `n` melalui PUART | Menolak konfirmasi Numeric Comparison. |
| Kirim `e` melalui PUART saat tidak terhubung | Menghapus data bonding aplikasi dan meminta perangkat kembali ke bonding mode. |

Perintah `e` ditolak saat perangkat masih terhubung. Penghapusan ini menghapus record `VSID_BONDINFO`; record local identity keys yang berada di VSID terpisah tidak ikut dihapus oleh kode ini.

## Penyimpanan key dan data

| Data | Penyimpanan | Kapan dibaca/ditulis |
| --- | --- | --- |
| Link keys perangkat pasangan dan 2 byte CCCD | Struktur `bondinfo` di `VSID_BONDINFO` (`WICED_NVRAM_VSID_START`) | Link keys ditulis saat stack memberi event update. CCCD ditulis saat client mengubah konfigurasi notifikasi. Record dibaca saat Bluetooth aktif dan CCCD dipulihkan setelah koneksi terenkripsi. |
| Local identity keys perangkat | `VSID_LOCAL_IDENTITY_KEYS` (`WICED_NVRAM_VSID_START + 1`) | Ditulis saat stack memberi event update dan dibaca saat stack meminta identity keys. |
| Numeric Comparison code dan jawaban `y`/`n` | Tidak disimpan oleh aplikasi ini | Angka ditampilkan untuk konfirmasi; jawaban hanya diteruskan ke stack. |
| Counter, nilai karakteristik GATT lainnya, dan alamat sementara `tempRemoteBDA` | RAM | Tidak ada penyimpanan NVRAM untuk data ini pada kode aplikasi. |

VSID adalah ID record yang diberikan ke API NVRAM WICED, bukan alamat fisik flash yang ditentukan di `app.c`. Lokasi fisik dan detail implementasi penyimpanan ditangani platform/SDK.

## Cara memeriksa

1. Buka serial/debug UART yang dikonfigurasi untuk board dan pantau log saat aplikasi mulai.
2. Cari pesan `Bonding info found in NVRAM` untuk mengetahui apakah pembacaan `VSID_BONDINFO` berhasil, atau `No bonding info found in NVRAM` jika belum ada record yang dapat dibaca.
3. Saat pairing, pastikan kode Numeric Comparison muncul di log dan masukkan `y` atau `n` melalui PUART.
4. Untuk memeriksa hasil penyimpanan, gunakan status hasil API NVRAM dan pesan error di log. Jalur penyimpanan link keys dan local identity keys memeriksa status tulis.
5. Untuk menguji pemulihan bonding, lakukan pairing, putuskan koneksi, lalu restart board dan lihat apakah bonding info ditemukan.

Log saat ini mencetak byte alamat pasangan, link keys, CCCD, dan local identity keys. Jangan membagikan log tersebut atau mengaktifkan dump key di firmware produksi karena dapat mengungkap material autentikasi.

### Catatan pemeriksaan CCCD

Jalur tulis CCCD memanggil `wiced_hal_write_nvram()`, tetapi tidak memeriksa nilai status hasilnya sebelum mencetak pesan. Karena itu, pesan tersebut saja belum membuktikan penulisan CCCD berhasil. Periksa atau tambahkan penanganan status sebelum mengandalkan log itu sebagai konfirmasi.

## Catatan implementasi

- `bond_mode` menentukan perilaku keamanan aplikasi dan pola kedip LED saat advertising.
- Saat boot, `bond_mode` ditetapkan sebagai bonded jika pembacaan record `VSID_BONDINFO` berhasil.
- Perintah `e` menghapus bonded device dari stack, address resolution database, dan record `VSID_BONDINFO`, kemudian kembali ke bonding mode.
- GATT database dan nama perangkat sebagian berasal dari konfigurasi/generated source ModusToolbox.
