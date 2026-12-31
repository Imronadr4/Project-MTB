#include "app_bt_cfg.h" // Memuat pengaturan Bluetooth yang digunakan saat stack diinisialisasi.
#include "sparcommon.h" // Memuat definisi umum dan utilitas dasar dari SDK.
#include "wiced_bt_dev.h" // Memuat tipe data dan API untuk perangkat serta event Bluetooth.
#include "wiced_bt_trace.h" // Memuat macro untuk mengirim pesan log debug.
#include "wiced_bt_stack.h" // Memuat deklarasi API untuk menginisialisasi Bluetooth stack.
#include "wiced_platform.h" // Memuat API perangkat keras platform, termasuk pengaturan GPIO.
#include "wiced_transport.h" // Memuat API transport data yang disediakan SDK.
#include "wiced_rtos.h" // Memuat API layanan RTOS dari SDK.
#include "cycfg.h" // Memuat deklarasi konfigurasi proyek yang dihasilkan oleh ModusToolbox.
#include "cycfg_gatt_db.h" // Memuat deklarasi database dan handle atribut GATT yang dihasilkan.
#include "app_bt_utils.h" // Memuat fungsi bantu aplikasi untuk menerjemahkan event Bluetooth.

/* Include header files */
#include "wiced_hal_pwm.h" // Memuat API untuk mengatur PWM sebagai sinyal kendali LED.
#include "wiced_hal_aclk.h" // Memuat API Auxiliary Clock yang menjadi jalur clock untuk PWM.

/*******************************************************************
 * Macros to assist development of the exercises
 ******************************************************************/
 
/* Convenient defines for thread sleep times */
#define SLEEP_10MS		(10) // Konstanta waktu 10 ms untuk jeda thread.
#define SLEEP_100MS		(100) // Konstanta waktu 100 ms untuk jeda thread.
#define SLEEP_250MS		(250) // Konstanta waktu 250 ms untuk jeda thread.
#define SLEEP_1000MS	(1000) // Konstanta waktu 1000 ms atau 1 detik untuk jeda thread.

/* PWM configuration defines */
#define PWM_FREQUENCY	(1000) // Frekuensi ACLK yang diminta untuk jalur clock PWM, dalam Hz.
#define PWM_MAX			(0xFFFF) // Nilai maksimum penghitung PWM 16-bit.
#define PWM_INIT		(PWM_MAX-999) // Nilai awal penghitung PWM untuk membentuk periode kedip.
#define LED_TOGGLE		(PWM_MAX-500) // Nilai pembanding PWM untuk mengubah sinyal sekitar setiap setengah periode.



/*******************************************************************
 * Function Prototypes
 ******************************************************************/
static wiced_bt_dev_status_t	app_bt_management_callback( wiced_bt_management_evt_t event, wiced_bt_management_evt_data_t *p_event_data ); // Deklarasi callback yang menerima event manajemen Bluetooth.
static wiced_bt_gatt_status_t	app_gatt_callback( wiced_bt_gatt_evt_t event, wiced_bt_gatt_event_data_t *p_data ); // Deklarasi callback yang menerima event koneksi dan permintaan GATT.

static wiced_bt_gatt_status_t	app_gatt_get_value( wiced_bt_gatt_read_t *p_data ); // Deklarasi fungsi internal untuk melayani permintaan baca atribut GATT.
static wiced_bt_gatt_status_t	app_gatt_set_value( wiced_bt_gatt_write_t *p_data ); // Deklarasi fungsi internal untuk melayani permintaan tulis atribut GATT.

void							app_set_advertisement_data( void ); // Deklarasi fungsi untuk menyusun dan memasang data advertising BLE.


/*******************************************************************
 * Global/Static Variables
 ******************************************************************/

/* Add global variables */
uint16_t connection_id = 0; // Menyimpan ID koneksi aktif; nilai 0 menandakan belum terhubung.

