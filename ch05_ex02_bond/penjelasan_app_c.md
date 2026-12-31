# Penjelasan `app.c` (ch05_ex02_bond) baris per baris

Nomor baris mengikuti [app.c](app.c) versi saat ini (763 baris). Baris yang hanya berisi komentar, kurung, atau baris kosong tidak dijelaskan satu per satu.

Gambaran besar program:

```
application_start()            ← titik masuk, dijalankan sekali saat board nyala
   └─ wiced_bt_stack_init()    ← nyalakan stack Bluetooth
         └─ app_bt_management_callback()  ← dipanggil stack setiap ada event Bluetooth
               ├─ BTM_ENABLED_EVT: baca NVRAM, daftar GATT, LED, tombol, PUART, mulai advertising
               ├─ event pairing/bonding: izinkan, isi parameter, simpan/ambil kunci
               └─ event advertising: atur LED
app_gatt_callback()            ← dipanggil stack saat connect/disconnect dan read/write GATT
button_cback()                 ← dipanggil saat tombol ditekan → kirim notify
rx_cback()                     ← dipanggil saat ada huruf masuk dari PUART → 'e' hapus bond
print_*()                      ← fungsi bantu cetak ke terminal
```

---

## 1. Include (baris 1–15)

| Baris | Kode | Penjelasan |
|---|---|---|
| 1 | `#include "app_bt_cfg.h"` | Konfigurasi stack (`wiced_bt_cfg_settings`, `wiced_bt_cfg_buf_pools`) dari `app_bt_cfg.c`, termasuk `rpa_refresh_timeout` |
| 2 | `sparcommon.h` | Definisi dasar chip (tipe data, `application_start`) |
| 3 | `wiced_bt_dev.h` | API device/keamanan: event `BTM_...`, struct kunci (`wiced_bt_device_link_keys_t`), `wiced_bt_ble_security_grant` |
| 4 | `wiced_bt_trace.h` | Makro `WICED_BT_TRACE` untuk cetak ke terminal |
| 5 | `wiced_bt_stack.h` | `wiced_bt_stack_init` |
| 6 | `wiced_platform.h` | Nama pin board: `LED1`, `LED2`, `USER_BUTTON1` |
| 7 | `wiced_transport.h` | Transport UART HCI (untuk BTSpy) |
| 8 | `wiced_rtos.h` | Fungsi RTOS (thread, delay). Di program ini sebenarnya tidak dipakai |
| 9 | `cycfg.h` | Konfigurasi hasil Device Configurator |
| 10 | `cycfg_gatt_db.h` | Handle GATT (`HDLC_...`, `HDLD_...`) dan variabel nilai characteristic |
| 11 | `app_bt_utils.h` | Fungsi ubah angka event → teks (`get_bt_event_name`, dll.) |
| 12–13 | `wiced_hal_pwm.h`, `wiced_hal_aclk.h` | PWM dan clock untuk LED berkedip |
| 14 | `wiced_hal_puart.h` | Membaca input dari terminal PUART |
| 15 | `wiced_hal_nvram.h` | `wiced_hal_read/write/delete_nvram` dan `WICED_NVRAM_VSID_START` |

---

## 2. Makro (baris 23–44)

