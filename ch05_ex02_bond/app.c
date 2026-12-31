#include "app_bt_cfg.h"
#include "sparcommon.h"
#include "wiced_bt_dev.h"
#include "wiced_bt_trace.h"
#include "wiced_bt_stack.h"
#include "wiced_platform.h"
#include "wiced_transport.h"
#include "wiced_rtos.h"
#include "cycfg.h"
#include "cycfg_gatt_db.h"
#include "app_bt_utils.h"
#include "wiced_hal_pwm.h"
#include "wiced_hal_aclk.h"
#include "wiced_hal_puart.h"
#include "wiced_hal_nvram.h"


/*******************************************************************
 * Macros to assist development of the exercises
 ******************************************************************/
 
/* Convenient defines for thread sleep times */
#define SLEEP_10MS		(10)
#define SLEEP_100MS		(100)
#define SLEEP_250MS		(250)
#define SLEEP_1000MS	(1000)

/* PWM configuration defines */
#define PWM_FREQUENCY			(1000)
#define PWM_MAX					(0xFFFF) // 64536
#define PWM_INIT_BONDING		(PWM_MAX-999) // timer mulai dari 64536 → 1000 tick = 1 detik
#define PWM_INIT_BONDED			(PWM_MAX-199) // timer mulai dari 65336 → 200 tick = 0,2 detik
/* PWM compare value for blinking the LED with a 50% duty cycle */
#define LED_TOGGLE_BONDING		(PWM_MAX-500) // LED toggle di tengah periode 1 detik (50%)
#define LED_TOGGLE_BONDED		(PWM_MAX-100) // LED toggle di tengah periode 0.2 detik (50%)


/* Bonding modes */
#define BONDING (0) // bonding adalah proses bertukar dan menyimpan “kunci”
#define BONDED  (1) // bonded berarti perangkat sudah memiliki kunci yang tersimpan

/* ID slot NVRAM: satu slot untuk data bond dan satu slot untuk kunci identitas lokal. */
#define VSID_BONDINFO				(WICED_NVRAM_VSID_START)
#define VSID_LOCAL_IDENTITY_KEYS	(WICED_NVRAM_VSID_START+1)

/*******************************************************************
 * Function Prototypes
 ******************************************************************/
static wiced_bt_dev_status_t	app_bt_management_callback( wiced_bt_management_evt_t event, wiced_bt_management_evt_data_t *p_event_data );
static wiced_bt_gatt_status_t	app_gatt_callback( wiced_bt_gatt_evt_t event, wiced_bt_gatt_event_data_t *p_data );

static wiced_bt_gatt_status_t	app_gatt_get_value( wiced_bt_gatt_read_t *p_data );
static wiced_bt_gatt_status_t	app_gatt_set_value( wiced_bt_gatt_write_t *p_data );

void							app_set_advertisement_data( void );

void 							button_cback( void *data, uint8_t port_pin );
void							rx_cback( void *data );

static void 					print_array(void * to_print, uint16_t len);
static void						print_hex(const char *label, const uint8_t *data, uint16_t len);
static const char*				addr_type_name(uint8_t type);
static void						print_bond_keys(const char *title, wiced_bt_device_link_keys_t *p_keys);


/*******************************************************************
 * Global/Static Variables
 ******************************************************************/
uint16_t connection_id = 0;

const wiced_transport_cfg_t transport_cfg =
{
    .type = WICED_TRANSPORT_UART,
    .cfg =
    {
        .uart_cfg =
        {
            .mode = WICED_TRANSPORT_UART_HCI_MODE,
            .baud_rate =  115200
        },
    },
    .rx_buff_pool_cfg =
    {
        .buffer_size = 0,
        .buffer_count = 0
    },
    .p_status_handler = NULL,
    .p_data_handler = NULL,
    .p_tx_complete_cback = NULL
};

uint8_t bond_mode = BONDING;		// status perangkat: BONDING atau BONDED

/* Struktur data bond akan disimpan ke NVRAM */

struct bondinfo
{
	uint8_t							cccd[2]; // status subscribe notify/indicate dari HP (2 byte)
	wiced_bt_device_link_keys_t 	link_keys; // alamat HP + kunci enkripsi hasil pairing
}  bondinfo;

/* Teruskan paket HCI ke HCI UART agar bisa dilihat di BTSpy lewat Client Control */
void app_hci_trace_cback( wiced_bt_hci_trace_type_t type, uint16_t length, uint8_t* p_data )
{
	wiced_transport_send_hci_trace( NULL, type, length, p_data );
}

