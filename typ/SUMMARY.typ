#import "../config.typ": *

#let tree = (
  "index": (
    content: include "index.typ",
    title: [Introduction],
    pagetitle: "Learn Embedded Rust with ESP32 IoT Projects | impl Rust for ESP32",
    sub: (
      "esp32-intro/esp32-family": (
        content: include "esp32-intro/esp32-family.typ",
        title: [ESP32 Family],
        pagetitle: "ESP32 Variants Guide for Beginners: SoC, Module, and DevKit Explained",
      ),
      "esp32-intro/pinout": (
        content: include "esp32-intro/pinout.typ",
        title: [Pinout Diagram],
        pagetitle: "ESP32 DevKit V1 Pinout Diagram Explained for Beginners",
      ),
      "dev-env": (
        content: include "dev-env.typ",
        title: [Dev Environment],
        pagetitle: "How to Set Up Development Environment for Embedded Rust with ESP32",
      ),
      "quick-start": (
        content: include "quick-start.typ",
        title: [Quick Start],
        pagetitle: "ESP32 Rust Quick Start: Blink LED with Embedded Rust",

      ),
      "abstraction-layers": (
        content: include "abstraction-layers.typ",
        title: [Abstraction Layers],
      ),
      "faq": (
        content: include "faq.typ",
        title: [FAQ],
      ),
      "help": (
        content: include "help.typ",
        title: [Help & Troubleshooting],
      ),
    ),
  ),
  "std-to-no-std/index": (
    content: include "std-to-no-std/index.typ",
    title: [From std to no\_std],
    sub: (
      "std-to-no-std/cross-compilation/index": (
        content: include "std-to-no-std/cross-compilation/index.typ",
        title: [Cross Compilation],
        sub: (
          "std-to-no-std/cross-compilation/embedded": (
            content: include "std-to-no-std/cross-compilation/embedded.typ",
            title: [For Microcontroller],
          ),
          "std-to-no-std/cross-compilation/toolchain": (
            content: include "std-to-no-std/cross-compilation/toolchain.typ",
            title: [Toolchain],
          ),
        ),
      ),
      "std-to-no-std/no-std": (
        content: include "std-to-no-std/no-std.typ",
        title: [no\_std],
      ),
      "std-to-no-std/panic-handler": (
        content: include "std-to-no-std/panic-handler.typ",
        title: [Panic Handler],
      ),
      "std-to-no-std/no-main": (
        content: include "std-to-no-std/no-main.typ",
        title: [no\_main],
      ),
      "std-to-no-std/peripherals": (
        content: include "std-to-no-std/peripherals.typ",
        title: [Peripherals],
      ),
      "std-to-no-std/init-esp-hal": (
        content: include "std-to-no-std/init-esp-hal.typ",
        title: [Init ESP HAL],
      ),
      "std-to-no-std/led": (
        content: include "std-to-no-std/led.typ",
        title: [LED],
      ),
      "std-to-no-std/linker-script": (
        content: include "std-to-no-std/linker-script.typ",
        title: [Linker Script],
      ),
      "std-to-no-std/esp-idf-app-descriptor": (
        content: include "std-to-no-std/esp-idf-app-descriptor.typ",
        title: [App Descriptor],
      ),
      "std-to-no-std/flash": (
        content: include "std-to-no-std/flash.typ",
        title: [Flash],
      ),
    ),
  ),
  "core-concepts/pwm/index": (
    content: include "core-concepts/pwm/index.typ",
    title: [PWM],
    sub: (
      "core-concepts/pwm/pwm-in-depth": (
        content: include "core-concepts/pwm/pwm-in-depth.typ",
        title: [PWM in Depth],
      ),
      "core-concepts/pwm/led-pwm-controller": (
        content: include "core-concepts/pwm/led-pwm-controller.typ",
        title: [LED PWM Controller],
      ),
      "core-concepts/pwm/mcpwm": (
        content: include "core-concepts/pwm/mcpwm.typ",
        title: [MCPWM in ESP32],
      ),
    ),
  ),
  /*"buttons/index": (
    content: include "buttons/index.typ",
    title: [Buttons],
  ),*/
  "led/index": (
    content: include "led/index.typ",
    title: [Fading LED],
    sub: (
      "led/code": (
        content: include "led/code.typ",
        title: [Code],
      ),
      "led/external-led": (
        content: include "led/external-led.typ",
        title: [External LED],
      ),
    ),
  ),
  "embassy/index": (
    content: include "embassy/index.typ",
    title: [ESP RTOS (Embassy)],
    sub: (
      "embassy/blinky-with-embassy": (
        content: include "embassy/blinky-with-embassy.typ",
        title: [Blinky with Embassy],
      ),
      /*"embassy/blocking-to-async/index": (
        content: include "embassy/blocking-to-async/index.typ",
        title: [Blocking to Async],
      ),*/
    ),
  ),
  "buzzer/index": (
    content: include "buzzer/index.typ",
    title: [Buzzer],
    sub: (
      "buzzer/circuit": (
        content: include "buzzer/circuit.typ",
        title: [Circuit],
      ),
      "buzzer/active-beep": (
        content: include "buzzer/active-beep.typ",
        title: [Active Beep],
      ),
      "buzzer/play-songs/index": (
        content: include "buzzer/play-songs/index.typ",
        title: [Play Songs],
        sub: (
          "buzzer/play-songs/music-theory": (
            content: include "buzzer/play-songs/music-theory.typ",
            title: [Music notes],
          ),
          "buzzer/play-songs/music-module": (
            content: include "buzzer/play-songs/music-module.typ",
            title: [Music module],
          ),
          "buzzer/play-songs/song-module": (
            content: include "buzzer/play-songs/song-module.typ",
            title: [Song module],
          ),
          "buzzer/play-songs/code": (
            content: include "buzzer/play-songs/code.typ",
            title: [Code],
          ),
        ),
      ),
    ),
  ),
  "core-concepts/voltage-divider": (
    content: include "core-concepts/voltage-divider.typ",
    title: [Voltage Divider],
  ),
  "ultrasonic/index": (
    content: include "ultrasonic/index.typ",
    title: [Ultrasonic],
    sub: (
      "ultrasonic/how-it-works": (
        content: include "ultrasonic/how-it-works.typ",
        title: [How it works?],
      ),
      "ultrasonic/circuit": (
        content: include "ultrasonic/circuit.typ",
        title: [Circuit],
      ),
      "ultrasonic/code": (
        content: include "ultrasonic/code.typ",
        title: [Code],
      ),
      "ultrasonic/using-buzzer": (
        content: include "ultrasonic/using-buzzer.typ",
        title: [Using Buzzer],
      ),
    ),
  ),
  "pir-sensor/index": (
    content: include "pir-sensor/index.typ",
    title: [PIR Sensor],
    sub: (
      "pir-sensor/settings": (
        content: include "pir-sensor/settings.typ",
        title: [Adjustments],
      ),
      "pir-sensor/circuit": (
        content: include "pir-sensor/circuit.typ",
        title: [Circuit],
      ),
      "pir-sensor/code": (
        content: include "pir-sensor/code.typ",
        title: [Motion Detection],
      ),
      "pir-sensor/burglar-alarm": (
        content: include "pir-sensor/burglar-alarm.typ",
        title: [Burglar Alarm],
      ),
    ),
  ),
  "servo/index": (
    content: include "servo/index.typ",
    title: [Servo Motor],
    sub: (
      "servo/pwm": (
        content: include "servo/pwm.typ",
        title: [PWM and Servo Position],
      ),
      "servo/circuit": (
        content: include "servo/circuit.typ",
        title: [Circuit],
      ),
      "servo/ledc": (
        content: include "servo/ledc.typ",
        title: [LEDC PWM],
      ),
      "servo/code": (
        content: include "servo/code.typ",
        title: [Code],
      ),
      "servo/mcpwm": (
        content: include "servo/mcpwm.typ",
        title: [Servo With MCPWM],
      ),
    ),
  ),
  "core-concepts/adc/index": (
    content: include "core-concepts/adc/index.typ",
    title: [ADC],
    sub: (
      "core-concepts/adc/adc-in-esp32": (
        content: include "core-concepts/adc/adc-in-esp32.typ",
        title: [ADC in ESP32],
      ),
    ),
  ),
  "ldr/index": (
    content: include "ldr/index.typ",
    title: [LDR],
    sub: (
      "ldr/how-it-works": (
        content: include "ldr/how-it-works.typ",
        title: [How it works?],
      ),
      "ldr/led/index": (
        content: include "ldr/led/index.typ",
        title: [LDR With LED],
        sub: (
          "ldr/led/code": (
            content: include "ldr/led/code.typ",
            title: [Code],
          ),
        ),
      ),
    ),
  ),
  "wifi/index": (
    content: include "wifi/index.typ",
    title: [Wi-Fi],
    sub: (
      "wifi/sta-mode-access-website": (
        content: include "wifi/sta-mode-access-website.typ",
        title: [Station Mode],
      ),
      "wifi/embassy/async-access-website": (
        content: include "wifi/embassy/async-access-website.typ",
        title: [Access Website (Embassy)],
        sub: (
          "wifi/embassy/connecting-wifi": (
            content: include "wifi/embassy/connecting-wifi.typ",
            title: [Connecting Wifi],
          ),
          "wifi/embassy/http-request": (
            content: include "wifi/embassy/http-request.typ",
            title: [HTTP Request],
          ),
        ),
      ),
      "wifi/web-server/index": (
        content: include "wifi/web-server/index.typ",
        title: [Webserver on ESP32],
        sub: (
          "wifi/web-server/wifi": (
            content: include "wifi/web-server/wifi.typ",
            title: [Wi-Fi module],
          ),
          "wifi/web-server/serve-website": (
            content: include "wifi/web-server/serve-website.typ",
            title: [Serve Webpage],
          ),
          "wifi/web-server/exposing-to-internet": (
            content: include "wifi/web-server/exposing-to-internet.typ",
            title: [Exposing to Internet],
          ),
        ),
      ),
      "wifi/static-ip": (
        content: include "wifi/static-ip.typ",
        title: [Static IP],
      ),
      "wifi/led/index": (
        content: include "wifi/led/index.typ",
        title: [Control LED],
        sub: (
          "wifi/led/webpage-control-led": (
            content: include "wifi/led/webpage-control-led.typ",
            title: [API and Webpage],
          ),
        ),
      ),
      "wifi/access-point/index": (
        content: include "wifi/access-point/index.typ",
        title: [Create Wi-Fi],
        sub: (
          "wifi/access-point/running": (
            content: include "wifi/access-point/running.typ",
            title: [How to Run?],
          ),
        ),
      ),
    ),
  ),
  "i2c/index": (
    content: include "i2c/index.typ",
    title: [I2C],
    sub: (
      "i2c/i2c-and-rust": (
        content: include "i2c/i2c-and-rust.typ",
        title: [I2C in Embedded Rust],
      ),
      "i2c/esp32-i2c": (
        content: include "i2c/esp32-i2c.typ",
        title: [ESP32 I2C],
      ),
    ),
  ),
  "oled/index": (
    content: include "oled/index.typ",
    title: [OLED Display],
    sub: (
      "oled/how-it-works": (
        content: include "oled/how-it-works.typ",
        title: [How it works?],
      ),
      "oled/circuit": (
        content: include "oled/circuit.typ",
        title: [Circuit],
      ),
      "oled/crates": (
        content: include "oled/crates.typ",
        title: [Crates],
      ),
      "oled/hello-rust/index": (
        content: include "oled/hello-rust/index.typ",
        title: [Hello, Rust!],
      ),
      "oled/draw-image/index": (
        content: include "oled/draw-image/index.typ",
        title: [Draw Image],
        sub: (
          "oled/draw-image/code": (
            content: include "oled/draw-image/code.typ",
            title: [Code],
          ),
          "oled/draw-image/multi-byte": (
            content: include "oled/draw-image/multi-byte.typ",
            title: [MultiByte],
          ),
          "oled/draw-image/multi-byte-code": (
            content: include "oled/draw-image/multi-byte-code.typ",
            title: [Code],
          ),
          "oled/draw-image/bitmap": (
            content: include "oled/draw-image/bitmap.typ",
            title: [BMP File],
          ),
        ),
      ),
    ),
  ),
  "thermistor/index": (
    content: include "thermistor/index.typ",
    title: [Thermistor],
    sub: (
      "thermistor/voltage-divider": (
        content: include "thermistor/voltage-divider.typ",
        title: [NTC and Voltage Divider],
      ),
      "thermistor/adc": (
        content: include "thermistor/adc.typ",
        title: [ADC],
        sub: (
          "thermistor/esp32-non-linear": (
            content: include "thermistor/esp32-non-linear.typ",
            title: [ESP32 ADC Accuracy],
          ),
        ),
      ),
      "thermistor/non-linear": (
        content: include "thermistor/non-linear.typ",
        title: [Non-Linear],
        sub: (
          "thermistor/b-equation": (
            content: include "thermistor/b-equation.typ",
            title: [B Equation],
          ),
          "thermistor/steinhart": (
            content: include "thermistor/steinhart.typ",
            title: [Steinhart Equation],
          ),
        ),
      ),
      "thermistor/circuit": (
        content: include "thermistor/circuit.typ",
        title: [Circuit],
      ),
      "thermistor/print-adc": (
        content: include "thermistor/print-adc.typ",
        title: [Print ADC],
      ),
      "thermistor/oled/index": (
        content: include "thermistor/oled/index.typ",
        title: [Temperature on OLED],
        sub: (
          "thermistor/oled/code": (
            content: include "thermistor/oled/code.typ",
            title: [Code],
          ),
        ),
      ),
       //# TODO: Temperature on WebServer
    ),
  ),
  "spi/index": (
    content: include "spi/index.typ",
    title: [SPI],
    sub: (
      "spi/spi-and-rust": (
        content: include "spi/spi-and-rust.typ",
        title: [SPI in Rust Ecosystem],
      ),
      "spi/esp32-spi": (
        content: include "spi/esp32-spi.typ",
        title: [ESP32 SPI],
      ),
    ),
  ),
  "sdcard/index": (
    content: include "sdcard/index.typ",
    title: [SD Card (MMC/SDC)],
    sub: (
      "sdcard/circuit": (
        content: include "sdcard/circuit.typ",
        title: [Circuit],
      ),
      "sdcard/read-sdcard": (
        content: include "sdcard/read-sdcard.typ",
        title: [Read From SD Card],
      ),
      "sdcard/write-sdcard": (
        content: include "sdcard/write-sdcard.typ",
        title: [Write To SD Card],
      ),
    ),
  ),
  "rfid/index": (
    content: include "rfid/index.typ",
    title: [RFID (RC522)],
    sub: (
      "rfid/rc522": (
        content: include "rfid/rc522.typ",
        title: [Hardware],
      ),
      "rfid/mifare": (
        content: include "rfid/mifare.typ",
        title: [MIFARE],
      ),
      "rfid/flow": (
        content: include "rfid/flow.typ",
        title: [Flow],
      ),
      "rfid/circuit": (
        content: include "rfid/circuit.typ",
        title: [Circuit],
      ),
      "rfid/read-uid": (
        content: include "rfid/read-uid.typ",
        title: [Read UID],
      ),
      "rfid/read-data": (
        content: include "rfid/read-data.typ",
        title: [Read Data],
        sub: (
          "rfid/dump-memory": (
            content: include "rfid/dump-memory.typ",
            title: [Dump Memory],
          ),
        ),
      ),
      "rfid/access-bits": (
        content: include "rfid/access-bits.typ",
        title: [Access control],
        sub: (
          "rfid/access-bits-calculator": (
            content: include "rfid/access-bits-calculator.typ",
            title: [AccessBits Calc],
          ),
        ),
      ),
      "rfid/write-data": (
        content: include "rfid/write-data.typ",
        title: [Write Data],
        sub: (
          "rfid/change-auth-key": (
            content: include "rfid/change-auth-key.typ",
            title: [Change Auth Key],
          ),
        ),
      ),
      "rfid/project-ideas": (
        content: include "rfid/project-ideas.typ",
        title: [Project Ideas],
      ),
    ),
  ),
  "joystick/index": (
    content: include "joystick/index.typ",
    title: [Joystick],
    sub: (
      "joystick/movement-and-12-bit-adc-value": (
        content: include "joystick/movement-and-12-bit-adc-value.typ",
        title: [Movement and ADC],
      ),
      "joystick/pin-layout": (
        content: include "joystick/pin-layout.typ",
        title: [Pin layout],
      ),
      "joystick/circuit": (
        content: include "joystick/circuit.typ",
        title: [Circuit],
      ),
      "joystick/print-adc-values": (
        content: include "joystick/print-adc-values.typ",
        title: [Print ADC Values],
      ),
    ),
  ),
  "bluetooth/index": (
    content: include "bluetooth/index.typ",
    title: [Bluetooth],
    sub: (
      "bluetooth/ble/index": (
        content: include "bluetooth/ble/index.typ",
        title: [BLE],
      ),
      "bluetooth/ble/gap": (
        content: include "bluetooth/ble/gap.typ",
        title: [GAP],
      ),
      "bluetooth/ble/gatt": (
        content: include "bluetooth/ble/gatt.typ",
        title: [GATT],
      ),
      "bluetooth/trouble/index": (
        content: include "bluetooth/trouble/index.typ",
        title: [Hello TrouBLE],
        sub: (
          "bluetooth/trouble/ble-module": (
            content: include "bluetooth/trouble/ble-module.typ",
            title: [BLE Module],
          ),
          "bluetooth/trouble/running-ble-stack": (
            content: include "bluetooth/trouble/running-ble-stack.typ",
            title: [Run BLE Stack],
          ),
          "bluetooth/trouble/advertise": (
            content: include "bluetooth/trouble/advertise.typ",
            title: [Advertise],
          ),
          "bluetooth/trouble/gatt-events": (
            content: include "bluetooth/trouble/gatt-events.typ",
            title: [GATT Events],
          ),
          "bluetooth/trouble/notifier": (
            content: include "bluetooth/trouble/notifier.typ",
            title: [Notifier],
          ),
          "bluetooth/trouble/connect": (
            content: include "bluetooth/trouble/connect.typ",
            title: [Mobile Client],
          ),
        ),
      ),
    ),
  ),
  "lcd/index": (
    content: include "lcd/index.typ",
    title: [LCD],
    sub: (
      "lcd/how-it-works": (
        content: include "lcd/how-it-works.typ",
        title: [How it works?],
      ),
      "lcd/pin-layout": (
        content: include "lcd/pin-layout.typ",
        title: [Pin Layout],
      ),
      "lcd/circuit": (
        content: include "lcd/circuit.typ",
        title: [Circuit],
      ),
      "lcd/hello-rust": (
        content: include "lcd/hello-rust.typ",
        title: [Hello, Rust!],
      ),
      "lcd/supported-characters": (
        content: include "lcd/supported-characters.typ",
        title: [Supported Characters],
      ),
      "lcd/custom-chars": (
        content: include "lcd/custom-chars.typ",
        title: [Custom Characters],
        sub: (
          "lcd/lcd-custom-char-generator": (
            content: include "lcd/lcd-custom-char-generator.typ",
            title: [Generator],
          ),
          "lcd/display-custom-chars": (
            content: include "lcd/display-custom-chars.typ",
            title: [Display on LCD],
          ),
          "lcd/multi-custom-gen": (
            content: include "lcd/multi-custom-gen.typ",
            title: [Multi Generator],
          ),
          "lcd/multi-custom-character": (
            content: include "lcd/multi-custom-character.typ",
            title: [Multi Custom],
          ),
          "lcd/custom-symbols-index": (
            content: include "lcd/custom-symbols-index.typ",
            title: [Symbols Index],
          ),
        ),
      ),
    ),
  ),
  "e-ink/index": (
    content: include "e-ink/index.typ",
    title: [e-Ink (e-Paper)],
    sub: (
      "e-ink/how-it-works": (
        content: include "e-ink/how-it-works.typ",
        title: [How it works?],
      ),
      "e-ink/circuit": (
        content: include "e-ink/circuit.typ",
        title: [Circuit],
      ),
      "e-ink/draw-text": (
        content: include "e-ink/draw-text.typ",
        title: [Draw Text],
      ),
      "e-ink/draw-image": (
        content: include "e-ink/draw-image.typ",
        title: [Draw Image],
      ),
      "e-ink/weather-station/index": (
        content: include "e-ink/weather-station/index.typ",
        title: [Weather Station],
        sub: (
          "e-ink/weather-station/icons": (
            content: include "e-ink/weather-station/icons.typ",
            title: [icons],
          ),
          "e-ink/weather-station/wifi": (
            content: include "e-ink/weather-station/wifi.typ",
            title: [Wi-Fi],
          ),
          "e-ink/weather-station/weather-api": (
            content: include "e-ink/weather-station/weather-api.typ",
            title: [API],
          ),
          "e-ink/weather-station/dashboard": (
            content: include "e-ink/weather-station/dashboard.typ",
            title: [Dashboard],
          ),
          "e-ink/weather-station/main": (
            content: include "e-ink/weather-station/main.typ",
            title: [Fun],
          ),
        ),
      ),
    ),
  ),
  "tft-display/index": (
    content: include "tft-display/index.typ",
    title: [TFT Display],
    sub: (
      "tft-display/circuit": (
        content: include "tft-display/circuit.typ",
        title: [Circuit],
      ),
      "tft-display/draw-text": (
        content: include "tft-display/draw-text.typ",
        title: [Write Text],
      ),
      "tft-display/draw-image": (
        content: include "tft-display/draw-image.typ",
        title: [Draw Image],
      ),
    ),
  ),
  "ratatui/index": (
    content: include "ratatui/index.typ",
    title: [Ratatui],
    sub: (
      "ratatui/hello-rust/mousefood": (
        content: include "ratatui/hello-rust/mousefood.typ",
        title: [Hello Rat],
      ),
      "ratatui/hello-rust/using-mipidsi": (
        content: include "ratatui/hello-rust/using-mipidsi.typ",
        title: [Using `mipidsi`],
      ),
    ),
  ),
  "projects": (
    content: include "projects.typ",
    title: [Projects],
  ),
)