| Baris | Kode | Penjelasan |
|---|---|---|
| 23–26 | `SLEEP_10MS` … `SLEEP_1000MS` | Konstanta waktu tidur. **Tidak dipakai** di program ini (sisa template) |
| 29 | `PWM_FREQUENCY (1000)` | Clock PWM 1000 Hz → 1 tick = 1 ms |
| 30 | `PWM_MAX (0xFFFF)` | Nilai maksimum counter PWM 16-bit = **65535**. Komentar `// 64536` di kode itu **keliru** |
| 31 | `PWM_INIT_BONDING (PWM_MAX-999)` | Counter mulai dari 64536 → 1000 tick sampai overflow = periode **1 detik** |
| 32 | `PWM_INIT_BONDED (PWM_MAX-199)` | Mulai dari 65336 → 200 tick = periode **0,2 detik** |
| 34 | `LED_TOGGLE_BONDING (PWM_MAX-500)` | Titik toggle di tengah periode 1 detik → duty 50% |
| 35 | `LED_TOGGLE_BONDED (PWM_MAX-100)` | Titik toggle di tengah periode 0,2 detik → duty 50% |
| 39 | `BONDING (0)` | Mode: belum punya bond, **boleh** pairing |
| 40 | `BONDED (1)` | Mode: sudah punya bond, pairing baru **ditolak** |
| 43 | `VSID_BONDINFO (WICED_NVRAM_VSID_START)` | Slot NVRAM **0x200** untuk `bondinfo` (CCCD + kunci HP) |
| 44 | `VSID_LOCAL_IDENTITY_KEYS (…+1)` | Slot NVRAM **0x201** untuk kunci identitas board |

---

## 3. Prototype fungsi (baris 49–63)

Memberi tahu compiler bahwa fungsi-fungsi ini ada, supaya bisa dipanggil sebelum didefinisikan.

| Baris | Fungsi | Gunanya |
|---|---|---|
| 49 | `app_bt_management_callback` | Menangani semua event Bluetooth (pairing, bonding, advertising) |
| 50 | `app_gatt_callback` | Menangani connect/disconnect dan request GATT |
| 52–53 | `app_gatt_get_value` / `app_gatt_set_value` | Melayani read / write dari HP |
| 55 | `app_set_advertisement_data` | Menyusun paket advertising |
| 57 | `button_cback` | Interrupt tombol |
| 58 | `rx_cback` | Interrupt PUART (input keyboard) |
| 60–63 | `print_array`, `print_hex`, `addr_type_name`, `print_bond_keys` | Fungsi bantu cetak |

`static` = fungsi hanya terlihat di file ini.

Catatan: prototype baris 49 ditulis `static wiced_bt_dev_status_t`, sedangkan definisinya di baris 135 `wiced_result_t` tanpa `static`. Tetap ter-compile karena tipenya kompatibel, tapi tidak konsisten.

---

## 4. Variabel global (baris 69–109)

| Baris | Kode | Penjelasan |
|---|---|---|
| 69 | `uint16_t connection_id = 0;` | ID koneksi aktif. `0` = tidak terkoneksi. Dipakai tombol (kirim notify) dan perintah `e` |
| 71–89 | `transport_cfg` | Konfigurasi UART **HCI**: mode HCI, baud 115200, tanpa buffer terima. Port ini yang dibuka ClientControl/BTSpy |
| 92 | `uint8_t bond_mode = BONDING;` | Status awal: BONDING. Akan diubah jadi BONDED kalau NVRAM berisi bond |
| 96–100 | `struct bondinfo { cccd[2]; link_keys; } bondinfo;` | Wadah data yang disimpan di slot 0x200. `cccd` = status notify (2 byte), `link_keys` = alamat identitas HP + IRK + LTK, dll. Sekaligus mendefinisikan tipe dan variabel bernama `bondinfo` |
| 103–106 | `app_hci_trace_cback(...)` | Setiap paket HCI yang lewat diteruskan ke UART HCI dengan `wiced_transport_send_hci_trace`, sehingga terlihat di BTSpy |
| 109 | `wiced_bt_local_identity_keys_t identity_keys;` | Wadah kunci identitas **board** (IRK board) untuk slot 0x201 |

---

## 5. `application_start` (baris 114–127)

Fungsi pertama yang dijalankan setelah board nyala (pengganti `main()`).

