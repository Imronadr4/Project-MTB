/*******************************************************************************
 * File Name: cycfg_pins.h
 *
 * Description:
 * Pin configuration
 * This file was automatically generated and should not be modified.
 * 20819A1 CSP 4.8.0.5022
 * Configurator Backend 3.90.0
 *
 *******************************************************************************
 * Copyright 2026, Infineon Technologies AG, or an affiliate of Infineon
 * Technologies AG. All rights reserved.
 * SPDX-License-Identifier: Apache-2.0
 *
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *     http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 ******************************************************************************/

#if !defined(CYCFG_PINS_H)
#define CYCFG_PINS_H

#include "cycfg_notices.h"
#include "wiced_platform.h"
#include "cycfg_routing.h"

#if defined(__cplusplus)
extern "C" {
#endif /* defined(__cplusplus) */

#define bluetooth_0_ENABLED 1U
#define ioss_0_ENABLED 1U
#define WICED_PIN_IS_LHL_IO_TYPE(idx) (idx < WICED_GPIO_00)
#define WICED_PIN_IS_BT_IO_TYPE(idx) ((idx >= WICED_GPIO_00) && (idx < WICED_GPIO_14))
#define WICED_GET_PIN_FOR_LED(idx) (*(platform_led[(idx)].gpio))
#define WICED_GET_PIN_FOR_BUTTON(idx) (*(platform_button[(idx)].gpio))
#define WICED_GET_PIN_FOR_IO(idx) (*(platform_gpio[(idx)].gpio))
#define CYBSP_D2_ENABLED 1U
#define SW3_ENABLED CYBSP_D2_ENABLED
#define USER_BUTTON1_ENABLED CYBSP_D2_ENABLED
#define CYBSP_D2 WICED_P00
#define SW3 CYBSP_D2
#define USER_BUTTON1 CYBSP_D2
#define CYBSP_RST_ENABLED 1U
#define CYBSP_D3_ENABLED CYBSP_RST_ENABLED
#define CYBSP_RST WICED_P01
#define CYBSP_D3 CYBSP_RST
#define LED2_ENABLED 1U
#define LED2 WICED_P28
#define LED1_ENABLED 1U
#define CYBSP_A3_ENABLED LED1_ENABLED
#define LED1 WICED_P29
#define CYBSP_A3 LED1
#define CYBSP_D1_ENABLED 1U
#define PUART_TX_ENABLED CYBSP_D1_ENABLED
#define CYBSP_D1 WICED_P32
#define PUART_TX CYBSP_D1
#define CYBSP_D0_ENABLED 1U
#define PUART_RX_ENABLED CYBSP_D0_ENABLED
#define CYBSP_D0 WICED_P37
#define PUART_RX CYBSP_D0
#define uart_1_ENABLED 1U

extern const wiced_platform_gpio_t platform_gpio_pins[];
extern const size_t platform_gpio_pin_count;
extern const wiced_platform_led_config_t platform_led[];
extern const size_t led_count;
extern const wiced_platform_button_config_t platform_button[];
extern const size_t button_count;
extern const wiced_platform_gpio_config_t platform_gpio[];
extern const size_t gpio_count;

#if defined(__cplusplus)
}
#endif /* defined(__cplusplus) */

#endif /* CYCFG_PINS_H */