/* Kunci identitas milik perangkat lokal; juga disimpan agar identitas BLE tetap konsisten. */
wiced_bt_local_identity_keys_t 	identity_keys;

/*******************************************************************************
* Function Name: void application_start( void )
********************************************************************************/
void application_start( void )
{
	wiced_transport_init( &transport_cfg );
    #if ((defined WICED_BT_TRACE_ENABLE) || (defined HCI_TRACE_OVER_TRANSPORT))
        /* Select Debug UART setting to see debug traces on the appropriate port */
        wiced_set_debug_uart( WICED_ROUTE_DEBUG_TO_PUART );
    #endif

    WICED_BT_TRACE( "**** App Start **** \r\n" );
    wiced_bt_dev_register_hci_trace( app_hci_trace_cback );

    /* Initialize Stack and Register Management Callback */
    wiced_bt_stack_init( app_bt_management_callback, &wiced_bt_cfg_settings, wiced_bt_cfg_buf_pools );
}


/*******************************************************************************
* Function Name: wiced_bt_dev_status_t app_bt_management_callback(
* 					wiced_bt_management_evt_t event,
* 					wiced_bt_management_evt_data_t *p_event_data )
********************************************************************************/
wiced_result_t app_bt_management_callback( wiced_bt_management_evt_t event, wiced_bt_management_evt_data_t *p_event_data )
{
    wiced_result_t status = WICED_BT_SUCCESS;

    wiced_result_t nvram_status; // status hasil baca/tulis NVRAM

    WICED_BT_TRACE("Bluetooth Management Event: 0x%x %s\r\n", event, get_bt_event_name(event));

    switch( event )
    {
		case BTM_ENABLED_EVT:								// Bluetooth Controller and Host Stack Enabled
			if( WICED_BT_SUCCESS == p_event_data->enabled.status )
			{
				/* Print out the local Bluetooth Device Address. The address type  is set in the makefile (BT_DEVICE_ADDRESS) */
				wiced_bt_device_address_t bda;
				wiced_bt_dev_read_local_addr( bda );
				WICED_BT_TRACE( "Local Bluetooth Device Address: [%B]\r\n", bda );

				/* Muat data bond dari NVRAM ke RAM. Jika berhasil, perangkat pernah menyimpan pasangan. */
				memset( &bondinfo, 0, sizeof(bondinfo) ); // inisialisasi struktur bondinfo dengan nol sebelum membaca dari NVRAM
				wiced_hal_read_nvram( VSID_BONDINFO, sizeof(bondinfo), (uint8_t*)&bondinfo, &nvram_status); // baca data bonding dari NVRAM
				if( nvram_status == WICED_BT_SUCCESS ) // jika pembacaan NVRAM berhasil, berarti ada informasi bonding sebelumnya
				{
					wiced_bt_dev_add_device_to_address_resolution_db ( &bondinfo.link_keys ); // daftarkan kunci/alamat peer agar dapat dikenali saat koneksi aman
					WICED_BT_TRACE("\tBonding info found in NVRAM. Link key added to address resolution database\r\n" ); // tampilkan informasi bonding yang ditemukan
					bond_mode = BONDED; /* We have bonding information already, so don't go into bonding mode */
				}
				else
				{
					WICED_BT_TRACE("\tNo bonding info found in NVRAM\r\n" );
				}

				/* Print existing bonding info */
				print_bond_keys("BOND INFO DARI NVRAM (saat boot)", &bondinfo.link_keys);
				print_hex("  CCCD tersimpan    ", bondinfo.cccd, sizeof(bondinfo.cccd));

				/* Register GATT callback and initialize the GATT database */
				wiced_bt_gatt_register( app_gatt_callback );
				wiced_bt_gatt_db_init( gatt_database, gatt_database_len );

				/* Enable/disable pairing */
				wiced_bt_set_pairable_mode( WICED_TRUE, WICED_FALSE );

				/* Atur PWM awal; nilai PWM akan diganti sesuai status BONDING atau BONDED saat advertising. */
				/* Configure the PWM and then disable it. */
				/* Routing of the PWM to the pin and starting ACLK will be done once advertising starts. */
				wiced_hal_pwm_start( PWM0, PMU_CLK, LED_TOGGLE_BONDING, PWM_INIT_BONDING, 0 );
				// matikan PWM setelah konfigurasi awal
				wiced_hal_pwm_disable(PWM0);

				// Siapkan PUART untuk menerima perintah dari terminal melalui interrupt.
				wiced_hal_puart_register_interrupt( rx_cback ); // daftarkan callback untuk menerima interrupt dari PUART
				wiced_hal_puart_set_watermark_level( 1 ); // atur level watermark untuk menerima interrupt setiap kali menerima satu byte
				wiced_hal_puart_enable_rx(); // aktifkan penerimaan data pada PUART

				/* Configure the button to trigger an interrupt when pressed */
				wiced_hal_gpio_configure_pin( USER_BUTTON1,
					( GPIO_INPUT_ENABLE | GPIO_PULL_UP | GPIO_EN_INT_FALLING_EDGE ),
					GPIO_PIN_OUTPUT_HIGH );
				wiced_hal_gpio_register_pin_for_interrupt(USER_BUTTON1, button_cback, 0);

 				/* Create the packet and begin advertising */
				app_set_advertisement_data();
				wiced_bt_start_advertisements( BTM_BLE_ADVERT_UNDIRECTED_HIGH, 0, NULL );
			}
			break;

		case BTM_PAIRING_IO_CAPABILITIES_BLE_REQUEST_EVT: 		// IO capabilities request
			p_event_data->pairing_io_capabilities_ble_request.auth_req = BTM_LE_AUTH_REQ_SC_MITM_BOND;
			p_event_data->pairing_io_capabilities_ble_request.init_keys = BTM_LE_KEY_PENC|BTM_LE_KEY_PID;
			p_event_data->pairing_io_capabilities_ble_request.local_io_cap = BTM_IO_CAPABILITIES_NONE;
			p_event_data->pairing_io_capabilities_ble_request.max_key_size = 0x10;
			p_event_data->pairing_io_capabilities_ble_request.resp_keys = BTM_LE_KEY_PENC|BTM_LE_KEY_PID;
			p_event_data->pairing_io_capabilities_ble_request.oob_data = BTM_OOB_NONE;
			WICED_BT_TRACE("\r\n[1] PAIRING REQUEST dari %B -> kirim PAIRING RESPONSE\r\n",
					p_event_data->pairing_io_capabilities_ble_request.bd_addr);
			WICED_BT_TRACE("    IO cap: NONE -> association model: Just Works\r\n");
			WICED_BT_TRACE("    Auth  : Secure Connections + MITM + Bonding\r\n");
			WICED_BT_TRACE("    Keys  : ENC (LTK) + ID (IRK + identity address)\r\n");
			break;

		case BTM_PAIRING_COMPLETE_EVT: 						// Pairing Complete event
			WICED_BT_TRACE("\r\n[6] PAIRING COMPLETE dengan %B\r\n", p_event_data->pairing_complete.bd_addr);
			WICED_BT_TRACE("    reason=%d sec_level=%d bonding_status=%d\r\n",
					p_event_data->pairing_complete.pairing_complete_info.ble.reason,
					p_event_data->pairing_complete.pairing_complete_info.ble.sec_level,
					p_event_data->pairing_complete.bonding_status);
			WICED_BT_TRACE("    identity (resolved) : %B (%s)\r\n",
					p_event_data->pairing_complete.pairing_complete_info.ble.resolved_bd_addr,
					addr_type_name(p_event_data->pairing_complete.pairing_complete_info.ble.resolved_bd_addr_type));
			if ( p_event_data->pairing_complete.pairing_complete_info.ble.reason == WICED_BT_SUCCESS ) /* Bonding successful */
			{
				WICED_BT_TRACE("    ==> PAIRED + BONDED\r\n");
				// Tandai bahwa peer sudah berhasil dipasangkan; status ini mengubah pola kedip LED.
				bond_mode = BONDED; /* remember that the device is now bonded */
			}
			else
			{
				WICED_BT_TRACE("    ==> PAIRING GAGAL\r\n");
				status = WICED_BT_ERROR;
			}
			break;

		case BTM_ENCRYPTION_STATUS_EVT: 						// Encryption Status Event
			WICED_BT_TRACE("\r\n[3] ENCRYPT LINK dengan %B : %s\r\n",
					p_event_data->encryption_status.bd_addr,
					(p_event_data->encryption_status.result == WICED_BT_SUCCESS) ? "BERHASIL" : "GAGAL");
	        /* Connection has been encrypted to a device that was previously bonded meaning that at
	         * powerup, we already loaded the correct paired device info from NVRAM. Pulihkan CCCD
	         * yang pernah disimpan agar langganan notification client tetap aktif setelah tersambung ulang. */
	        if( bond_mode == BONDED)
	    	{
	    		/* Set CCCD value from the value that was previously saved in the NVRAM */
	    		app_mysvc_counter_client_char_config[0] = bondinfo.cccd[0];
	    		app_mysvc_counter_client_char_config[1] = bondinfo.cccd[1];
	    		WICED_BT_TRACE("Restored saved CCCD info\r\n");
	    	}
			break;

		case BTM_SECURITY_REQUEST_EVT: 						// Security access
			WICED_BT_TRACE("\r\n[2] SECURITY REQUEST (authentication) dari %B, mode %s\r\n",
					p_event_data->security_request.bd_addr, (bond_mode == BONDING) ? "BONDING" : "BONDED");
	    	if( bond_mode == BONDING ) /* Only grant access if we are in bonding mode */
	    	{
	    		// Izinkan permintaan keamanan hanya saat perangkat sedang menerima pairing baru.
	    		wiced_bt_ble_security_grant( p_event_data->security_request.bd_addr, WICED_BT_SUCCESS );
	    	}
	    	else
	    	{
	    		WICED_BT_TRACE("Security Request Denied - not in bonding mode\r\n");
	    		status = WICED_BT_FAILED_ON_SECURITY;
	    	}
			break;

		case BTM_PAIRED_DEVICE_LINK_KEYS_UPDATE_EVT: 			// Save link keys with app

			memcpy(&(bondinfo.link_keys), &(p_event_data->paired_device_link_keys_update), sizeof(wiced_bt_device_link_keys_t));
			wiced_hal_write_nvram ( VSID_BONDINFO, sizeof(bondinfo), (uint8_t*)&bondinfo, &nvram_status );
			WICED_BT_TRACE("\r\n[4] KEY EXCHANGE selesai -> [5] STORE KEYS (kunci peer) ke NVRAM VSID 0x%X\r\n", VSID_BONDINFO);
			print_bond_keys("KUNCI PEER YANG DISIMPAN", &bondinfo.link_keys);
			if(nvram_status == WICED_SUCCESS)
			{
				WICED_BT_TRACE( "\tBonding info saved to NVRAM %B result: %d \n\r", (uint8_t*)&(bondinfo.link_keys), nvram_status );
			}
			else
			{
				WICED_BT_TRACE("NVRAM Write Error: %d\r\n", nvram_status);
				status = WICED_BT_ERROR;
			}
			break;

		case BTM_PAIRED_DEVICE_LINK_KEYS_REQUEST_EVT: 		// Retrieval saved link keys
			if( bond_mode == BONDED)
			{
				// Berikan kembali kunci yang tersimpan kepada stack saat diminta untuk koneksi berikutnya.
				memcpy(&(p_event_data->paired_device_link_keys_request), &(bondinfo.link_keys), sizeof(wiced_bt_device_link_keys_t));
				wiced_bt_dev_add_device_to_address_resolution_db ( &bondinfo.link_keys );
				WICED_BT_TRACE("\r\n[RECONNECT] LOAD KEYS dari NVRAM -> enkripsi tanpa pairing ulang\r\n");
				print_bond_keys("KUNCI PEER YANG DIPAKAI", &bondinfo.link_keys);
			}
			else /* keys not available, so we must return error to get the Stack to generate new keys */
			{
				status = WICED_BT_ERROR;
			}
			break;

		case BTM_LOCAL_IDENTITY_KEYS_UPDATE_EVT: 				// Save keys to NVRAM
			// Simpan kunci identitas lokal yang dibuat stack supaya bisa digunakan kembali setelah restart.
			memcpy(&(identity_keys), &(p_event_data->local_identity_keys_update), sizeof(wiced_bt_local_identity_keys_t));
			wiced_hal_write_nvram ( VSID_LOCAL_IDENTITY_KEYS, sizeof(wiced_bt_local_identity_keys_t), (uint8_t*)&identity_keys, &nvram_status );
			WICED_BT_TRACE("\r\n[STORE KEYS] Kunci identitas lokal (IRK board) ke NVRAM VSID 0x%X\r\n", VSID_LOCAL_IDENTITY_KEYS);
			print_array(&identity_keys, sizeof(identity_keys));
			if(nvram_status == WICED_SUCCESS)
			{
				WICED_BT_TRACE( "\tLocal Identity Key saved to NVRAM \n\r");
			}
			else
			{
				WICED_BT_TRACE("NVRAM Write Error: %d\r\n", nvram_status);
				status = WICED_BT_ERROR;
			}
			break;

		case  BTM_LOCAL_IDENTITY_KEYS_REQUEST_EVT: 			// Read keys from NVRAM
			// Saat stack meminta kunci identitas, coba ambil kunci lama dari NVRAM.
			memset( &identity_keys, 0, sizeof(identity_keys) );
			wiced_hal_read_nvram( VSID_LOCAL_IDENTITY_KEYS, sizeof(wiced_bt_local_identity_keys_t), (uint8_t*)&identity_keys, &nvram_status);
			if( nvram_status == WICED_BT_SUCCESS )
			{
				WICED_BT_TRACE("\tIdentity keys found in NVRAM:\r\n" );
				print_array(&identity_keys, sizeof(identity_keys));

				/* Provide keys to the stack */
				memcpy(&(p_event_data->local_identity_keys_request), &identity_keys, sizeof(wiced_bt_local_identity_keys_t));

				/* Return success so that Stack will not generate new keys */
				status = WICED_BT_SUCCESS;
			}
			else
			{
				WICED_BT_TRACE("\tNo identity keys found in NVRAM\r\n" );
				/* Return error so that Stack will generate new keys */
				status = WICED_BT_ERROR;
			}
			break;

		case BTM_BLE_SCAN_STATE_CHANGED_EVT: 					// Scan State Change
			break;

		case BTM_BLE_ADVERT_STATE_CHANGED_EVT:					// Advertising State Change
			WICED_BT_TRACE("Advertisement State Change: %s\r\n", get_bt_advert_mode_name(p_event_data->ble_advert_state_changed));
            /* Turn LED ON, OFF, or blinking based on advertising and connection status */
			if(p_event_data->ble_advert_state_changed == BTM_BLE_ADVERT_OFF ) /* Advertising is off */
			{
				if(connection_id == 0) /* Disconnected */
				{
					/* Adv off and disconnected - stop PWM and turn OFF the LED */
					wiced_hal_pwm_disable(PWM0);
					wiced_hal_aclk_disable(ACLK1);
					wiced_hal_gpio_select_function(LED1, WICED_GPIO);
					wiced_hal_gpio_configure_pin(LED1, GPIO_OUTPUT_ENABLE , LED_STATE_OFF);
				}
				else /* Connected */
				{
					/* Adv off and connected - stop PWM and turn ON the LED */
					wiced_hal_pwm_disable(PWM0);
					wiced_hal_aclk_disable(ACLK1);
					wiced_hal_gpio_select_function(LED1, WICED_GPIO);
					wiced_hal_gpio_configure_pin(LED1, GPIO_OUTPUT_ENABLE, LED_STATE_ON);
				}
			}
			else /* Advertising is on - blink the LED */
			{
				if( bond_mode == BONDED )	/* Device is bonded - blink fast */
				{
					wiced_hal_gpio_select_function(LED1, WICED_PWM0);
					wiced_hal_aclk_enable( PWM_FREQUENCY, ACLK1, ACLK_FREQ_24_MHZ );
					wiced_hal_pwm_change_values( PWM0, LED_TOGGLE_BONDED, PWM_INIT_BONDED );
					wiced_hal_pwm_enable( PWM0 );
				}
				else 						/* Device is BONDING - blink slow */
				{
					wiced_hal_gpio_select_function(LED1, WICED_PWM0);
					wiced_hal_aclk_enable( PWM_FREQUENCY, ACLK1, ACLK_FREQ_24_MHZ );
					wiced_hal_pwm_change_values( PWM0, LED_TOGGLE_BONDING, PWM_INIT_BONDING );
					wiced_hal_pwm_enable( PWM0 );
				}
			}
			break;

		default:
			break;
    }

    return status;
}