/*******************************************************************************
* Function Name: void application_start( void )
********************************************************************************/
void application_start( void ) // Fungsi awal aplikasi yang dipanggil oleh kerangka kerja saat perangkat mulai.
{
    #if ((defined WICED_BT_TRACE_ENABLE) || (defined HCI_TRACE_OVER_TRANSPORT)) // Jika debug trace diaktifkan, atur UART debug
        /* Select Debug UART setting to see debug traces on the appropriate port */
		wiced_set_debug_uart( WICED_ROUTE_DEBUG_TO_PUART ); // Mengarahkan keluaran log debug ke UART PUART.
    #endif

	WICED_BT_TRACE( "**** App Start **** \r\n" ); // Mencetak penanda bahwa aplikasi mulai berjalan.


    /* Initialize Stack and Register Management Callback */
	wiced_bt_stack_init( app_bt_management_callback, &wiced_bt_cfg_settings, wiced_bt_cfg_buf_pools ); // Memulai stack dengan konfigurasi dan buffer, lalu mendaftarkan callback event Bluetooth.
}


/*******************************************************************************
* Function Name: wiced_bt_dev_status_t app_bt_management_callback(
* 					wiced_bt_management_evt_t event,
* 					wiced_bt_management_evt_data_t *p_event_data )
********************************************************************************/
wiced_result_t app_bt_management_callback( wiced_bt_management_evt_t event, wiced_bt_management_evt_data_t *p_event_data ) // Menangani event yang dikirim Bluetooth stack setelah callback didaftarkan.
{
    wiced_result_t status = WICED_BT_SUCCESS; // Nilai awal balikan: penanganan event dianggap berhasil.

    WICED_BT_TRACE("Bluetooth Management Event: 0x%x %s\r\n", event, get_bt_event_name(event)); // Mencetak kode dan nama event yang sedang ditangani.

    switch( event ) // Memilih tindakan berdasarkan jenis event Bluetooth yang diterima.
    {
		case BTM_ENABLED_EVT: // Event bahwa controller dan host stack Bluetooth telah diaktifkan.
			if( WICED_BT_SUCCESS == p_event_data->enabled.status ) // Hanya lanjut jika proses aktivasi stack berhasil.
			{
				wiced_bt_device_address_t bda; // Menyediakan variabel untuk menampung alamat Bluetooth perangkat ini.
				wiced_bt_dev_read_local_addr( bda ); // Membaca alamat Bluetooth lokal ke variabel bda.
				WICED_BT_TRACE( "Local Bluetooth Device Address: [%B]\r\n", bda ); // Mencetak alamat Bluetooth lokal ke log.

				wiced_bt_gatt_register( app_gatt_callback ); // Mendaftarkan callback untuk menerima event dan permintaan GATT.
				wiced_bt_gatt_db_init( gatt_database, gatt_database_len ); // Memasang database GATT dan panjang datanya ke stack.

				wiced_bt_set_pairable_mode( WICED_FALSE, WICED_FALSE ); // Menonaktifkan pairing untuk konfigurasi aplikasi ini.

				wiced_hal_pwm_start( PWM0, PMU_CLK, LED_TOGGLE, PWM_INIT, 0 ); // Mengonfigurasi kanal PWM0 dengan PMU_CLK dan nilai penghitung yang ditentukan.
				wiced_hal_pwm_disable(PWM0); // Menahan PWM agar belum aktif sampai status advertising diproses.

				app_set_advertisement_data(); // Menyiapkan flags dan nama yang akan dikirim dalam paket advertising.
				wiced_bt_start_advertisements( BTM_BLE_ADVERT_UNDIRECTED_HIGH, 0, NULL ); // Memulai advertising BLE agar perangkat dapat ditemukan.
			}
			break;

		case BTM_PAIRING_IO_CAPABILITIES_BLE_REQUEST_EVT: // Event permintaan kemampuan input/output untuk pairing BLE; belum ditangani di sini.
			break; // Mengakhiri penanganan event ini agar tidak masuk ke case berikutnya.

		case BTM_PAIRING_COMPLETE_EVT: // Event bahwa proses pairing selesai; belum ada tindakan khusus.
			break; // Mengakhiri penanganan event ini.

		case BTM_ENCRYPTION_STATUS_EVT: // Event perubahan status enkripsi; belum ada tindakan khusus.
			break; // Mengakhiri penanganan event ini.

		case BTM_SECURITY_REQUEST_EVT: // Event permintaan akses keamanan; belum ditangani di sini.
			break; // Mengakhiri penanganan event ini.

		case BTM_PAIRED_DEVICE_LINK_KEYS_UPDATE_EVT: // Event pembaruan link key; penyimpanan belum diimplementasikan.
			break; // Mengakhiri penanganan event ini.

		case BTM_PAIRED_DEVICE_LINK_KEYS_REQUEST_EVT: // Stack meminta link key tersimpan, tetapi aplikasi tidak menyediakannya.
			status = WICED_BT_ERROR; // Mengembalikan error karena fitur penyimpanan link key tidak tersedia.
			break; // Mengakhiri penanganan event ini.

		case BTM_LOCAL_IDENTITY_KEYS_UPDATE_EVT: // Event pembaruan identity key lokal; penyimpanan belum diimplementasikan.
			break; // Mengakhiri penanganan event ini.

		case  BTM_LOCAL_IDENTITY_KEYS_REQUEST_EVT: // Stack meminta identity key lokal yang tersimpan.
			status = WICED_BT_ERROR; // Mengembalikan error karena pembacaan identity key belum tersedia.
			break; // Mengakhiri penanganan event ini.

		case BTM_BLE_SCAN_STATE_CHANGED_EVT: // Event perubahan status pemindaian BLE; belum ditangani aplikasi ini.
			break; // Mengakhiri penanganan event ini.

		case BTM_BLE_ADVERT_STATE_CHANGED_EVT: // Event perubahan status advertising BLE.
			WICED_BT_TRACE("Advertisement State Change: %s\r\n", get_bt_advert_mode_name(p_event_data->ble_advert_state_changed)); // Mencetak status advertising terbaru.
			if(p_event_data->ble_advert_state_changed == BTM_BLE_ADVERT_OFF ) // Memeriksa apakah advertising sedang berhenti.
			{
				if(connection_id == 0) // Jika belum ada koneksi aktif, berarti perangkat terputus.
				{
					wiced_hal_pwm_disable(PWM0); // Menghentikan sinyal PWM pada LED1.
					wiced_hal_aclk_disable(ACLK1); // Mematikan sumber clock ACLK1 untuk PWM.
					wiced_hal_gpio_select_function(LED1, WICED_GPIO); // Mengubah pin LED1 kembali menjadi GPIO biasa.
					wiced_hal_gpio_configure_pin(LED1, GPIO_OUTPUT_ENABLE , LED_STATE_OFF); // Mengatur pin LED1 sebagai output dan mematikan LED.
				}
				else // Jika connection_id bukan 0, perangkat sedang terhubung.
				{
					wiced_hal_pwm_disable(PWM0); // Menghentikan kedipan PWM pada LED1.
					wiced_hal_aclk_disable(ACLK1); // Mematikan sumber clock ACLK1 untuk PWM.
					wiced_hal_gpio_select_function(LED1, WICED_GPIO); // Mengubah pin LED1 kembali menjadi GPIO biasa.
					wiced_hal_gpio_configure_pin(LED1, GPIO_OUTPUT_ENABLE, LED_STATE_ON); // Mengatur pin LED1 sebagai output dan menyalakan LED.
				}
			}
			else // Jika advertising aktif, LED1 dibuat berkedip.
			{
				wiced_hal_gpio_select_function(LED1, WICED_PWM0); // Menghubungkan fungsi keluaran PWM0 ke pin LED1.
				wiced_hal_aclk_enable( PWM_FREQUENCY, ACLK1, ACLK_FREQ_24_MHZ ); // Mengaktifkan ACLK1 dengan sumber dasar 24 MHz untuk jalur clock PWM.
				wiced_hal_pwm_enable(PWM0); // Mengaktifkan PWM0 agar sinyal kedip keluar ke LED1.
			}
			break; // Mengakhiri penanganan event advertising.

		default: // Menangani event lain yang tidak memiliki case khusus.
			break; // Tidak melakukan tindakan untuk event yang tidak dikenal di sini.
    }

	return status; // Mengembalikan hasil penanganan event ke Bluetooth stack.
}


