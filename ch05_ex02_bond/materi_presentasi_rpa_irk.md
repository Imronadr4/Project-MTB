# Materi Presentasi: RPA & IRK pada Bluetooth Low Energy

Praktikum `ch05_ex02_bond` — CYW20819 (CYW920819M2EVB-01)

Setiap slide berisi:
- **Isi slide**: teks yang ditampilkan di layar
- **Visual**: saran gambar/diagram
- **Penjelasan**: naskah yang dibacakan/dijelaskan saat presentasi

> Catatan keamanan: nilai IRK di materi ini sengaja disensor (hanya 2 byte awal & akhir).

---

## Slide 1 — Judul

**Isi slide**
- Resolvable Private Address (RPA) & Identity Resolving Key (IRK) pada BLE
- Studi kasus: praktikum `ch05_ex02_bond` — CYW20819
- Nama / tanggal

**Penjelasan**
> "Pada presentasi ini saya akan menjelaskan bagaimana perangkat BLE menjaga privasinya dengan alamat yang berubah-ubah (RPA), dan bagaimana perangkat yang sudah di-bond tetap bisa mengenalinya menggunakan IRK. Semua penjelasan saya buktikan dengan log BTSpy dari praktikum."

---

## Slide 2 — Latar Belakang: Masalah Privasi

**Isi slide**
- Perangkat BLE terus mengirim paket *advertising* berisi alamatnya
- Jika alamat selalu sama → perangkat (dan pemiliknya) bisa **dilacak**
- Contoh alamat tetap board: `20-81-9a-14-40-2e`
- Tantangan: **sembunyikan identitas** dari orang asing, tetapi **tetap dikenali** perangkat tepercaya

**Visual**
- Satu perangkat berpindah lokasi (rumah → kantor → mal), scanner di setiap lokasi mencatat alamat yang sama.

**Penjelasan**
> "Setiap perangkat BLE menyiarkan alamatnya agar bisa ditemukan. Masalahnya, kalau alamat itu tidak pernah berubah, siapa pun yang memasang scanner di beberapa tempat bisa tahu ke mana perangkat itu pergi. Jadi dibutuhkan mekanisme agar alamat bisa berubah, tetapi HP yang sudah dipasangkan tetap tahu bahwa itu perangkat yang sama. Solusinya adalah RPA dan IRK."

---

## Slide 3 — Jenis Alamat BLE

**Isi slide**

Langkah 1 — Public atau Random? (dilihat dari flag *Address Type* di paket)

| Address Type | Arti | Contoh dari log |
|---|---|---|
| 0 = Public | Alamat tetap dari pabrik (IEEE) | Board `20-81-9a-14-40-2e` |
| 1 = Random | Alamat dibuat sendiri oleh perangkat | `79-37-09-19-9e-2b` |

Langkah 2 — Jika Random, lihat **2 bit teratas byte pertama**

| 2 bit atas | Byte pertama | Jenis | Sifat |
|---|---|---|---|
| `11` | C0–FF | Static Random | Tetap selama perangkat menyala |
| `01` | 40–7F | **RPA** | Berganti berkala, bisa di-resolve dengan IRK |
| `00` | 00–3F | Non-Resolvable Private | Berganti, tidak bisa di-resolve |
| `10` | 80–BF | Reserved | Tidak dipakai |

**Visual**
- Diagram pohon: Alamat BLE → Public / Random → Static (`11`) / **RPA (`01`)** / NRPA (`00`). Sorot cabang RPA.

**Penjelasan**
> "Alamat BLE dibagi dua: Public, yaitu alamat pabrik yang tetap, dan Random, yaitu alamat yang dibuat perangkat sendiri. Bedanya ditandai oleh flag Address Type di paket, bukan dari isi alamat. Untuk alamat Random, jenisnya ditentukan oleh 2 bit teratas byte pertama. `11` berarti Static Random, `00` berarti Non-Resolvable, dan `01` berarti RPA. Aturan 2 bit ini hanya berlaku untuk alamat Random. Contohnya alamat public board `20-...` jika dilihat bitnya `00`, tetapi itu tetap alamat Public."

---

## Slide 4 — Apa itu RPA?

**Isi slide**
- **RPA = Resolvable Private Address**
- Alamat random **sementara** yang **berganti berkala** (default 900 detik)
- Orang asing: hanya melihat alamat acak yang terus berubah → sulit melacak
- Perangkat yang sudah bonded: tetap bisa mengenali pemiliknya (*resolvable*)
- Analogi: **nama samaran** yang diganti berkala