/*******************************************************************************
* Function Name: wiced_bt_gatt_status_t app_gatt_callback(
* 					wiced_bt_gatt_evt_t event,
* 					wiced_bt_gatt_event_data_t *p_data )
********************************************************************************/
wiced_bt_gatt_status_t app_gatt_callback( wiced_bt_gatt_evt_t event, wiced_bt_gatt_event_data_t *p_data )
{
    wiced_bt_gatt_status_t result = WICED_SUCCESS;

    wiced_bt_gatt_connection_status_t *p_conn = &p_data->connection_status;
    wiced_bt_gatt_attribute_request_t *p_attr = &p_data->attribute_request;

    switch( event )
    {
        case GATT_CONNECTION_STATUS_EVT:					// Remote device initiates connect/disconnect
            if( p_conn->connected )
			{
				WICED_BT_TRACE( "\r\n[GATT] connect to: BDA %B (%s), Connection ID %d\r\n",
						p_conn->bd_addr, addr_type_name(p_conn->addr_type), p_conn->conn_id );
				
				/* Handle the connection */
				connection_id = p_conn->conn_id;
			}
			else
			{
				// Device has disconnected
				WICED_BT_TRACE("GATT disconnect from: BDA %B, Connection ID '%d', Reason '%s'\r\n", p_conn->bd_addr, p_conn->conn_id, get_bt_gatt_disconn_reason_name(p_conn->reason) );

				/* Handle the disconnection */
				connection_id = 0;

				/* Restart the advertisements */
				wiced_bt_start_advertisements( BTM_BLE_ADVERT_UNDIRECTED_HIGH, 0, NULL );
			}
            break;

        case GATT_ATTRIBUTE_REQUEST_EVT:					// Remote device initiates a GATT read/write
			switch( p_attr->request_type )
			{
				case GATTS_REQ_TYPE_READ:
					result = app_gatt_get_value( &(p_attr->data.read_req) );
					break;

				case GATTS_REQ_TYPE_WRITE:
					result = app_gatt_set_value( &(p_attr->data.write_req) );
					break;
            }
            break;

        default:
            break;
    }

    return result;
}