| Baris | Kode | Penjelasan |
|---|---|---|
| 116 | `wiced_transport_init( &transport_cfg );` | Aktifkan UART HCI sesuai konfigurasi di atas |
| 117–120 | `#if ... wiced_set_debug_uart( WICED_ROUTE_DEBUG_TO_PUART );` | Arahkan output `WICED_BT_TRACE` ke **PUART** (terminal). Hanya jika trace diaktifkan saat build |
| 122 | `WICED_BT_TRACE( "**** App Start ****" )` | Pesan pertama di terminal |
| 123 | `wiced_bt_dev_register_hci_trace( app_hci_trace_cback );` | Daftarkan fungsi baris 103 supaya paket HCI dikirim ke BTSpy |
| 126 | `wiced_bt_stack_init( app_bt_management_callback, &wiced_bt_cfg_settings, wiced_bt_cfg_buf_pools );` | Nyalakan stack Bluetooth. Parameter: fungsi callback event, konfigurasi stack, konfigurasi buffer. Setelah siap, stack memanggil callback dengan `BTM_ENABLED_EVT` |

---

## 6. `app_bt_management_callback` (baris 135–390)

Dipanggil **stack** setiap ada event Bluetooth. `event` = jenis event, `p_event_data` = data event (memori milik stack, hanya berlaku selama fungsi ini berjalan).

| Baris | Kode | Penjelasan |
|---|---|---|
| 137 | `wiced_result_t status = WICED_BT_SUCCESS;` | Nilai balik default ke stack: sukses |
| 139 | `wiced_result_t nvram_status;` | Menampung hasil baca/tulis NVRAM |
| 141 | `WICED_BT_TRACE("Bluetooth Management Event: ...")` | Cetak nomor dan nama setiap event yang datang |
| 143 | `switch( event )` | Pilih aksi sesuai jenis event |

### 6.1 `BTM_ENABLED_EVT` (baris 145–200) — stack siap

| Baris | Kode | Penjelasan |
|---|---|---|
| 146 | `if( WICED_BT_SUCCESS == p_event_data->enabled.status )` | Lanjut hanya jika stack berhasil menyala |
| 149–151 | `wiced_bt_dev_read_local_addr( bda ); WICED_BT_TRACE(... %B ...)` | Baca dan cetak **alamat identitas board** (dari makefile `BT_DEVICE_ADDRESS=random`) |
| 154 | `memset( &bondinfo, 0, sizeof(bondinfo) );` | Kosongkan `bondinfo` di RAM |
| 155 | `wiced_hal_read_nvram( VSID_BONDINFO, ... )` | Baca slot **0x200** ke `bondinfo` |
| 156 | `if( nvram_status == WICED_BT_SUCCESS )` | Berhasil dibaca = pernah bonding |
| 158 | `wiced_bt_dev_add_device_to_address_resolution_db( &bondinfo.link_keys );` | Masukkan IRK HP ke **resolving list** controller, supaya RPA HP bisa dikenali |
| 159 | `WICED_BT_TRACE("Bonding info found ...")` | Info ke terminal |
| 160 | `bond_mode = BONDED;` | Board masuk mode BONDED → pairing baru akan ditolak |
| 162–165 | `else { ... "No bonding info found" }` | Slot kosong → tetap BONDING |
| 168 | `print_bond_keys("BOND INFO DARI NVRAM (saat boot)", ...)` | Cetak isi kunci yang dibaca (semua `00` jika kosong) |
| 169 | `print_hex("  CCCD tersimpan", ...)` | Cetak CCCD yang tersimpan |
| 172 | `wiced_bt_gatt_register( app_gatt_callback );` | Daftarkan callback GATT |
| 173 | `wiced_bt_gatt_db_init( gatt_database, gatt_database_len );` | Muat GATT database dari `cycfg_gatt_db.c` |
| 176 | `wiced_bt_set_pairable_mode( WICED_TRUE, WICED_FALSE );` | Izinkan pairing (`TRUE`). Parameter kedua `FALSE` = tidak hanya menerima perangkat yang sudah dikenal |
| 181 | `wiced_hal_pwm_start( PWM0, PMU_CLK, LED_TOGGLE_BONDING, PWM_INIT_BONDING, 0 );` | Siapkan PWM0 dengan pola kedip lambat |
| 183 | `wiced_hal_pwm_disable(PWM0);` | Matikan dulu; dinyalakan saat advertising mulai |
| 186 | `wiced_hal_puart_register_interrupt( rx_cback );` | Setiap ada byte masuk dari terminal → panggil `rx_cback` |
| 187 | `wiced_hal_puart_set_watermark_level( 1 );` | Interrupt terjadi setiap 1 byte |
| 188 | `wiced_hal_puart_enable_rx();` | Aktifkan penerimaan PUART |
| 191–193 | `wiced_hal_gpio_configure_pin( USER_BUTTON1, INPUT | PULL_UP | INT_FALLING_EDGE, ...)` | Tombol sebagai input dengan pull-up, interrupt saat **ditekan** (tegangan turun) |
| 194 | `wiced_hal_gpio_register_pin_for_interrupt( USER_BUTTON1, button_cback, 0 );` | Saat tombol ditekan → panggil `button_cback` |
| 197 | `app_set_advertisement_data();` | Susun paket advertising (flags + nama) |
| 198 | `wiced_bt_start_advertisements( BTM_BLE_ADVERT_UNDIRECTED_HIGH, 0, NULL );` | Mulai advertising cepat, siapa saja boleh connect |

