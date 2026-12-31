# ch05_ex02_bond — BLE Pairing & Bonding (CYW20819)

Program peripheral BLE untuk board **CYW920819M2EVB-01** yang:

- melakukan **pairing** (LE Secure Connections, Just Works) dengan HP,
- **menyimpan kunci (bonding)** ke NVRAM supaya saat tersambung ulang tidak perlu pairing lagi,
- menyimpan status **notify (CCCD)** agar langganan notify tetap aktif setelah reconnect/restart,
- memakai **RPA (Resolvable Private Address)** yang berganti tiap 900 detik,
- mencetak setiap tahap pairing/bonding beserta isi kunci ke **serial terminal (PUART)**.

---

## Daftar isi

1. [Perangkat yang dibutuhkan](#1-perangkat-yang-dibutuhkan)
2. [Struktur file](#2-struktur-file)
3. [Konfigurasi penting](#3-konfigurasi-penting)
4. [GATT database](#4-gatt-database)
5. [Build, flash, dan port serial](#5-build-flash-dan-port-serial)
6. [Cara mencoba](#6-cara-mencoba)
7. [Indikator LED](#7-indikator-led)
8. [Alur pairing & bonding di kode](#8-alur-pairing--bonding-di-kode)
9. [Cara kunci disimpan ke NVRAM](#9-cara-kunci-disimpan-ke-nvram)
10. [Output serial terminal](#10-output-serial-terminal)
11. [Alamat (address) dan RPA](#11-alamat-address-dan-rpa)
12. [Melihat HCI log di BTSpy](#12-melihat-hci-log-di-btspy)
13. [Troubleshooting](#13-troubleshooting)
14. [Catatan keamanan](#14-catatan-keamanan)

---

## 1. Perangkat yang dibutuhkan

| Item | Keterangan |
|---|---|
| Board | CYW920819M2EVB-01 (`TARGET=CYW920819M2EVB-01`, [makefile](makefile) baris 47) |
| Software | ModusToolbox 3.x + WICED BT SDK (`mtb_shared/wiced_btsdk`, baselib 20819A1 v4.8.0) |
| HP | Aplikasi BLE scanner, mis. nRF Connect / LightBlue / CySmart |
| Serial terminal | Tera Term / PuTTY / terminal lain |
| Opsional | **ClientControl + BTSpy** untuk melihat HCI log |

---

## 2. Struktur file

| File | Isi |
|---|---|
| [app.c](app.c) | Seluruh logika aplikasi: event Bluetooth, pairing/bonding, NVRAM, GATT, tombol, PUART |
| [app_bt_cfg.c](app_bt_cfg.c) | Konfigurasi stack Bluetooth (`wiced_bt_cfg_settings`), termasuk `rpa_refresh_timeout` |
| [GeneratedSource/cycfg_gatt_db.c](GeneratedSource/cycfg_gatt_db.c) | Definisi GATT database (hasil Bluetooth Configurator) |
| [GeneratedSource/cycfg_gatt_db.h](GeneratedSource/cycfg_gatt_db.h) | Nomor handle GATT |
| [makefile](makefile) | Target board, `BT_DEVICE_ADDRESS`, dll. |

---

## 3. Konfigurasi penting

### 3.1 Keamanan pairing ([app.c](app.c) baris 201)

```c
auth_req     = BTM_LE_AUTH_REQ_SC_MITM_BOND;     // Secure Connections + MITM + Bonding
local_io_cap = BTM_IO_CAPABILITIES_NONE;         // tidak ada layar/keyboard
init_keys    = BTM_LE_KEY_PENC | BTM_LE_KEY_PID; // tukar LTK + IRK
resp_keys    = BTM_LE_KEY_PENC | BTM_LE_KEY_PID;
max_key_size = 0x10;                             // 16 byte
oob_data     = BTM_OOB_NONE;
```

Karena IO capability = NONE, metode yang dipakai adalah **Just Works** (tanpa PIN). Flag MITM hanya *diminta*; dengan Just Works hasil akhirnya tidak terautentikasi MITM.

LE Secure Connections aktif di SDK ini: `SMP_LE_SC_INCLUDED = TRUE` di `internal/buildcfg.h` baris 145.

### 3.2 RPA ([app_bt_cfg.c](app_bt_cfg.c) baris 188)

```c
.rpa_refresh_timeout = WICED_BT_CFG_DEFAULT_RANDOM_ADDRESS_CHANGE_TIMEOUT, // 900 detik
```

| Nilai | Arti |
|---|---|
| `WICED_BT_CFG_DEFAULT_RANDOM_ADDRESS_NEVER_CHANGE` (0) | RPA mati |
| `WICED_BT_CFG_DEFAULT_RANDOM_ADDRESS_CHANGE_TIMEOUT` (900) | RPA aktif, berganti tiap 900 detik |
| Angka lain | RPA aktif, berganti tiap *n* detik |

### 3.3 Alamat board ([makefile](makefile) baris 96)

```make
BT_DEVICE_ADDRESS?=random
```

Alamat identitas board dibuat **acak setiap kali build** (`20819A1` + 5 digit acak). Jadi setiap build + flash, identity address board berubah, dan HP harus pairing ulang (hapus device lama di HP juga).

### 3.4 Slot NVRAM ([app.c](app.c) baris 43–44)

| Define | VSID | Isi |
|---|---|---|
| `VSID_BONDINFO` | `0x200` | `struct bondinfo` = CCCD + kunci HP |
| `VSID_LOCAL_IDENTITY_KEYS` | `0x201` | Kunci identitas board (IRK lokal) |

---

## 4. GATT database

Dari [cycfg_gatt_db.c](GeneratedSource/cycfg_gatt_db.c) dan [cycfg_gatt_db.h](GeneratedSource/cycfg_gatt_db.h):

| Handle | Nama | Properti | Butuh enkripsi? |
|---|---|---|---|
| `0x0003` | GAP Device Name | Read | Tidak |
| `0x0009` | MySvc **LED** | Read, Write, Write No Response | Tidak |
| `0x000B` | MySvc **Counter** | Read, Notify | Ya (read) |
| `0x000C` | Counter **CCCD** | Read, Write | **Ya** (read & write) |

Karena CCCD butuh enkripsi, saat HP pertama kali menyalakan notify sebelum pairing, board menolak dengan **Insufficient Authentication**. Itulah yang memicu HP untuk melakukan pairing.

---

## 5. Build, flash, dan port serial

### Build
Dari Eclipse IDE / VS Code ModusToolbox: **Build**. Atau lewat modus-shell:

```bash
cd ch05_ex02_bond
make build -j8
```

### Flash
```bash
make program
```

### Port serial
Board punya 2 port COM:

| Port | Fungsi | Dibuka dengan |
|---|---|---|
| **PUART** | Log aplikasi `WICED_BT_TRACE` + input perintah | Serial terminal, **115200**, 8N1 |
| **HCI UART** | HCI trace | ClientControl → BTSpy |

`WICED_BT_TRACE` diarahkan ke PUART oleh `wiced_set_debug_uart(WICED_ROUTE_DEBUG_TO_PUART)` di `application_start` ([app.c](app.c) baris 113).

---

## 6. Cara mencoba

### 6.1 Pairing pertama
1. Flash board, buka terminal PUART.
2. Di HP, buka aplikasi BLE scanner, cari device bernama `<inits>_bond`, lalu **Connect**.
3. Buka service MySvc, aktifkan **Notify** pada characteristic Counter.
4. HP menampilkan permintaan pairing → **Pair**.
5. Terminal menampilkan tahap pairing, isi kunci yang disimpan, lalu `PAIRED + BONDED`.
6. Tekan tombol **USER BUTTON 1** di board → nilai counter bertambah dan dikirim sebagai notify ke HP.

### 6.2 Reconnect tanpa pairing
1. Disconnect dari HP.
2. Connect lagi.
3. Terminal menampilkan `[RECONNECT] LOAD KEYS dari NVRAM`. Tidak ada tahap pairing.
4. Notify langsung aktif karena CCCD dipulihkan (`Restored saved CCCD info`).

Bisa juga reset board dulu: data bond tetap ada karena disimpan di NVRAM.

### 6.3 Menghapus bond
1. Disconnect dari HP.
2. Ketik **`e`** di terminal PUART.
3. Board kembali ke mode BONDING (LED kedip lambat).
4. **Hapus juga device di pengaturan Bluetooth HP**, kalau tidak HP akan mencoba memakai kunci lama dan gagal.

| Perintah PUART | Fungsi |
|---|---|
| `e` | Hapus data bond (hanya saat tidak terkoneksi) |
| lainnya | `Invalid Input` |

Catatan: `e` hanya menghapus `VSID_BONDINFO`. Kunci identitas board (`VSID_LOCAL_IDENTITY_KEYS`) tetap ada.

---

## 7. Indikator LED

| LED | Kondisi |
|---|---|
| LED1 kedip **lambat** (1 detik) | Advertising, mode **BONDING** (belum ada bond) |
| LED1 kedip **cepat** (0,2 detik) | Advertising, mode **BONDED** (bond tersimpan) |
| LED1 **menyala** | Terkoneksi |
| LED1 **mati** | Tidak advertising dan tidak terkoneksi |
| LED2 | Dikontrol dari HP lewat characteristic LED (`0x0009`) |

---

## 8. Alur pairing & bonding di kode

Semua ada di `app_bt_management_callback` ([app.c](app.c) baris 134).

| Tahap | Event | Baris | Yang dilakukan |
|---|---|---|---|
| Boot | `BTM_ENABLED_EVT` | 144 | Baca bond dari NVRAM (baris 154). Kalau ada → `bond_mode = BONDED` dan daftarkan ke address resolution database |
| Kunci lokal | `BTM_LOCAL_IDENTITY_KEYS_REQUEST_EVT` | 317 | Stack minta IRK board → ambil dari NVRAM `0x201`. Kalau tidak ada, stack membuat baru |
| Security request | `BTM_SECURITY_REQUEST_EVT` | 253 | Izinkan hanya saat mode **BONDING**. Saat BONDED ditolak |
| Pairing request | `BTM_PAIRING_IO_CAPABILITIES_BLE_REQUEST_EVT` | 201 | Isi IO capability, auth_req, dan kunci yang akan ditukar |
| Enkripsi | `BTM_ENCRYPTION_STATUS_EVT` | 237 | Link terenkripsi. Kalau BONDED → pulihkan CCCD |
| **Store keys (HP)** | `BTM_PAIRED_DEVICE_LINK_KEYS_UPDATE_EVT` | 268 | Simpan kunci HP ke NVRAM `0x200` |
| **Store keys (board)** | `BTM_LOCAL_IDENTITY_KEYS_UPDATE_EVT` | 300 | Simpan IRK board ke NVRAM `0x201` |
| Pairing selesai | `BTM_PAIRING_COMPLETE_EVT` | 215 | Kalau sukses → `bond_mode = BONDED` |
| Reconnect | `BTM_PAIRED_DEVICE_LINK_KEYS_REQUEST_EVT` | 285 | Stack minta kunci HP → berikan dari `bondinfo` (tanpa pairing) |
| Advertising | `BTM_BLE_ADVERT_STATE_CHANGED_EVT` | 343 | Atur LED sesuai status |

GATT ada di `app_gatt_callback` ([app.c](app.c) baris 397):

| Bagian | Baris | Yang dilakukan |
|---|---|---|
| Connect / disconnect | 406 | Simpan `connection_id`; saat disconnect, advertising dimulai lagi |
| Tulis CCCD | 547 | Simpan nilai CCCD ke `bondinfo` lalu tulis ulang ke NVRAM `0x200` |
| Tombol | `button_cback` baris 604 | Tambah counter, kirim notify kalau CCCD aktif |
| PUART | `rx_cback` baris 631 | Perintah `e` hapus bond |

### Diagram alur

```
Pairing pertama (mode BONDING)
HP connect ──► GATT connect
HP tulis CCCD ──► ditolak: Insufficient Authentication
HP mulai pairing ──► SECURITY REQUEST (granted)
                ──► PAIRING REQUEST/RESPONSE (Just Works, SC)
                ──► ENCRYPTION berhasil
                ──► KEY EXCHANGE: LTK + IRK + identity address
                ──► STORE KEYS ke NVRAM 0x200 (HP) dan 0x201 (board)
                ──► PAIRING COMPLETE → bond_mode = BONDED
HP tulis CCCD lagi ──► diterima, CCCD disimpan ke NVRAM 0x200
Tombol ditekan ──► notify counter

Reconnect (mode BONDED)
HP connect ──► stack minta kunci (LINK_KEYS_REQUEST)
           ──► kunci diambil dari bondinfo (sudah dibaca dari NVRAM saat boot)
           ──► ENCRYPTION berhasil dengan LTK lama (tanpa SMP pairing)
           ──► CCCD dipulihkan → notify langsung jalan
```

Urutan event di atas mengikuti alur pairing BLE dan HCI log yang sudah dianalisis. Urutan persis baris di terminal bisa sedikit berbeda; cek di output PUART board Anda.

---

## 9. Cara kunci disimpan ke NVRAM

### 9.1 Struktur data ([app.c](app.c) baris 95)

```c
struct bondinfo
{
    uint8_t                     cccd[2];    // status notify dari HP
    wiced_bt_device_link_keys_t link_keys;  // alamat identitas HP + kunci
} bondinfo;
```

Isi `link_keys` (dari `wiced_bt_dev.h`):

| Field | Isi |
|---|---|
| `bd_addr` | Alamat identitas HP |
| `key_data.ble_addr_type` | Tipe alamat (Public / Random) |
| `key_data.le_keys_available_mask` | Kunci apa saja yang tersedia |
| `key_data.le_keys.irk` | IRK HP (untuk mengenali RPA HP) |
| `key_data.le_keys.pltk` / `lltk` | LTK (untuk enkripsi) |
| `key_data.le_keys.key_size`, `sec_level` | Ukuran kunci, level keamanan |

### 9.2 Langkah penyimpanan ([app.c](app.c) baris 268–283)

1. Stack selesai key exchange → memicu `BTM_PAIRED_DEVICE_LINK_KEYS_UPDATE_EVT`. Stack **tidak** menyimpan sendiri; tugas itu diserahkan ke aplikasi.
2. Kunci disalin ke RAM:
   ```c
   memcpy(&(bondinfo.link_keys), &(p_event_data->paired_device_link_keys_update),
          sizeof(wiced_bt_device_link_keys_t));
   ```
3. Seluruh struct ditulis ke NVRAM sebagai byte mentah:
   ```c
   wiced_hal_write_nvram(VSID_BONDINFO, sizeof(bondinfo), (uint8_t*)&bondinfo, &nvram_status);
   ```
4. `nvram_status == WICED_SUCCESS` → terminal mencetak `Bonding info saved to NVRAM`.

Batas dari `wiced_hal_nvram.h`: VSID aplikasi `0x200`–`0x3FFF`, maksimal **500 byte** per VSID.

### 9.3 Semua akses NVRAM

| Baris | Fungsi | VSID | Kapan |
|---|---|---|---|
| 154 | `wiced_hal_read_nvram` | `0x200` | Boot: baca bond |
| 271 | `wiced_hal_write_nvram` | `0x200` | Kunci HP baru diterima |
| 303 | `wiced_hal_write_nvram` | `0x201` | Kunci identitas board dibuat |
| 320 | `wiced_hal_read_nvram` | `0x201` | Stack minta kunci identitas board |
| 555 | `wiced_hal_write_nvram` | `0x200` | HP menulis CCCD |
| 661 | `wiced_hal_delete_nvram` | `0x200` | Perintah `e` |

---

## 10. Output serial terminal

### 10.1 Fungsi print ([app.c](app.c))

| Fungsi | Baris | Kegunaan |
|---|---|---|
| `print_array` | 700 | Dump hex mentah, 16 byte per baris |
| `print_hex` | 718 | Label + hex dalam satu baris |
| `addr_type_name` | 730 | Angka tipe alamat → teks (0 Public, 1 Random, 2 Public Identity, 3 Random Identity) |
| `print_bond_keys` | 743 | Cetak isi kunci HP per field: alamat, key mask, IRK, Peer LTK, Local LTK, key size, sec_level |

### 10.2 Tag yang muncul di terminal

| Tag | Event |
|---|---|
| `BOND INFO DARI NVRAM (saat boot)` | Isi bond yang tersimpan saat boot |
| `[GATT] connect to` | HP terkoneksi (alamat + tipe) |
| `[2] SECURITY REQUEST` | Permintaan keamanan dari HP |
| `[1] PAIRING REQUEST` | Parameter pairing |
| `[3] ENCRYPT LINK` | Hasil enkripsi |
| `[4] KEY EXCHANGE selesai -> [5] STORE KEYS` | Kunci HP disimpan ke NVRAM |
| `[STORE KEYS] Kunci identitas lokal` | IRK board disimpan ke NVRAM |
| `[6] PAIRING COMPLETE` | Hasil pairing, alamat identitas HP, `PAIRED + BONDED` |
| `[STORE] CCCD` | Nilai CCCD disimpan ke NVRAM |
| `[RECONNECT] LOAD KEYS dari NVRAM` | Kunci dipakai ulang tanpa pairing |

Nomor `[1]`–`[6]` mengikuti urutan tahap di diagram BLE Pairing & Bonding, **bukan** jaminan urutan cetak di terminal.

### 10.3 Format isi kunci

```
------ KUNCI PEER YANG DISIMPAN ------
  Peer identity addr : <alamat HP> (<tipe>)
  Key mask           : 0x.. (PENC=0x01 PID=0x02 LENC=0x10 LID=0x20)
  Peer IRK          : xx xx ... xx
  Peer LTK          : xx xx ... xx
  Local LTK         : xx xx ... xx
  Key size           : .. byte, sec_level: ..
-----------------------------------------
```

Nilai PENC/PID/LENC/LID dicetak langsung dari konstanta SDK, jadi selalu sesuai konfigurasi build.

---

## 11. Alamat (address) dan RPA

| Jenis alamat | Dipakai di mana |
|---|---|
| **Public identity address** board (`20:81:9a:xx:xx:xx`) | Identitas tetap board; dikirim ke HP saat key exchange. Dicetak saat boot (`Local Bluetooth Device Address`) |
| **RPA** board | Alamat yang terlihat di udara saat advertising dan koneksi, berganti tiap 900 detik |
| **RPA** HP | Alamat HP di udara. Board mengenalinya memakai **IRK HP** yang tersimpan |
| Static random address | Tidak dipakai |

Setelah bonded:

- Di udara kedua pihak memakai **RPA**.
- Stack me-*resolve* RPA HP menjadi identity address (pakai IRK) untuk mencari LTK dan CCCD yang benar.
- Paket GATT (read/write/notify) **tidak membawa alamat**, hanya *connection handle*. Alamat hanya berperan saat koneksi dibuat dan saat mencari kunci.

Cara RPA dibuat: `RPA = hash(3 byte) + prand(3 byte)`, dengan `hash = ah(IRK, prand)` = 3 byte terakhir dari `AES-128(IRK, 0…0 || prand)`. Dua bit teratas prand selalu `01`, sehingga byte pertama RPA selalu `0x40`–`0x7F`.

---

## 12. Melihat HCI log di BTSpy

1. Buka **ClientControl**, pilih port **HCI UART** board, baud 115200, **Open Port**.
2. Buka **BTSpy** dari ClientControl.
3. Jalankan skenario pairing / reconnect.

Event penting yang dicari:

| Event HCI / SMP | Arti |
|---|---|
| `ATT Error ... Insufficient Authentication` | CCCD ditulis sebelum terenkripsi → memicu pairing |
| `SMP Pairing Request / Response` | Mulai pairing (hanya di pairing pertama) |
| `HCI_LE_Long_Term_Key_Request` | Controller minta LTK |
| `HCI_Encryption_Change` | Link terenkripsi |
| `SMP Identity Information / Identity Address Information` | Pertukaran IRK dan identity address |
| `HCI_LE_Enhanced_Conn_Complete` | Koneksi; berisi Peer Address (identity setelah resolve) dan Peer RPA |
| `HCI_LE_Write_random_Address` | Board mengganti RPA |

Ciri reconnect tanpa pairing: ada `LTK_Request` → `Encryption_Change`, **tanpa** paket SMP Pairing.

---

## 13. Troubleshooting

| Masalah | Penyebab / solusi |
|---|---|
| HP gagal connect setelah board di-flash ulang | Alamat & kunci board berubah. Hapus device di pengaturan Bluetooth HP, lalu pairing lagi |
| `Security Request Denied - not in bonding mode` | Board sudah bonded dengan HP lain / kunci lama. Ketik `e`, hapus device di HP, pairing ulang |
| `Bonding information can only be deleted when disconnected` | Disconnect dulu sebelum mengetik `e` |
| Notify tidak muncul | Pastikan Notify diaktifkan di HP dan board sudah terkoneksi (LED1 menyala) |
| Terminal PUART kosong | Salah port / baud. Pakai port PUART, 115200 |
| BTSpy kosong | Port HCI di ClientControl belum dibuka |
| `NVRAM Write Error` | Data lebih dari 500 byte per VSID atau VSID di luar `0x200`–`0x3FFF` |

---

## 14. Catatan keamanan

- Program ini mencetak **IRK dan LTK lengkap** ke terminal untuk keperluan belajar.
- Jangan pakai fitur cetak kunci ini di produk.
- Kalau membuat screenshot untuk slide/laporan, **samarkan** bagian tengah kunci, mis. `93 7D ** ** ... ** 2A B0`.