/*******************************************************************************
* Function Name: app_gatt_get_value(
* 					wiced_bt_gatt_read_t *p_data )
********************************************************************************/
static wiced_bt_gatt_status_t	app_gatt_get_value( wiced_bt_gatt_read_t *p_data )
{
	uint16_t attr_handle = 	p_data->handle;
	uint8_t  *p_val = 		p_data->p_val;
	uint16_t *p_len = 		p_data->p_val_len;
	uint16_t  offset =		p_data->offset;

	int i = 0;
	int len_to_copy;

    wiced_bt_gatt_status_t res = WICED_BT_GATT_INVALID_HANDLE;

    // Check for a matching handle entry
    for (i = 0; i < app_gatt_db_ext_attr_tbl_size; i++)
    {
    	// Search for a matching handle in the external lookup table
    	if (app_gatt_db_ext_attr_tbl[i].handle == attr_handle)
        {
            /* Start by assuming we will copy entire value */
    		len_to_copy = app_gatt_db_ext_attr_tbl[i].cur_len;

    		/* Offset is beyond the end of the actual data length, nothing to do*/
    		if ( offset >= len_to_copy)
    		{
    			return WICED_BT_GATT_INVALID_OFFSET;
    		}

    		/* Only need to copy from offset to the end */
    		len_to_copy = len_to_copy - offset;

    		/* Determine if there is enough space to copy the entire value.
    		 * If not, only copy as much as will fit. */
            if (len_to_copy > *p_len)
            {
            	len_to_copy = *p_len;
            }

			/* Tell the stack how much will be copied to the buffer and then do the copy */
			*p_len = len_to_copy;
			memcpy(p_val, app_gatt_db_ext_attr_tbl[i].p_data + offset, len_to_copy);
			res = WICED_BT_GATT_SUCCESS;

            // Add code for any action required when this attribute is read
            switch ( attr_handle )
            {
				case HDLC_MYSVC_LED_VALUE:
					WICED_BT_TRACE( "LED is %s\r\n", app_mysvc_led[0] ? "ON" : "OFF" );
					break;
            }
			break; /* break out of for loop once matching handle is found */
       }
    }
    return res;
}