**Penjelasan**
> "RPA adalah alamat sementara. Disebut *private* karena menyembunyikan identitas asli, dan *resolvable* karena bisa 'dipecahkan' kembali ke identitas asli oleh perangkat yang punya kuncinya. Ibaratnya seseorang memakai nama samaran yang diganti setiap 15 menit. Orang asing bingung, tetapi teman dekat tetap tahu siapa dia."

---

## Slide 5 — Apa itu IRK?

**Isi slide**
- **IRK = Identity Resolving Key**
- Kunci rahasia **128 bit (16 byte)** milik setiap perangkat
- Dipakai untuk: **membuat** RPA (oleh pemilik) dan **me-resolve** RPA (oleh perangkat yang menyimpannya)
- Ditukar **satu kali saat bonding** lewat SMP *Identity Information* (0x08)
- Disimpan di NVRAM dan *resolving list* controller
- IRK **bukan** kunci enkripsi (enkripsi memakai LTK)

| IRK | Pemilik | Dipakai untuk |
|---|---|---|
| IRK board (Local IRK) | Board | HP mengenali RPA board |
| IRK HP (Peer IRK) | HP | Board mengenali RPA HP |

**Penjelasan**
> "IRK adalah kunci rahasia 128 bit. Pemiliknya memakai IRK untuk membuat RPA, dan perangkat yang menyimpan IRK itu memakainya untuk mengenali RPA tersebut. Karena itu saat bonding, board dan HP saling bertukar IRK. IRK hanya dikirim sekali saat bonding, lalu disimpan. Perlu dibedakan: IRK hanya untuk mengenali alamat, sedangkan untuk enkripsi koneksi dipakai LTK."

---

## Slide 6 — Struktur RPA

**Isi slide**
```
   79 - 37 - 09   |   19 - 9e - 2b
 └──── prand ────┘   └──── hash ────┘
   24 bit               24 bit
   2 bit atas = 01      hash = ah(IRK, prand)
```
- **prand**: 3 byte acak; 2 bit teratas dipaksa `01` (penanda RPA), 22 bit sisanya acak
- **hash**: 3 byte hasil fungsi `ah` dari IRK dan prand

Kenapa byte pertama `0x79` adalah RPA:
```
0x79 = 0111 1001
       ^^
       01 → RPA
```
Cara cepat: digit hex pertama **4, 5, 6, atau 7** → RPA.

**Visual**
- Kotak 6 byte: 3 byte kiri (prand) warna biru, 3 byte kanan (hash) warna oranye; 2 bit `01` diberi warna merah.

**Penjelasan**
> "RPA terdiri dari dua bagian. Tiga byte pertama adalah prand, yaitu angka acak yang 2 bit teratasnya dipaksa menjadi `01` sebagai label bahwa ini RPA. Tiga byte terakhir adalah hash, yaitu 'stempel rahasia' yang dihitung dari IRK dan prand. Contoh dari log saya: `79-37-09-19-9e-2b`. `0x79` dalam biner adalah `0111 1001`, 2 bit teratasnya `01`, jadi alamat ini RPA."

---

## Slide 7 — Cara Membuat prand (2 bit atas = 01)

**Isi slide**

Data dari log BTSpy (09:54:06):
```
HCI_LE_Rand → Random Number : 09 37 39 25 be 4e
```
1. Ambil 3 byte pertama: `09 37 39`
2. Balik urutan (little-endian → tampilan): `39-37-09`
3. Paksa 2 bit atas menjadi `01`:
```
0x39          = 0011 1001
& 0x3F        = 0011 1111   ← hapus 2 bit atas
| 0x40        = 0100 0000   ← set bit 6
hasil         = 0111 1001   = 0x79
```
Hasil: **prand = `79-37-09`**

**Penjelasan**
> "Board meminta angka acak ke controller lewat perintah `HCI_LE_Rand`. Board mengambil 3 byte, membalik urutannya karena BLE memakai format little-endian, lalu memaksa 2 bit teratas menjadi `01` dengan operasi AND `0x3F` dan OR `0x40`. Jadi `0x39` berubah menjadi `0x79`. Hasilnya, 6 bit lain tetap acak, tetapi labelnya selalu `01`."

---