### 6.2 `BTM_PAIRING_IO_CAPABILITIES_BLE_REQUEST_EVT` (baris 202–214) — isi Pairing Response

Stack bertanya: "Parameter pairing board apa?" Jawaban diisi langsung ke `p_event_data`.

| Baris | Field | Nilai | Arti |
|---|---|---|---|
| 203 | `auth_req` | `BTM_LE_AUTH_REQ_SC_MITM_BOND` | Minta Secure Connections + MITM + **Bonding** (kunci disimpan) |
| 204 | `init_keys` | `PENC | PID` | Kunci yang dibagikan HP: LTK + IRK/identity address |
| 205 | `local_io_cap` | `BTM_IO_CAPABILITIES_NONE` | Board tidak punya layar/keyboard → **Just Works** |
| 206 | `max_key_size` | `0x10` | Kunci maksimal 16 byte |
| 207 | `resp_keys` | `PENC | PID` | Kunci yang dibagikan board: LTK + IRK/identity address |
| 208 | `oob_data` | `BTM_OOB_NONE` | Tidak memakai data out-of-band (NFC, dll.) |
| 209–213 | `WICED_BT_TRACE(...)` | | Cetak ringkasan ke terminal |

Karena IO = NONE, flag MITM hanya *diminta*; hasilnya tetap pairing tanpa autentikasi MITM.

### 6.3 `BTM_PAIRING_COMPLETE_EVT` (baris 216–236) — pairing selesai

| Baris | Kode | Penjelasan |
|---|---|---|
| 217–223 | `WICED_BT_TRACE(...)` | Cetak alamat, `reason`, `sec_level`, `bonding_status`, dan alamat identitas hasil resolve |
| 224 | `if( ...reason == WICED_BT_SUCCESS )` | Pairing berhasil? |
| 226–229 | `bond_mode = BONDED;` | Ya → ubah mode. Efeknya: LED kedip cepat saat advertising berikutnya, pairing baru ditolak |
| 231–235 | `else { status = WICED_BT_ERROR; }` | Gagal → beri tahu stack |

### 6.4 `BTM_ENCRYPTION_STATUS_EVT` (baris 238–252) — link terenkripsi

| Baris | Kode | Penjelasan |
|---|---|---|
| 239–241 | `WICED_BT_TRACE(...)` | Cetak hasil enkripsi |
| 245 | `if( bond_mode == BONDED )` | Hanya untuk perangkat yang sudah bonded (reconnect) |
| 248–249 | `app_mysvc_counter_client_char_config[0..1] = bondinfo.cccd[0..1];` | **Pulihkan CCCD** dari data NVRAM, supaya notify langsung aktif tanpa HP menulis ulang |
| 250 | `"Restored saved CCCD info"` | Info ke terminal |