/*******************************************************************************
* Function Name: app_gatt_set_value(
*					wiced_bt_gatt_write_t *p_data )
********************************************************************************/
static wiced_bt_gatt_status_t	app_gatt_set_value( wiced_bt_gatt_write_t *p_data )
{
	uint16_t attr_handle = 	p_data->handle;
	uint8_t  *p_val = 		p_data->p_val;
	uint16_t len = 			p_data->val_len;

	int i = 0;
    wiced_bool_t validLen = WICED_FALSE;

    wiced_bt_gatt_status_t res = WICED_BT_GATT_INVALID_HANDLE;

    // Check for a matching handle entry and find is max available size
    for (i = 0; i < app_gatt_db_ext_attr_tbl_size; i++)
    {
        if (app_gatt_db_ext_attr_tbl[i].handle == attr_handle)
        {
            // Detected a matching handle in external lookup table
            // Verify that size constraints have been met
            validLen = (app_gatt_db_ext_attr_tbl[i].max_len >= len);
            if (validLen)
            {
                // Value fits within the supplied buffer; copy over the value
                app_gatt_db_ext_attr_tbl[i].cur_len = len;
                memcpy(app_gatt_db_ext_attr_tbl[i].p_data, p_val, len);
                res = WICED_BT_GATT_SUCCESS;

                // Add code for any action required when this attribute is written
                // For example you may need to write the value into NVRAM if it needs to be persistent
                switch ( attr_handle )
                {
                	case HDLC_MYSVC_LED_VALUE:
						wiced_hal_gpio_set_pin_output(LED2, !(app_mysvc_led[0]) );
						WICED_BT_TRACE( "Turn the LED %s\r\n", app_mysvc_led[0] ? "ON" : "OFF" );
						break;
                	case HDLD_MYSVC_COUNTER_CLIENT_CHAR_CONFIG:
                		WICED_BT_TRACE( "Setting notify (0x%02x, 0x%02x)\r\n", p_val[0], p_val[1] );
                		// Simpan konfigurasi CCCD yang ditulis client agar status langganan pulih setelah reconnect/restart.
                		bondinfo.cccd[0] = p_val[0];
                		bondinfo.cccd[1] = p_val[1];

                		/* Tulis ulang record bond ke NVRAM dengan nilai CCCD terbaru. */
                		wiced_result_t temp_result;
                		wiced_hal_write_nvram( VSID_BONDINFO, sizeof(bondinfo), (uint8_t*)&(bondinfo), &temp_result );
                		WICED_BT_TRACE( "\t[STORE] CCCD (%02X %02X) ke NVRAM VSID 0x%X, result %d\r\n",
                				bondinfo.cccd[0], bondinfo.cccd[1], VSID_BONDINFO, temp_result );

                		break;
                }
            }
            else
            {
                // Value to write does not meet size constraints
                res = WICED_BT_GATT_INVALID_ATTR_LEN;
            }
            break; /* break out of for loop once matching handle is found */
        }
    }

    return res;
}