## Slide 8 — Fungsi `ah` (Membuat Hash)

**Isi slide**
```
ah(k, r) = AES-128(k, r') mod 2^24
```
| Simbol | Arti | Contoh |
|---|---|---|
| k | IRK (16 byte) | IRK board |
| r | prand (3 byte) | `79-37-09` |
| r' | 13 byte nol + prand (16 byte) | `00 … 00 79 37 09` |
| mod 2^24 | Ambil 3 byte terakhir | `19-9e-2b` |

Sumber: Bluetooth Core Spec Vol 3, Part H, 2.2.2

Sifat:
- Satu arah → dari hash tidak bisa menebak IRK
- Bergantung kunci → hanya pemilik IRK yang bisa membuat hash yang benar
- AES-128 sudah ada di hardware Bluetooth → cepat

**Penjelasan**
> "`ah` adalah fungsi *random address hash* yang didefinisikan di spesifikasi Bluetooth. Caranya: prand ditambah 13 byte nol di depan agar panjangnya 16 byte, lalu dienkripsi AES-128 dengan IRK sebagai kunci. Dari hasil 16 byte, diambil 3 byte terakhir sebagai hash. Karena memakai AES, orang yang tidak punya IRK tidak bisa membuat atau memeriksa hash tersebut."

---

## Slide 9 — Alur Kerja RPA & IRK

**Isi slide**

Board (pembuat RPA):
1. Buat prand acak, 2 bit atas = `01`
2. hash = ah(IRK_board, prand)
3. RPA = prand + hash → dipakai untuk advertising
4. Ulangi setiap `rpa_refresh_timeout`

HP bonded (penerima):
1. Terima alamat, 2 bit atas `01` → ini RPA
2. Hitung ah(IRK_board yang disimpan, prand)
3. Hasil == hash di alamat? → **"Ini board saya"**

Perangkat lain (tanpa IRK):
- Hanya melihat 6 byte acak yang berubah-ubah → tidak bisa melacak

**Visual**
- Diagram alur: Board → (udara) → HP bonded ✅ / Scanner asing ❌

**Penjelasan**
> "Board membuat RPA dari prand dan IRK-nya, lalu memakainya untuk advertising dan menggantinya secara berkala. HP yang sudah bonded menyimpan IRK board, sehingga bisa menghitung ulang hash dari prand. Jika hasilnya sama, HP tahu itu board miliknya. Scanner asing tidak punya IRK, jadi tidak bisa menghubungkan alamat lama dan alamat baru."

---

## Slide 10 — Konfigurasi pada Program

**Isi slide**

`app_bt_cfg.c`:
```c
.rpa_refresh_timeout = WICED_BT_CFG_DEFAULT_RANDOM_ADDRESS_CHANGE_TIMEOUT, // 900 detik
```
| Nilai | Arti |
|---|---|
| `WICED_BT_CFG_DEFAULT_RANDOM_ADDRESS_CHANGE_TIMEOUT` | 900 detik (default) |
| `WICED_BT_CFG_DEFAULT_RANDOM_ADDRESS_NEVER_CHANGE` | 0 = RPA nonaktif |
| `60` | Dipakai saat pengujian agar pergantian cepat terlihat |

`app.c` — meneruskan HCI trace ke BTSpy:
```c
void app_hci_trace_cback( wiced_bt_hci_trace_type_t type, uint16_t length, uint8_t* p_data )
{
    wiced_transport_send_hci_trace( NULL, type, length, p_data );
}
```
- RPA tetap diaktifkan karena beberapa perangkat iOS membutuhkannya.

**Penjelasan**
> "Pengaturan RPA cukup di satu tempat, yaitu `rpa_refresh_timeout` di `app_bt_cfg.c`. Default-nya 900 detik, dan nilai 0 berarti RPA mati. Untuk pengujian saya ubah ke 60 detik agar pergantian alamat cepat terlihat. Selain itu, saya menambahkan callback HCI trace di `app.c` supaya semua paket HCI dikirim ke BTSpy melalui Client Control."

---

## Slide 11 — Metode Pengujian

**Isi slide**
- Tools: **BTSpy** + **Client Control** (HCI UART, COM6, 115200 baud)
- Langkah:
  1. Hapus bond di HP dan board
  2. Program board dengan `rpa_refresh_timeout = 60`
  3. Jalankan BTSpy → Client Control → reset board
  4. Amati `HCI_LE_Write_random_Address` (RPA berganti)
  5. Lakukan bonding → amati SMP *Identity Information*
  6. Verifikasi hash RPA dengan IRK (tanpa memprogram ulang board)