/*******************************************************************************
* Function Name: wiced_bt_gatt_status_t app_gatt_callback(
* 					wiced_bt_gatt_evt_t event,
* 					wiced_bt_gatt_event_data_t *p_data )
********************************************************************************/
wiced_bt_gatt_status_t app_gatt_callback( wiced_bt_gatt_evt_t event, wiced_bt_gatt_event_data_t *p_data ) // Menangani event koneksi dan permintaan atribut GATT.
{
    wiced_bt_gatt_status_t result = WICED_SUCCESS; // Menyimpan status hasil penanganan event GATT.

    wiced_bt_gatt_connection_status_t *p_conn = &p_data->connection_status; // Mengambil bagian data event yang berisi status koneksi.
    wiced_bt_gatt_attribute_request_t *p_attr = &p_data->attribute_request; // Mengambil bagian data event yang berisi permintaan atribut.

    switch( event ) // Memilih penanganan berdasarkan jenis event GATT.
    {
		case GATT_CONNECTION_STATUS_EVT: // Event perangkat lain terhubung atau terputus.
			if( p_conn->connected ) // Memeriksa apakah event menandakan koneksi berhasil.
			{
				WICED_BT_TRACE( "GATT connect to: BDA %B, Connection ID %d\r\n",p_conn->bd_addr, p_conn->conn_id ); // Mencetak alamat perangkat lawan dan ID koneksi.
				
				connection_id = p_conn->conn_id; // Menyimpan ID koneksi agar status koneksi dapat diperiksa fungsi lain.
			}
			else // Jika connected bernilai false, koneksi telah terputus.
			{
				WICED_BT_TRACE("GATT disconnect from: BDA %B, Connection ID '%d', Reason '%s'\r\n", p_conn->bd_addr, p_conn->conn_id, get_bt_gatt_disconn_reason_name(p_conn->reason) ); // Mencetak alamat, ID, dan alasan koneksi terputus.

				connection_id = 0; // Mengosongkan ID sebagai penanda tidak ada koneksi aktif.

				wiced_bt_start_advertisements( BTM_BLE_ADVERT_UNDIRECTED_HIGH, 0, NULL ); // Memulai advertising lagi agar perangkat dapat ditemukan kembali.
			}
			break; // Mengakhiri penanganan event koneksi.

		case GATT_ATTRIBUTE_REQUEST_EVT: // Event permintaan baca atau tulis atribut dari perangkat lain.
			switch( p_attr->request_type ) // Memilih fungsi berdasarkan jenis operasi GATT.
			{
				case GATTS_REQ_TYPE_READ: // Perangkat lain meminta membaca nilai atribut.
					result = app_gatt_get_value( &(p_attr->data.read_req) ); // Meneruskan detail permintaan baca ke fungsi pembaca nilai.
					break; // Mengakhiri penanganan cabang permintaan baca.

				case GATTS_REQ_TYPE_WRITE: // Perangkat lain meminta menulis nilai atribut.
					result = app_gatt_set_value( &(p_attr->data.write_req) ); // Meneruskan detail permintaan tulis ke fungsi penyimpan nilai.
					break; // Mengakhiri penanganan cabang permintaan tulis.
            }
			break; // Mengakhiri penanganan event permintaan atribut.

		default: // Menangani event GATT yang tidak memiliki penanganan khusus.
			break; // Tidak menjalankan tindakan tambahan untuk event lain.
    }

	return result; // Mengirim status penanganan event kembali ke Bluetooth stack.
}