/*******************************************************************************
* Function Name: void app_set_advertisement_data( void )
********************************************************************************/
void app_set_advertisement_data( void )
{
    wiced_bt_ble_advert_elem_t adv_elem[2] = { 0 };
    uint8_t adv_flag = BTM_BLE_GENERAL_DISCOVERABLE_FLAG | BTM_BLE_BREDR_NOT_SUPPORTED;
    uint8_t num_elem = 0;

    /* Advertisement Element for Flags */
    adv_elem[num_elem].advert_type = BTM_BLE_ADVERT_TYPE_FLAG;
    adv_elem[num_elem].len = sizeof( uint8_t );
    adv_elem[num_elem].p_data = &adv_flag;
    num_elem++;

    /* Advertisement Element for Name */
    adv_elem[num_elem].advert_type = BTM_BLE_ADVERT_TYPE_NAME_COMPLETE;
    adv_elem[num_elem].len = app_gap_device_name_len;
    adv_elem[num_elem].p_data = app_gap_device_name;
    num_elem++;

    /* Set Raw Advertisement Data */
    wiced_bt_ble_set_raw_advertisement_data( num_elem, adv_elem );
}


/*******************************************************************************
* Function Name: void button_cback( void *data, uint8_t port_pin )
********************************************************************************/
void button_cback( void *data, uint8_t port_pin )
{
    app_mysvc_counter[0]++;

    if( connection_id )
    {
	if( app_mysvc_counter_client_char_config[0]
	& GATT_CLIENT_CONFIG_NOTIFICATION )
		{
			WICED_BT_TRACE( "Sending counter change notification (%d)\r\n",
						app_mysvc_counter[0] );
    	    wiced_bt_gatt_send_notification(
						connection_id,
						HDLC_MYSVC_COUNTER_VALUE,
						app_mysvc_counter_len,
						app_mysvc_counter );
		}
    }

    /* Clear the GPIO interrupt */
    wiced_hal_gpio_clear_pin_interrupt_status( USER_BUTTON1 );
}