**Penjelasan**
> "Untuk pengujian saya memakai BTSpy sebagai penganalisis protokol dan Client Control untuk membuka port HCI UART board. Saya mengamati perintah `HCI_LE_Write_random_Address` untuk melihat RPA, lalu melakukan bonding untuk melihat pertukaran IRK. Semua dilakukan dalam satu sesi tanpa memprogram ulang board agar IRK dan RPA berasal dari kunci yang sama."

---

## Slide 12 — Bukti 1: Pertukaran IRK saat Bonding

**Isi slide**
```
10:07:37.517  HCI_Encryption_Change            Encryption Enable = 1
10:07:37.519  SMP SEND  Identity Information (0x08)  b0 97 .. .. 80 ee   ← IRK board
10:07:37.521  SMP SEND  Address Information  (0x09)  20-81-9a-14-40-2e
10:07:37.715  SMP RECV  Identity Information (0x08)  b0 2a .. .. 7d 93   ← IRK HP
10:07:37.715  SMP RECV  Address Information  (0x09)  98-12-e0-e3-85-3c
10:07:37.762  HCI_LE_Add_Device_To_Resolving_List
              Peer irk  : 93 7d .. .. 2a b0
              Local irk : ee 80 .. .. 97 b0
```
- IRK dikirim **setelah enkripsi aktif** → aman dari penyadap
- Nilai IRK di SMP dan di Resolving List sama, hanya **urutan byte terbalik** (little-endian vs MSB-first)

**Visual**
- Screenshot BTSpy dengan nilai IRK di-blur.

**Penjelasan**
> "Ini bukti pertukaran IRK. Setelah enkripsi aktif, board mengirim IRK-nya lewat SMP Identity Information, diikuti alamat identitasnya. HP melakukan hal yang sama. Setelah itu stack memasukkan kedua IRK ke resolving list controller. Perhatikan bahwa IRK board di paket SMP diawali `b0 97`, sedangkan di Local irk diawali `ee 80`. Isinya sama, hanya urutan byte-nya dibalik karena perbedaan format tampilan."

---

## Slide 13 — Bukti 2: RPA Berganti Setiap 60 Detik

**Isi slide**

| Waktu | RPA board (`HCI_LE_Write_random_Address`) |
|---|---|
| 09:54:06 | `79-37-09-19-9e-2b` |
| 09:55:06 | `4d-27-5f-b4-06-17` |
| 09:56:06 | `43-49-d7-cf-c5-39` |
| 09:57:06 | `6b-fa-33-14-c3-ff` |
| … | … |
| 10:07:06 | `70-a4-f9-60-81-06` |

- 14 kali pergantian, interval tepat **60 detik**
- Semua byte pertama dalam rentang `0x40–0x7F` → semua RPA valid
- Koneksi tidak putus saat alamat berganti

**Penjelasan**
> "Dengan timeout 60 detik, log menunjukkan board mengganti alamatnya tepat setiap 60 detik, total 14 kali. Semua alamat diawali digit 4 sampai 7, artinya 2 bit teratasnya `01`, jadi semuanya RPA yang valid. Pergantian ini juga terjadi saat HP masih terhubung dan koneksinya tidak terputus."

---

## Slide 14 — Bukti 3: Verifikasi Hash (14/14 Cocok)

**Isi slide**

| RPA | prand | hash di alamat | ah(IRK, prand) |
|---|---|---|---|
| `79-37-09-19-9e-2b` | `79-37-09` | `19-9e-2b` | `19-9e-2b` ✅ |
| `4d-27-5f-b4-06-17` | `4d-27-5f` | `b4-06-17` | `b4-06-17` ✅ |
| `43-49-d7-cf-c5-39` | `43-49-d7` | `cf-c5-39` | `cf-c5-39` ✅ |
| … (11 lainnya) | | | semua ✅ |
| `70-a4-f9-60-81-06` | `70-a4-f9` | `60-81-06` | `60-81-06` ✅ |

- Perhitungan memakai AES-128 sesuai rumus `ah`
- Implementasi divalidasi dengan **test vector resmi** Bluetooth Core Spec (hasil `0dfbaa` ✅)