/*******************************************************************************
* Function Name: app_gatt_get_value(
* 					wiced_bt_gatt_read_t *p_data )
********************************************************************************/
static wiced_bt_gatt_status_t	app_gatt_get_value( wiced_bt_gatt_read_t *p_data ) // Menyalin nilai atribut ke buffer untuk memenuhi permintaan baca GATT.
{
	uint16_t attr_handle = 	p_data->handle; // Handle atribut yang diminta
	uint8_t  *p_val = 		p_data->p_val; // Mengambil alamat buffer tujuan yang disediakan stack.
	uint16_t *p_len = 		p_data->p_val_len; // Mengambil alamat variabel kapasitas/panjang data balasan.
	uint16_t  offset =		p_data->offset; // 	Posisi byte awal pembacaan

	int i = 0; // Indeks untuk menelusuri tabel atribut eksternal.
	int j = 0; // Indeks untuk menampilkan byte hasil pembacaan.
	int len_to_copy; // Jumlah byte yang akan disalin ke buffer balasan.

	WICED_BT_TRACE("ukuran lookup table: %u\r\n", app_gatt_db_ext_attr_tbl_size);
	WICED_BT_TRACE("ukuran total lookup table: %u\r\n", (unsigned int)(app_gatt_db_ext_attr_tbl_size * sizeof(gatt_db_lookup_table_t)));
	WICED_BT_TRACE("Ukuran pointer p_data = %u byte\r\n", (unsigned int)sizeof(uint8_t *));
	WICED_BT_TRACE("Ukuran struct wiced_bt_gatt_read_t = %u byte\r\n", (unsigned int)sizeof(wiced_bt_gatt_read_t));
	WICED_BT_TRACE("Ukuran struct wiced_bool_t = %u byte\r\n", (unsigned int)sizeof(wiced_bool_t));
	WICED_BT_TRACE("Ukuran struct wiced_bt_gatt_write_t = %u byte\r\n", (unsigned int)sizeof(wiced_bt_gatt_write_t));
	WICED_BT_TRACE("Ukuran struct gatt_db_lookup_table_t = %u byte\r\n", (unsigned int)sizeof(gatt_db_lookup_table_t));
	WICED_BT_TRACE("Ukuran struct wiced_bt_gatt_status_t = %u byte\r\n", (unsigned int)sizeof(wiced_bt_gatt_status_t));
	WICED_BT_TRACE("Ukuran struct wiced_bt_gatt_read_t pointer = %u byte\r\n", (unsigned int)sizeof(wiced_bt_gatt_read_t *));
	WICED_BT_TRACE("Ukuran struct wiced_bt_gatt_write_t pointer = %u byte\r\n", (unsigned int)sizeof(wiced_bt_gatt_write_t *));
	WICED_BT_TRACE("Ukuran struct gatt_db_lookup_table_t pointer = %u byte\r\n", (unsigned int)sizeof(gatt_db_lookup_table_t *));
	WICED_BT_TRACE("Ukuran struct wiced_bt_gatt_status_t pointer = %u byte\r\n", (unsigned int)sizeof(wiced_bt_gatt_status_t *));

    wiced_bt_gatt_status_t res = WICED_BT_GATT_INVALID_HANDLE; // Nilai awal: handle dianggap tidak ditemukan.

    for (i = 0; i < app_gatt_db_ext_attr_tbl_size; i++) // Menelusuri semua entri atribut yang dikelola aplikasi.
    {
    	WICED_BT_TRACE("hasil1 = %u \r\n", app_gatt_db_ext_attr_tbl[i].handle);
        WICED_BT_TRACE("hasil2 = %u \r\n", attr_handle);

	    if (app_gatt_db_ext_attr_tbl[i].handle == attr_handle) // Memeriksa apakah handle entri sama dengan handle permintaan.
        {
	    	len_to_copy = app_gatt_db_ext_attr_tbl[i].cur_len; // Memulai dari panjang nilai atribut yang tersimpan.
	    	WICED_BT_TRACE("GATT read: handle=0x%04X offset=%u stored_len=%d capacity=%u\r\n",
	    		(unsigned int)attr_handle, (unsigned int)offset, len_to_copy, (unsigned int)*p_len);

	    	if ( offset >= len_to_copy) // Menolak offset yang berada di luar atau tepat di akhir nilai.
    		{
	    		return WICED_BT_GATT_INVALID_OFFSET; // Mengembalikan error karena tidak ada data pada offset tersebut.
    		}

	    	len_to_copy = len_to_copy - offset; // Menghitung sisa panjang data mulai dari offset.
	    	WICED_BT_TRACE("GATT read: remaining_len=%d capacity=%u\r\n",
	    		len_to_copy, (unsigned int)*p_len);

            if (len_to_copy > *p_len) // Memeriksa apakah sisa data melebihi kapasitas buffer tujuan.
            {
	            	len_to_copy = *p_len; // Membatasi jumlah salinan agar tidak melampaui kapasitas buffer.
            }

			*p_len = len_to_copy; // Memberi tahu stack jumlah byte yang akan dikembalikan.
			memcpy(p_val, app_gatt_db_ext_attr_tbl[i].p_data + offset, len_to_copy); // Menyalin data dari atribut ke buffer balasan.
			WICED_BT_TRACE("GATT read data:");
			for (j = 0; j < len_to_copy; j++)
			{
				WICED_BT_TRACE(" %02X", (unsigned int)p_val[j]);
			}
			WICED_BT_TRACE("\r\n");
			res = WICED_BT_GATT_SUCCESS; // Menandai bahwa pembacaan berhasil.

            switch ( attr_handle ) // Menjalankan tindakan tambahan sesuai atribut yang dibaca.
            {
				case HDLC_MYSVC_LED_VALUE: // Menangani pembacaan atribut status LED.
					WICED_BT_TRACE( "LED is %s\r\n", app_mysvc_led[0] ? "ON" : "OFF" ); // Mencetak status LED yang tersimpan.
					break; // Mengakhiri tindakan tambahan untuk atribut LED.
            }
			break; // Menghentikan pencarian setelah handle yang cocok ditemukan.
       }
    }
	return res; // Mengembalikan status baca ke callback GATT.
}