/*******************************************************************************
* Function Name: void rx_cback( void *data )
********************************************************************************/
void rx_cback( void *data )
{
	uint8_t readbyte;
    wiced_result_t                  result;
    wiced_bt_device_link_keys_t     keys;

    /* Baca satu byte dari PUART dan bersihkan interrupt agar byte berikutnya dapat diterima. */
    wiced_hal_puart_read( &readbyte );
    wiced_hal_puart_reset_puart_interrupt();

    /* Perintah 'e' menghapus bond; hanya boleh dilakukan saat tidak ada koneksi aktif. */
    switch (readbyte)
    {
		case 'e':
			if(connection_id == 0) /* Only allow when device is not connected */
			{
				/* Put into bonding mode  */
				bond_mode = BONDING;

				/* Hapus peer dari daftar pasangan stack dan database resolusi alamat. */
				wiced_bt_dev_delete_bonded_device(bondinfo.link_keys.bd_addr);
				WICED_BT_TRACE( "Remove host %B from bonded device list \r\n", bondinfo.link_keys.bd_addr );

				/* Remove device from address resolution database */
				wiced_bt_dev_remove_device_from_address_resolution_db ( &bondinfo.link_keys );
				WICED_BT_TRACE( "Removed device from address resolution database\r\n");

				/* Bersihkan salinan data di RAM dan hapus record bond dari NVRAM. */
				memset( &bondinfo, 0, sizeof(bondinfo) );

				wiced_hal_delete_nvram(VSID_BONDINFO, &result);

				if(wiced_bt_ble_get_current_advert_mode() == BTM_BLE_ADVERT_OFF)
				{
					// Jika sedang tidak advertising, mulai lagi agar perangkat bisa dipasangkan ulang.
					wiced_bt_start_advertisements( BTM_BLE_ADVERT_UNDIRECTED_HIGH, 0, NULL );
				}
				else
				{
					// Jika advertising sudah berjalan, ubah pola LED ke indikator mode BONDING.
					wiced_hal_pwm_change_values( PWM0, LED_TOGGLE_BONDING, PWM_INIT_BONDING );
				}
			}
			else
			{
				WICED_BT_TRACE( "Bonding information can only be deleted when disconnected\r\n");
			}
			break;

		default:
			WICED_BT_TRACE( "Invalid Input\r\n");
			break;
	}
}