**Penjelasan**
> "Ini bukti paling kuat. Saya mengambil IRK board dari log bonding, lalu menghitung ulang `ah(IRK, prand)` untuk setiap RPA. Hasilnya, ke-14 RPA cocok semua. Artinya, alamat yang terlihat acak itu benar-benar dibuat dari IRK board, dan siapa pun yang memiliki IRK tersebut dapat mengenalinya. Untuk memastikan perhitungan saya benar, fungsi `ah` juga saya uji dulu dengan test vector resmi dari spesifikasi Bluetooth."

---

## Slide 15 — Temuan Tambahan

**Isi slide**
- IRK lokal board **berubah setelah board diprogram ulang**:
  - Sesi 1: `6f 62 .. .. c6 95`
  - Sesi 2: `ee 80 .. .. 97 b0`
- Akibat:
  - RPA dari sesi lama tidak cocok dengan IRK sesi baru
  - HP tidak mengenali board lagi (tampil sebagai `Random`, tanpa enkripsi) → **harus bonding ulang**
- IRK HP tetap sama (`93 7d .. .. 2a b0`) karena HP tidak di-reset

**Penjelasan**
> "Saat pengujian, saya menemukan bahwa setelah board diprogram ulang, IRK lokal board berubah, kemungkinan karena NVRAM ikut terhapus. Akibatnya RPA baru tidak bisa di-resolve dengan IRK lama, dan HP tidak lagi mengenali board sehingga harus bonding ulang. Ini menunjukkan bahwa IRK benar-benar menjadi identitas perangkat: jika IRK berubah, perangkat dianggap perangkat lain."

---

## Slide 16 — Kesimpulan

**Isi slide**
- **RPA** = alamat sementara yang berganti berkala → **privasi**, perangkat sulit dilacak
- **IRK** = kunci rahasia 128 bit → perangkat bonded tetap bisa **mengenali** RPA
- Struktur RPA = **prand** (2 bit atas `01` + 22 bit acak) + **hash** = `ah(IRK, prand)`
- Terbukti di praktikum:
  - IRK ditukar saat bonding (SMP 0x08)
  - RPA berganti setiap 60 detik
  - Hash 14/14 RPA cocok dengan IRK
- Memprogram ulang board dapat menghapus IRK → bonding perlu diulang

**Penjelasan**
> "Kesimpulannya, RPA menyembunyikan identitas dengan alamat yang selalu berubah, sedangkan IRK yang ditukar saat bonding membuat perangkat tepercaya tetap bisa mengenalinya. Semua konsep ini sudah saya buktikan dengan data nyata dari board, termasuk verifikasi hash untuk 14 RPA."

---

## Slide Cadangan — Tanya Jawab

| Pertanyaan | Jawaban |
|---|---|
| Apakah IRK sama dengan kunci enkripsi? | Tidak. IRK hanya untuk me-resolve alamat. Enkripsi koneksi memakai LTK. |
| Apakah IRK dikirim setiap kali terhubung? | Tidak. Hanya saat bonding, lalu disimpan (di program ini ke NVRAM). |
| Apakah koneksi putus saat RPA berganti? | Tidak. Di log, alamat berganti saat HP masih terhubung dan koneksi tetap berjalan. |
| Kenapa `Local_Resolvable_Private_Address` bernilai 0? | Karena RPA dibuat oleh host stack dan diset lewat `HCI_LE_Write_random_Address`, bukan dibuat oleh controller. |
| Kenapa IRK aman dikirim? | IRK dikirim setelah enkripsi aktif (`HCI_Encryption_Change`), jadi penyadap tidak bisa membacanya. BTSpy bisa melihatnya karena merekam di level HCI di dalam board. |
| Bagaimana jika RPA dimatikan? | Set `rpa_refresh_timeout` ke `WICED_BT_CFG_DEFAULT_RANDOM_ADDRESS_NEVER_CHANGE` (0). Alamat tidak berganti, tetapi beberapa perangkat iOS bisa bermasalah. |
| Kenapa urutan byte IRK berbeda di SMP dan Resolving List? | Paket SMP memakai little-endian, sedangkan BTSpy menampilkan field Resolving List mulai dari byte paling signifikan. Isinya sama. |
| Apa beda RPA dan Non-Resolvable Private Address? | Keduanya berganti, tetapi NRPA (2 bit atas `00`) tidak punya hash, sehingga tidak bisa dikenali siapa pun. |