### 6.5 `BTM_SECURITY_REQUEST_EVT` (baris 254–267) — izin pairing

| Baris | Kode | Penjelasan |
|---|---|---|
| 255–256 | `WICED_BT_TRACE(...)` | Cetak alamat peminta dan mode saat ini |
| 257 | `if( bond_mode == BONDING )` | Hanya izinkan saat belum punya bond |
| 260 | `wiced_bt_ble_security_grant( bd_addr, WICED_BT_SUCCESS );` | **Izinkan** pairing |
| 262–266 | `else { "Security Request Denied"; status = WICED_BT_FAILED_ON_SECURITY; }` | **Tolak**. Ini alasan perangkat lain tidak bisa pairing sebelum bond dihapus dengan `e` |

### 6.6 `BTM_PAIRED_DEVICE_LINK_KEYS_UPDATE_EVT` (baris 269–284) — STORE KEYS HP

| Baris | Kode | Penjelasan |
|---|---|---|
| 271 | `memcpy(&(bondinfo.link_keys), &(p_event_data->paired_device_link_keys_update), sizeof(...));` | Salin kunci HP dari memori sementara stack ke `bondinfo` (RAM milik aplikasi) |
| 272 | `wiced_hal_write_nvram( VSID_BONDINFO, sizeof(bondinfo), (uint8_t*)&bondinfo, &nvram_status );` | Tulis **seluruh** `bondinfo` (CCCD + kunci) ke slot 0x200 |
| 273–274 | `WICED_BT_TRACE(...)`, `print_bond_keys(...)` | Cetak isi kunci yang disimpan |
| 275–278 | `if( nvram_status == WICED_SUCCESS ) ...` | Berhasil → "Bonding info saved" |
| 279–283 | `else { "NVRAM Write Error"; status = WICED_BT_ERROR; }` | Gagal menulis |

### 6.7 `BTM_PAIRED_DEVICE_LINK_KEYS_REQUEST_EVT` (baris 286–299) — LOAD KEYS saat reconnect

| Baris | Kode | Penjelasan |
|---|---|---|
| 287 | `if( bond_mode == BONDED )` | Punya kunci tersimpan? |
| 290 | `memcpy(&(p_event_data->paired_device_link_keys_request), &(bondinfo.link_keys), ...);` | Berikan kunci dari `bondinfo` ke stack → enkripsi pakai LTK lama, **tanpa pairing ulang** |
| 291 | `wiced_bt_dev_add_device_to_address_resolution_db(...)` | Pastikan IRK HP ada di resolving list |
| 292–293 | `WICED_BT_TRACE`, `print_bond_keys` | Cetak kunci yang dipakai |
| 295–298 | `else { status = WICED_BT_ERROR; }` | Tidak ada kunci → stack akan melakukan pairing baru |

### 6.8 `BTM_LOCAL_IDENTITY_KEYS_UPDATE_EVT` (baris 301–316) — STORE KEYS board

| Baris | Kode | Penjelasan |
|---|---|---|
| 303 | `memcpy(&(identity_keys), &(p_event_data->local_identity_keys_update), ...);` | Salin kunci identitas board yang baru dibuat stack |
| 304 | `wiced_hal_write_nvram( VSID_LOCAL_IDENTITY_KEYS, ... )` | Simpan ke slot **0x201** |
| 305–306 | `WICED_BT_TRACE`, `print_array` | Cetak isinya (format opaque, jadi dump hex) |
| 307–315 | `if / else` | Cetak berhasil atau error |

### 6.9 `BTM_LOCAL_IDENTITY_KEYS_REQUEST_EVT` (baris 318–339) — LOAD kunci board