/*******************************************************************************
* Function Name: void print_array( void* to_print, uint16_t len )
********************************************************************************
* Summary:
*   This is a utility function that prints the specified number of values from memory
*
* Parameters:
*   void* to_print            	: Pointer to the location to print
*   uint16_t					: Number of bytes to print
*
* Return:
*  void
*
********************************************************************************/
static void print_array(void * to_print, uint16_t len)
{
	uint16_t counter;

	// Cetak isi buffer dalam format heksadesimal untuk membantu memeriksa data kunci/CCCD.
	for( counter = 0; counter<len;counter++ )
	{
	   if( counter % 16 == 0 )
	   {
		   WICED_BT_TRACE( "\r\n" );
	   }
	   WICED_BT_TRACE( "%02X ", *((uint8_t *)(to_print + counter)) );
	}
	WICED_BT_TRACE( "\r\n" );

}

/* Cetak label diikuti data hex dalam satu baris */
static void print_hex(const char *label, const uint8_t *data, uint16_t len)
{
	uint16_t i;

	WICED_BT_TRACE( "%s: ", label );
	for( i = 0; i < len; i++ )
	{
		WICED_BT_TRACE( "%02X ", data[i] );
	}
	WICED_BT_TRACE( "\r\n" );
}

static const char* addr_type_name(uint8_t type)
{
	switch( type )
	{
		case 0:  return "Public";
		case 1:  return "Random";
		case 2:  return "Public Identity (resolved)";
		case 3:  return "Random Identity (resolved)";
		default: return "Unknown";
	}
}

/* Cetak isi kunci bonding peer per field, bukan hanya dump mentah */
static void print_bond_keys(const char *title, wiced_bt_device_link_keys_t *p_keys)
{
	wiced_bt_ble_keys_t *p_le = &p_keys->key_data.le_keys;

	WICED_BT_TRACE( "------ %s ------\r\n", title );
	WICED_BT_TRACE( "  Peer identity addr : %B (%s)\r\n", p_keys->bd_addr, addr_type_name(p_keys->key_data.ble_addr_type) );
	WICED_BT_TRACE( "  Key mask           : 0x%02X (PENC=0x%02X PID=0x%02X LENC=0x%02X LID=0x%02X)\r\n",
			p_keys->key_data.le_keys_available_mask,
			BTM_LE_KEY_PENC, BTM_LE_KEY_PID, BTM_LE_KEY_LENC, BTM_LE_KEY_LID );
	print_hex( "  Peer IRK          ", p_le->irk, sizeof(p_le->irk) );
#if SMP_INCLUDED == TRUE && SMP_LE_SC_INCLUDED == TRUE
	print_hex( "  Peer LTK          ", p_le->pltk, sizeof(p_le->pltk) );
	print_hex( "  Local LTK         ", p_le->lltk, sizeof(p_le->lltk) );
#else
	print_hex( "  LTK               ", p_le->ltk, sizeof(p_le->ltk) );
#endif
	WICED_BT_TRACE( "  Key size           : %d byte, sec_level: %d\r\n", p_le->key_size, p_le->sec_level );
	WICED_BT_TRACE( "-----------------------------------------\r\n" );
}