/*******************************************************************************
* Function Name: app_gatt_set_value(
*					wiced_bt_gatt_write_t *p_data )
********************************************************************************/
static wiced_bt_gatt_status_t	app_gatt_set_value( wiced_bt_gatt_write_t *p_data ) // Memvalidasi dan menyimpan nilai dari permintaan tulis GATT.
{
	uint16_t attr_handle = 	p_data->handle; // Mengambil handle atribut yang akan ditulis.
	uint8_t  *p_val = 		p_data->p_val; // Mengambil alamat data baru yang dikirim perangkat lain.
	uint16_t len = 			p_data->val_len; // Mengambil panjang data baru dalam byte.

	int i = 0; // Indeks untuk menelusuri tabel atribut eksternal.
	wiced_bool_t validLen = WICED_FALSE; // Penanda apakah panjang data sesuai kapasitas atribut.


	wiced_bt_gatt_status_t res = WICED_BT_GATT_INVALID_HANDLE; // Nilai awal: handle dianggap tidak ditemukan.

	for (i = 0; i < app_gatt_db_ext_attr_tbl_size; i++) // Menelusuri semua entri atribut yang dikelola aplikasi.
    {
		WICED_BT_TRACE("hasil1 = %u \r\n", app_gatt_db_ext_attr_tbl[i].handle);
		WICED_BT_TRACE("hasil2 = %u \r\n", attr_handle);


		if (app_gatt_db_ext_attr_tbl[i].handle == attr_handle) // Memeriksa apakah handle entri sama dengan handle permintaan.
        {
			validLen = (app_gatt_db_ext_attr_tbl[i].max_len >= len); // Memastikan data baru tidak melebihi kapasitas maksimum atribut.
            if (validLen)
            {
				app_gatt_db_ext_attr_tbl[i].cur_len = len; // Memperbarui panjang nilai atribut yang tersimpan.
				memcpy(app_gatt_db_ext_attr_tbl[i].p_data, p_val, len); // Menyalin data baru ke penyimpanan atribut.
				res = WICED_BT_GATT_SUCCESS; // Menandai bahwa penulisan berhasil.

				switch ( attr_handle ) // Menjalankan tindakan tambahan berdasarkan atribut yang ditulis.
                {
	                	case HDLC_MYSVC_LED_VALUE: // Jika atribut status LED ditulis, perbarui pin LED2.
						wiced_hal_gpio_set_pin_output(LED2, !(app_mysvc_led[0]) ); // Mengatur keluaran LED2 dari nilai atribut; logika dibalik sesuai rangkaian LED.
						WICED_BT_TRACE( "Turn the LED %s\r\n", app_mysvc_led[0] ? "ON" : "OFF" ); // Mencetak status LED setelah nilai diperbarui.
						break; // Mengakhiri tindakan khusus untuk atribut LED.
                }
            }
            else
            {
				res = WICED_BT_GATT_INVALID_ATTR_LEN; // Menolak data karena panjangnya melebihi kapasitas atribut.
            }
			break; // Menghentikan pencarian setelah handle yang cocok ditemukan.
        }
    }

	return res; // Mengembalikan status penulisan ke callback GATT.
}