| Baris | Kode | Penjelasan |
|---|---|---|
| 320 | `memset( &identity_keys, 0, ... )` | Kosongkan wadah |
| 321 | `wiced_hal_read_nvram( VSID_LOCAL_IDENTITY_KEYS, ... )` | Baca slot 0x201 |
| 322–331 | `if sukses: print_array; memcpy ke p_event_data; status = SUCCESS` | Berikan kunci lama ke stack → board **tetap** memakai IRK yang sama setelah restart |
| 333–338 | `else: status = WICED_BT_ERROR` | Tidak ada → stack membuat kunci baru, lalu memicu event 6.8 |

### 6.10 `BTM_BLE_SCAN_STATE_CHANGED_EVT` (baris 341–342)

Tidak melakukan apa-apa (board tidak scanning).

### 6.11 `BTM_BLE_ADVERT_STATE_CHANGED_EVT` (baris 344–383) — atur LED1

| Kondisi | Aksi |
|---|---|
| Advertising **OFF** dan `connection_id == 0` | Matikan PWM dan ACLK, LED1 jadi GPIO biasa, **LED mati** |
| Advertising **OFF** dan terkoneksi | Matikan PWM, **LED menyala** |
| Advertising **ON** dan `bond_mode == BONDED` | LED1 ke PWM0, ACLK 1000 Hz, nilai PWM `BONDED` → **kedip cepat 0,2 s** |
| Advertising **ON** dan `BONDING` | Sama tapi nilai PWM `BONDING` → **kedip lambat 1 s** |

Fungsi yang dipakai: `wiced_hal_gpio_select_function` (pilih LED dikontrol GPIO atau PWM), `wiced_hal_aclk_enable` (nyalakan clock PWM), `wiced_hal_pwm_change_values` (ubah periode/toggle), `wiced_hal_pwm_enable/disable`.

| Baris | Kode | Penjelasan |
|---|---|---|
| 385–386 | `default: break;` | Event lain diabaikan |
| 389 | `return status;` | Kembalikan hasil ke stack (sukses / ditolak / error) |

---

## 7. `app_gatt_callback` (baris 398–449)

| Baris | Kode | Penjelasan |
|---|---|---|
| 400 | `result = WICED_SUCCESS` | Nilai balik default |
| 402–403 | `p_conn`, `p_attr` | Pointer singkat ke data connect dan data request |
| 407–408 | `GATT_CONNECTION_STATUS_EVT` + `if( p_conn->connected )` | HP connect |
| 410–411 | `WICED_BT_TRACE( "[GATT] connect to ..." )` | Cetak alamat HP, tipe alamat, ID koneksi |
| 414 | `connection_id = p_conn->conn_id;` | Simpan ID koneksi |
| 416–426 | `else` | HP disconnect: cetak alasan, `connection_id = 0`, **mulai advertising lagi** (baris 425) |
| 429–440 | `GATT_ATTRIBUTE_REQUEST_EVT` | HP membaca → `app_gatt_get_value`; HP menulis → `app_gatt_set_value` |
| 448 | `return result;` | Hasil ke stack |

Penolakan **Insufficient Authentication** saat HP menulis CCCD sebelum terenkripsi **tidak** ada di kode ini. Itu dilakukan stack otomatis berdasarkan izin `AUTH_WRITABLE` di `cycfg_gatt_db.c`.

---

## 8. `app_gatt_get_value` (baris 454–508) — melayani READ

| Baris | Kode | Penjelasan |
|---|---|---|
| 456–459 | `attr_handle`, `p_val`, `p_len`, `offset` | Handle yang dibaca, buffer tujuan, ukuran buffer, posisi mulai |
| 464 | `res = WICED_BT_GATT_INVALID_HANDLE` | Default: handle tidak ditemukan |
| 467 | `for (...app_gatt_db_ext_attr_tbl_size...)` | Cari handle di tabel nilai (dari `cycfg_gatt_db.c`) |
| 470 | `if (tbl[i].handle == attr_handle)` | Ketemu |
| 473 | `len_to_copy = cur_len` | Panjang nilai saat ini |
| 476–479 | `if (offset >= len_to_copy) return INVALID_OFFSET;` | Offset melewati data |
| 482 | `len_to_copy -= offset` | Salin mulai dari offset |
| 486–489 | `if (len_to_copy > *p_len) ...` | Potong jika buffer HP lebih kecil |
| 492–494 | `*p_len = ...; memcpy(...); res = SUCCESS;` | Salin nilai ke buffer dan laporkan panjangnya |
| 497–501 | `case HDLC_MYSVC_LED_VALUE:` | Saat LED dibaca, cetak status LED |
| 503 | `break;` | Keluar dari loop |

---

## 9. `app_gatt_set_value` (baris 514–573) — melayani WRITE

| Baris | Kode | Penjelasan |
|---|---|---|
| 516–518 | `attr_handle`, `p_val`, `len` | Handle tujuan, data dari HP, panjang data |
| 521 | `validLen = WICED_FALSE` | Penanda panjang valid |
| 526–528 | `for ... if (handle == attr_handle)` | Cari handle di tabel |
| 532 | `validLen = (max_len >= len)` | Data muat di buffer? |
| 536–538 | `cur_len = len; memcpy(...); res = SUCCESS;` | Simpan nilai baru ke variabel characteristic |
| 544–547 | `case HDLC_MYSVC_LED_VALUE:` | Tulis LED → `wiced_hal_gpio_set_pin_output(LED2, !(app_mysvc_led[0]))`. Dibalik (`!`) karena LED board **aktif-low** (0 = nyala) |
| 548 | `case HDLD_MYSVC_COUNTER_CLIENT_CHAR_CONFIG:` | HP menulis **CCCD** (handle `0x000C`) |
| 549 | `WICED_BT_TRACE("Setting notify ...")` | Cetak nilai (`01 00` = notify on) |
| 551–552 | `bondinfo.cccd[0..1] = p_val[0..1];` | Simpan ke `bondinfo` di RAM |
| 555–556 | `wiced_hal_write_nvram( VSID_BONDINFO, ... )` | Tulis ulang **seluruh** `bondinfo` ke slot 0x200 (kunci HP ikut ditulis ulang) |
| 557–558 | `WICED_BT_TRACE("[STORE] CCCD ...")` | Cetak hasil. Tidak ada pengecekan error |
| 563–567 | `else { res = WICED_BT_GATT_INVALID_ATTR_LEN; }` | Data terlalu panjang |
| 572 | `return res;` | Hasil ke stack |

---

## 10. `app_set_advertisement_data` (baris 579–599)

| Baris | Kode | Penjelasan |
|---|---|---|
| 581 | `adv_elem[2]` | Dua elemen advertising |
| 582 | `adv_flag = GENERAL_DISCOVERABLE | BREDR_NOT_SUPPORTED` | Bisa ditemukan umum, hanya BLE (bukan Bluetooth Classic) |
| 586–589 | elemen 1: `BTM_BLE_ADVERT_TYPE_FLAG` | Masukkan flags |
| 592–595 | elemen 2: `BTM_BLE_ADVERT_TYPE_NAME_COMPLETE` | Masukkan nama `<inits>_bond` dari `cycfg_gatt_db.c` |
| 598 | `wiced_bt_ble_set_raw_advertisement_data( num_elem, adv_elem );` | Pasang paket advertising |

---

## 11. `button_cback` (baris 605–626) — tombol ditekan