/*******************************************************************************
* Function Name: void app_set_advertisement_data( void )
********************************************************************************/
void app_set_advertisement_data( void ) // Menyusun lalu mendaftarkan elemen data advertising BLE.
{
	wiced_bt_ble_advert_elem_t adv_elem[2] = { 0 }; // Menyediakan dua slot elemen advertising dan menginisialisasinya ke nol.
	uint8_t adv_flag = BTM_BLE_GENERAL_DISCOVERABLE_FLAG | BTM_BLE_BREDR_NOT_SUPPORTED; // Mengatur perangkat agar dapat ditemukan dan menandai bahwa BR/EDR tidak digunakan.
	uint8_t num_elem = 0; // Menghitung jumlah elemen advertising yang telah disiapkan.

	adv_elem[num_elem].advert_type = BTM_BLE_ADVERT_TYPE_FLAG; // Menetapkan elemen pertama sebagai flags BLE.
	adv_elem[num_elem].len = sizeof( uint8_t ); // Menetapkan panjang data flags sebesar satu byte.
	adv_elem[num_elem].p_data = &adv_flag; // Menunjuk ke byte yang berisi nilai flags.
	num_elem++; // Menandai bahwa satu elemen sudah disiapkan.

	adv_elem[num_elem].advert_type = BTM_BLE_ADVERT_TYPE_NAME_COMPLETE; // Menetapkan elemen berikutnya sebagai nama lengkap perangkat.
	adv_elem[num_elem].len = app_gap_device_name_len; // Menetapkan panjang nama perangkat.
	adv_elem[num_elem].p_data = app_gap_device_name; // Menunjuk ke data nama perangkat yang dikonfigurasi aplikasi.
	num_elem++; // Menandai bahwa elemen nama juga sudah disiapkan.

	wiced_bt_ble_set_raw_advertisement_data( num_elem, adv_elem ); // Menyerahkan kedua elemen advertising ke Bluetooth stack.
}