| Baris | Kode | Penjelasan |
|---|---|---|
| 607 | `app_mysvc_counter[0]++;` | Tambah nilai counter |
| 609 | `if( connection_id )` | Hanya jika terkoneksi |
| 611–612 | `if( cccd[0] & GATT_CLIENT_CONFIG_NOTIFICATION )` | Hanya jika HP mengaktifkan notify |
| 614–620 | `wiced_bt_gatt_send_notification( connection_id, HDLC_MYSVC_COUNTER_VALUE, ... )` | Kirim **notify** nilai counter ke HP. Yang dipakai hanya `connection_id`, tidak ada alamat |
| 625 | `wiced_hal_gpio_clear_pin_interrupt_status( USER_BUTTON1 );` | Bersihkan interrupt supaya tombol bisa terdeteksi lagi |

---

## 12. `rx_cback` (baris 632–685) — input PUART

| Baris | Kode | Penjelasan |
|---|---|---|
| 634–636 | `readbyte`, `result`, `keys` | Variabel lokal. `keys` **tidak dipakai** |
| 639 | `wiced_hal_puart_read( &readbyte );` | Baca 1 huruf |
| 640 | `wiced_hal_puart_reset_puart_interrupt();` | Bersihkan interrupt |
| 643 | `switch (readbyte)` | Cek huruf |
| 645–646 | `case 'e': if( connection_id == 0 )` | Hapus bond hanya saat **tidak terkoneksi** |
| 649 | `bond_mode = BONDING;` | Kembali ke mode pairing |
| 652 | `wiced_bt_dev_delete_bonded_device( bd_addr );` | Hapus HP dari daftar bonded di stack |
| 656 | `wiced_bt_dev_remove_device_from_address_resolution_db(...)` | Hapus IRK HP dari resolving list |
| 660 | `memset( &bondinfo, 0, ... )` | Kosongkan `bondinfo` di RAM |
| 662 | `wiced_hal_delete_nvram( VSID_BONDINFO, &result );` | Hapus slot **0x200**. Slot 0x201 **tidak** dihapus |
| 664–668 | `if advertising OFF → start advertising` | Supaya board bisa ditemukan lagi |
| 669–673 | `else → wiced_hal_pwm_change_values( ... BONDING ...)` | Advertising sudah jalan → ubah LED jadi kedip lambat |
| 675–678 | `else "Bonding information can only be deleted when disconnected"` | Ditolak karena masih terkoneksi |
| 681–683 | `default: "Invalid Input"` | Huruf selain `e` |

---

## 13. Fungsi bantu cetak (baris 701–762)

| Baris | Fungsi | Penjelasan |
|---|---|---|
| 701–715 | `print_array(void *to_print, uint16_t len)` | Cetak `len` byte dalam hex, ganti baris tiap 16 byte (`counter % 16 == 0`). `to_print + counter` pada `void*` adalah ekstensi GCC (dihitung per byte) |
| 719–728 | `print_hex(label, data, len)` | Cetak label lalu semua byte dalam satu baris |
| 731–741 | `addr_type_name(type)` | 0 → Public, 1 → Random, 2 → Public Identity, 3 → Random Identity (sesuai `BLE_ADDR_*` di `wiced_bt_types.h`) |
| 744–762 | `print_bond_keys(title, p_keys)` | Cetak isi kunci HP: alamat identitas + tipe (748), key mask + arti bitnya dari konstanta SDK (749–751), IRK HP (752), Peer LTK dan Local LTK karena `SMP_LE_SC_INCLUDED = TRUE` (753–758), key size dan sec_level (759) |

---

## 14. Temuan kecil di kode (tidak menyebabkan error)

| Baris | Temuan |
|---|---|
| 8, 23–26 | `wiced_rtos.h` dan `SLEEP_*` tidak dipakai |
| 30 | Komentar `// 64536` keliru; `0xFFFF` = 65535 |
| 49 vs 135 | Prototype `static wiced_bt_dev_status_t`, definisi `wiced_result_t` tanpa `static` |
| 636 | Variabel `keys` tidak dipakai |
| 555–558 | Hasil tulis NVRAM CCCD tidak dicek error |
