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
        pagetitle: "Embedded Rust Abstraction Layers Explained: BSP, HAL, and PAC",
      ),
      "faq": (
        content: include "faq.typ",
        title: [FAQ],
        pagetitle: "Embedded Rust ESP32 FAQ: Toolchain, Boards, and Errors",
      ),
      "help": (
        content: include "help.typ",
        title: [Help & Troubleshooting],
        pagetitle: "Troubleshooting ESP32 Embedded Rust Development",
      ),
    ),
  ),
  "std-to-no-std/index": (
    content: include "std-to-no-std/index.typ",
    title: [From std to no_std],
    pagetitle: "Building a no_std ESP32 Rust Project from Scratch",
    sub: (
      "std-to-no-std/cross-compilation/index": (
        content: include "std-to-no-std/cross-compilation/index.typ",
        title: [Cross Compilation],
        pagetitle: "Understanding Rust Cross Compilation and Target Triples",
        sub: (
          "std-to-no-std/cross-compilation/embedded": (
            content: include "std-to-no-std/cross-compilation/embedded.typ",
            title: [For Microcontroller],
            pagetitle: "Bare Metal Rust on ESP32: no_std and Target Configuration",
          ),
          "std-to-no-std/cross-compilation/toolchain": (
            content: include "std-to-no-std/cross-compilation/toolchain.typ",
            title: [Toolchain],
            pagetitle: "How to Configure Rust Toolchains for ESP32 Embedded Development",
          ),
        ),
      ),
      "std-to-no-std/no-std": (
        content: include "std-to-no-std/no-std.typ",
        title: [no_std],
        pagetitle: "Rust no_std Tutorial for ESP32 and Embedded Systems",
      ),
      "std-to-no-std/panic-handler": (
        content: include "std-to-no-std/panic-handler.typ",
        title: [Panic Handler],
        pagetitle: "Understanding Panic Handlers and panic_halt in Embedded Rust",
      ),
      "std-to-no-std/no-main": (
        content: include "std-to-no-std/no-main.typ",
        title: [no_main],
        pagetitle: "How no_main Works in no_std Rust for ESP32",
      ),
      "std-to-no-std/peripherals": (
        content: include "std-to-no-std/peripherals.typ",
        title: [Peripherals],
        pagetitle: "What Are Microcontroller Peripherals? | impl Rust for ESP32 Book",
      ),
      "std-to-no-std/init-esp-hal": (
        content: include "std-to-no-std/init-esp-hal.typ",
        title: [Init ESP HAL],
        pagetitle: "Initializing esp-hal and Peripherals in Embedded Rust",
      ),
      "std-to-no-std/led": (
        content: include "std-to-no-std/led.typ",
        title: [LED],
        pagetitle: "Controlling an ESP32 LED with Rust and esp-hal",
      ),
      "std-to-no-std/linker-script": (
        content: include "std-to-no-std/linker-script.typ",
        title: [Linker Script],
        pagetitle: "Learn How Linker Scripts Work in ESP32 Embedded Rust",
      ),
      "std-to-no-std/esp-idf-app-descriptor": (
        content: include "std-to-no-std/esp-idf-app-descriptor.typ",
        title: [App Descriptor],
        pagetitle: "Understanding ESP32 Bootloaders and App Descriptors in Rust",
      ),
      "std-to-no-std/flash": (
        content: include "std-to-no-std/flash.typ",
        title: [Flash],
        pagetitle: "How to Run Embedded Rust Programs on ESP32",
      ),
    ),
  ),
  "core-concepts/pwm/index": (
    content: include "core-concepts/pwm/index.typ",
    title: [PWM],
    pagetitle: "PWM Explained for Beginners with ESP32 and Embedded Rust",
    sub: (
      "core-concepts/pwm/pwm-in-depth": (
        content: include "core-concepts/pwm/pwm-in-depth.typ",
        title: [PWM in Depth],
        pagetitle: "Understanding PWM Timers and Duty Cycle in Embedded Systems",
      ),
      "core-concepts/pwm/led-pwm-controller": (
        content: include "core-concepts/pwm/led-pwm-controller.typ",
        title: [LED PWM Controller],
        pagetitle: "ESP32 LEDC PWM Controller Explained | impl Rust for ESP32 Book",
      ),
      "core-concepts/pwm/mcpwm": (
        content: include "core-concepts/pwm/mcpwm.typ",
        title: [MCPWM in ESP32],
        pagetitle: "ESP32 MCPWM Explained for Motor Control and PWM",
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
    pagetitle: "Learn ESP32 PWM LED Brightness Control with Embedded Rust",
    sub: (
      "led/code": (
        content: include "led/code.typ",
        title: [Code],
        pagetitle: "Writing Rust Code to Create an LED Fading Effect on ESP32",
      ),
      "led/external-led": (
        content: include "led/external-led.typ",
        title: [External LED],
        pagetitle: "ESP32 PWM LED Dimming with External LED in Embedded Rust",
      ),
    ),
  ),
  "embassy/index": (
    content: include "embassy/index.typ",
    title: [ESP RTOS (Embassy)],
    pagetitle: "Async Programming in Embedded Rust with Embassy",
    sub: (
      "embassy/blinky-with-embassy": (
        content: include "embassy/blinky-with-embassy.typ",
        title: [Blinky with Embassy],
        pagetitle: "Learn Async LED Blinking on ESP32 with Embassy | impl Rust for ESP32 Book",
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
    pagetitle: "Active vs Passive Buzzer Explained for ESP32 Projects",
    sub: (
      "buzzer/circuit": (
        content: include "buzzer/circuit.typ",
        title: [Circuit],
        pagetitle: "ESP32 Buzzer Wiring Tutorial for Beginners",
      ),
      "buzzer/active-beep": (
        content: include "buzzer/active-beep.typ",
        title: [Active Beep],
        pagetitle: "ESP32 Active Buzzer Beep Tutorial with Embedded Rust",
      ),
      "buzzer/play-songs/index": (
        content: include "buzzer/play-songs/index.typ",
        title: [Play Songs],
        pagetitle: "Playing Musical Notes on ESP32 Using PWM and Rust",
        sub: (
          "buzzer/play-songs/music-theory": (
            content: include "buzzer/play-songs/music-theory.typ",
            title: [Music notes],
            pagetitle: "Learn Music Notes, BPM, and Sheet Music Basics",
          ),
          "buzzer/play-songs/music-module": (
            content: include "buzzer/play-songs/music-module.typ",
            title: [Music module],
            pagetitle: "Music Module for ESP32 Buzzer Songs in Embedded Rust",
          ),
          "buzzer/play-songs/song-module": (
            content: include "buzzer/play-songs/song-module.typ",
            title: [Song module],
          ),
          "buzzer/play-songs/code": (
            content: include "buzzer/play-songs/code.typ",
            title: [Code],
            pagetitle: "ESP32 Buzzer Song Player Using PWM and Embedded Rust",
          ),
        ),
      ),
    ),
  ),
  "core-concepts/voltage-divider": (
    content: include "core-concepts/voltage-divider.typ",
    title: [Voltage Divider],
    pagetitle: "Voltage Divider Explained for Embedded Rust and ESP32 Projects",
  ),
  "ultrasonic/index": (
    content: include "ultrasonic/index.typ",
    title: [Ultrasonic],
    pagetitle: "HC-SR04 Ultrasonic Sensor Project with ESP32 and Embedded Rust",
    sub: (
      "ultrasonic/how-it-works": (
        content: include "ultrasonic/how-it-works.typ",
        title: [How it works?],
        pagetitle: "How HC-SR04 Ultrasonic Sensors Work | impl Rust for ESP32 Book",
      ),
      "ultrasonic/circuit": (
        content: include "ultrasonic/circuit.typ",
        title: [Circuit],
        pagetitle: "Learn HC-SR04 Wiring and Voltage Divider with ESP32",
      ),
      "ultrasonic/code": (
        content: include "ultrasonic/code.typ",
        title: [Code],
        pagetitle: "Writing Rust Code Use HC-SR04 Ultrasonic Sensor with ESP32",
      ),
      "ultrasonic/using-buzzer": (
        content: include "ultrasonic/using-buzzer.typ",
        title: [Using Buzzer],
        pagetitle: "Ultrasonic Sensor Object Detection Alarm Project with ESP32 and Rust",
      ),
    ),
  ),
  "pir-sensor/index": (
    content: include "pir-sensor/index.typ",
    title: [PIR Sensor],
    pagetitle: "Create PIR Motion Sensor Project with ESP32 and Rust",
    sub: (
      "pir-sensor/settings": (
        content: include "pir-sensor/settings.typ",
        title: [Adjustments],
        pagetitle: "Configuring HC-SR501 PIR Motion Sensor Detection Range and Output Timing",
      ),
      "pir-sensor/circuit": (
        content: include "pir-sensor/circuit.typ",
        title: [Circuit],
        pagetitle: "PIR Motion Sensor Pinout and Connection Guide for ESP32",
      ),
      "pir-sensor/code": (
        content: include "pir-sensor/code.typ",
        title: [Motion Detection],
        pagetitle: "Write Rust Code for Motion Detection Using a PIR Sensor and ESP32",
      ),
      "pir-sensor/burglar-alarm": (
        content: include "pir-sensor/burglar-alarm.typ",
        title: [Burglar Alarm],
        pagetitle: "Building a Simple Burglar Alarm with ESP32, PIR Sensor, and Rust",
      ),
    ),
  ),
  "servo/index": (
    content: include "servo/index.typ",
    title: [Servo Motor],
    pagetitle: "How Servo Motors Work: PWM, Pulse Width, and ESP32 Control",
    sub: (
      "servo/pwm": (
        content: include "servo/pwm.typ",
        title: [PWM and Servo Position],
        pagetitle: "Learn How PWM Controls Servo Motor Position | ESP32 Rust Book",
      ),
      "servo/circuit": (
        content: include "servo/circuit.typ",
        title: [Circuit],
        pagetitle: "Connecting an SG90 Servo Motor to ESP32 | Embedded Rust Book",
      ),
      "servo/ledc": (
        content: include "servo/ledc.typ",
        title: [LEDC PWM],
        pagetitle: "SG90 Servo Motor Control with LEDC PWM and Embedded Rust",
      ),
      "servo/code": (
        content: include "servo/code.typ",
        title: [Code],
        pagetitle: "Writing Rust code to smoothly rotate Servo motor with ESP32",
      ),
      "servo/mcpwm": (
        content: include "servo/mcpwm.typ",
        title: [Servo With MCPWM],
        pagetitle: "Servo Motor Control with ESP32 MCPWM and Embedded Rust",
      ),
    ),
  ),
  "core-concepts/adc/index": (
    content: include "core-concepts/adc/index.typ",
    title: [ADC],
    pagetitle: "ADC Explained for ESP32 | impl Rust for ESP32 Book",
    sub: (
      "core-concepts/adc/adc-in-esp32": (
        content: include "core-concepts/adc/adc-in-esp32.typ",
        title: [ADC in ESP32],
        pagetitle: "Analog to Digital Converter (ADC) in ESP32",
      ),
    ),
  ),
  "ldr/index": (
    content: include "ldr/index.typ",
    title: [LDR],
    pagetitle: "LDR Light Sensor with ESP32 and Embedded Rust Project",
    sub: (
      "ldr/how-it-works": (
        content: include "ldr/how-it-works.typ",
        title: [How it works?],
        pagetitle: "How LDR Works in a Voltage Divider Circuit",
      ),
      "ldr/led/index": (
        content: include "ldr/led/index.typ",
        title: [LDR With LED],
        pagetitle: "ESP32 LDR Light Sensor Project: Turn On LED in Darkness",
        sub: (
          "ldr/led/code": (
            content: include "ldr/led/code.typ",
            title: [Code],
            pagetitle: "ESP32 LDR Light Sensor Project with LED Control in Rust",
          ),
        ),
      ),
    ),
  ),
  "wifi/index": (
    content: include "wifi/index.typ",
    title: [Wi-Fi],
    pagetitle: "ESP32 Wi-Fi Programming with Embedded Rust",
    sub: (
      "wifi/sta-mode-access-website": (
        content: include "wifi/sta-mode-access-website.typ",
        title: [Station Mode],
        pagetitle: "How to Connect ESP32 to Wi-Fi and Access Websites in Rust",
      ),
      "wifi/embassy/async-access-website": (
        content: include "wifi/embassy/async-access-website.typ",
        title: [Access Website (Embassy)],
        pagetitle: "Async Wi-Fi HTTP Requests on ESP32 with Embassy and Rust",
        sub: (
          "wifi/embassy/connecting-wifi": (
            content: include "wifi/embassy/connecting-wifi.typ",
            title: [Connecting Wifi],
            pagetitle: "Learn Async Wi-Fi Networking with ESP32 and Embassy",
          ),
          "wifi/embassy/http-request": (
            content: include "wifi/embassy/http-request.typ",
            title: [HTTP Request],
            pagetitle: "Access Websites Asynchronously on ESP32 Using Embassy",
          ),
        ),
      ),
      "wifi/web-server/index": (
        content: include "wifi/web-server/index.typ",
        title: [Webserver on ESP32],
        pagetitle: "Run a Website on ESP32 Using Rust and Embassy",
        sub: (
          "wifi/web-server/wifi": (
            content: include "wifi/web-server/wifi.typ",
            title: [Wi-Fi module],
            pagetitle: "ESP32 Wi-Fi Connection Module with Embassy and Rust",
          ),
          "wifi/web-server/serve-website": (
            content: include "wifi/web-server/serve-website.typ",
            title: [Serve Webpage],
            pagetitle: "Serve HTML Pages from ESP32 Using Rust and picoserve",
          ),
          "wifi/web-server/exposing-to-internet": (
            content: include "wifi/web-server/exposing-to-internet.typ",
            title: [Exposing to Internet],
            pagetitle: "Learn How to Make an ESP32 Web Server Publicly Accessible | impl Rust",
          ),
        ),
      ),
      "wifi/static-ip": (
        content: include "wifi/static-ip.typ",
        title: [Static IP],
        pagetitle: "Configure a Static IP Address on ESP32 with Rust",
      ),
      "wifi/led/index": (
        content: include "wifi/led/index.typ",
        title: [Control LED],
        pagetitle: "Build a Wi-Fi Controlled LED Project with ESP32 and Rust",
        sub: (
          "wifi/led/webpage-control-led": (
            content: include "wifi/led/webpage-control-led.typ",
            title: [API and Webpage],
            pagetitle: "ESP32 Wi-Fi LED Control Through a Browser Using Rust",
          ),
        ),
      ),
      "wifi/access-point/index": (
        content: include "wifi/access-point/index.typ",
        title: [Create Wi-Fi],
        pagetitle: "ESP32 Access Point Mode and Web Server in Embedded Rust",
        sub: (
          "wifi/access-point/running": (
            content: include "wifi/access-point/running.typ",
            title: [How to Run?],
            pagetitle: "How to Access an ESP32 Web Server Without a Router",
          ),
        ),
      ),
    ),
  ),
  "i2c/index": (
    content: include "i2c/index.typ",
    title: [I2C],
    pagetitle: "Understanding I2C for Embedded Systems and ESP32",
    sub: (
      "i2c/i2c-and-rust": (
        content: include "i2c/i2c-and-rust.typ",
        title: [I2C in Embedded Rust],
        pagetitle: "Using I2C in the Embedded Rust Ecosystem",
      ),
      "i2c/esp32-i2c": (
        content: include "i2c/esp32-i2c.typ",
        title: [ESP32 I2C],
        pagetitle: "Learn How to Use I2C on ESP32 with Embedded Rust",
      ),
    ),
  ),
  "oled/index": (
    content: include "oled/index.typ",
    title: [OLED Display],
    pagetitle: "Using an SSD1306 OLED Display with ESP32",
    sub: (
      "oled/how-it-works": (
        content: include "oled/how-it-works.typ",
        title: [How it works?],
        pagetitle: "How SSD1306 OLED Displays Work",
      ),
      "oled/circuit": (
        content: include "oled/circuit.typ",
        title: [Circuit],
        pagetitle: "Connecting an SSD1306 OLED Display to ESP32",
      ),
      "oled/crates": (
        content: include "oled/crates.typ",
        title: [Crates],
        pagetitle: "Rust Crates for SSD1306 OLED Displays on ESP32",
      ),
      "oled/hello-rust/index": (
        content: include "oled/hello-rust/index.typ",
        title: [Hello, Rust!],
        pagetitle: "Display Text on OLED Display with ESP32 and Embedded Rust",
      ),
      "oled/draw-image/index": (
        content: include "oled/draw-image/index.typ",
        title: [Draw Image],
        pagetitle: "Draw Raw 1BPP Images on an OLED Display with ESP32",
        sub: (
          "oled/draw-image/code": (
            content: include "oled/draw-image/code.typ",
            title: [Code],
            pagetitle: "Rust Code to Draw Raw Images on OLED Display with ESP32",
          ),
          "oled/draw-image/multi-byte": (
            content: include "oled/draw-image/multi-byte.typ",
            title: [MultiByte],
            pagetitle: "Working with Multi-Byte Bitmap Data on SSD1306 OLED Displays",
          ),
          "oled/draw-image/multi-byte-code": (
            content: include "oled/draw-image/multi-byte-code.typ",
            title: [Code],
            pagetitle: "Write Rust Code for Multibyte Image Rendering on ESP32 and OLED",
          ),
          "oled/draw-image/bitmap": (
            content: include "oled/draw-image/bitmap.typ",
            title: [BMP File],
            pagetitle: "Write Rust Code to Draw BMP Images on an OLED Display with ESP32",
          ),
        ),
      ),
    ),
  ),
  "thermistor/index": (
    content: include "thermistor/index.typ",
    title: [Thermistor],
    pagetitle: "Learn Thermistor Temperature Measurement with ESP32",
    sub: (
      "thermistor/voltage-divider": (
        content: include "thermistor/voltage-divider.typ",
        title: [NTC and Voltage Divider],
        pagetitle: "Understanding NTC Thermistors in a Voltage Divider Circuit",
      ),
      "thermistor/adc": (
        content: include "thermistor/adc.typ",
        title: [ADC],
        pagetitle: "Converting ADC Values to Thermistor Resistance in Rust",
        sub: (
          "thermistor/esp32-non-linear": (
            content: include "thermistor/esp32-non-linear.typ",
            title: [ESP32 ADC Accuracy],
            pagetitle: "ESP32 ADC Non-Linearity Correction in Rust Using Lookup Table (LUT)",
          ),
        ),
      ),
      "thermistor/non-linear": (
        content: include "thermistor/non-linear.typ",
        title: [Non-Linear],
        pagetitle: "How Thermistor Non-Linearity Affects Temperature Measurement",
        sub: (
          "thermistor/b-equation": (
            content: include "thermistor/b-equation.typ",
            title: [B Equation],
            pagetitle: "ESP32 Thermistor B Equation Temperature Calculation in Rust",
          ),
          "thermistor/steinhart": (
            content: include "thermistor/steinhart.typ",
            title: [Steinhart Equation],
            pagetitle: "ESP32 Steinhart-Hart Equation Temperature Calculation in Rust",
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
        pagetitle: "Read Thermistor Temperature with ESP32 ADC in Rust",
      ),
      "thermistor/oled/index": (
        content: include "thermistor/oled/index.typ",
        title: [Temperature on OLED],
        pagetitle: "Show Thermistor Temperature on SSD1306 OLED with ESP32 and Rust",
        sub: (
          "thermistor/oled/code": (
            content: include "thermistor/oled/code.typ",
            title: [Code],
            pagetitle: "Display Room Temperature on OLED Display Using ESP32 and Rust",
          ),
        ),
      ),
       //# TODO: Temperature on WebServer
    ),
  ),
  "spi/index": (
    content: include "spi/index.typ",
    title: [SPI],
    pagetitle: "ESP32 SPI Tutorial: Serial Peripheral Interface Explained",
    sub: (
      "spi/spi-and-rust": (
        content: include "spi/spi-and-rust.typ",
        title: [SPI in Rust Ecosystem],
        pagetitle: "Understanding SpiBus and SpiDevice in Embedded Rust for ESP32",
      ),
      "spi/esp32-spi": (
        content: include "spi/esp32-spi.typ",
        title: [ESP32 SPI],
        pagetitle: "ESP32 SPI Peripherals and SPI Bus Configuration in Rust",
      ),
    ),
  ),
  "sdcard/index": (
    content: include "sdcard/index.typ",
    title: [SD Card (MMC/SDC)],
    pagetitle: "SD Card and MicroSD Card Basics for ESP32 and Embedded Rust",
    sub: (
      "sdcard/circuit": (
        content: include "sdcard/circuit.typ",
        title: [Circuit],
        pagetitle: "Connect ESP32 to MicroSD Card Module Using SPI in Rust",
      ),
      "sdcard/read-sdcard": (
        content: include "sdcard/read-sdcard.typ",
        title: [Read From SD Card],
        pagetitle: "Read Files from an SD Card on ESP32 Using Embedded Rust",
      ),
      "sdcard/write-sdcard": (
        content: include "sdcard/write-sdcard.typ",
        title: [Write To SD Card],
        pagetitle: "Rust Code to Write a File to an SD Card Using the ESP32",
      ),
    ),
  ),
  "rfid/index": (
    content: include "rfid/index.typ",
    title: [RFID (RC522)],
    pagetitle: "Understanding RFID Technology and RC522 Module for ESP32",
    sub: (
      "rfid/rc522": (
        content: include "rfid/rc522.typ",
        title: [Hardware],
        pagetitle: "MFRC522 RFID Module Communication with ESP32 Using SPI",
      ),
      "rfid/mifare": (
        content: include "rfid/mifare.typ",
        title: [MIFARE],
        pagetitle: "MIFARE Classic 1K Card Memory Layout Explained for ESP32",
      ),
      "rfid/flow": (
        content: include "rfid/flow.typ",
        title: [Flow],
        pagetitle: "RFID Communication Flow and MIFARE Card States Explained",
      ),
      "rfid/circuit": (
        content: include "rfid/circuit.typ",
        title: [Circuit],
        pagetitle: "Connect RC522 RFID Reader to ESP32 Using SPI | impl Rust",
      ),
      "rfid/read-uid": (
        content: include "rfid/read-uid.typ",
        title: [Read UID],
        pagetitle: "Read RFID Tag UID with RC522 and ESP32 in Embedded Rust",
      ),
      "rfid/read-data": (
        content: include "rfid/read-data.typ",
        title: [Read Data],
        pagetitle: "Read RFID Tag Data Blocks with RC522 and ESP32 in Rust",
        sub: (
          "rfid/dump-memory": (
            content: include "rfid/dump-memory.typ",
            title: [Dump Memory],
            pagetitle: "Rust code to Read RFID Sectors and Blocks on ESP32 with MFRC522",
          ),
        ),
      ),
      "rfid/access-bits": (
        content: include "rfid/access-bits.typ",
        title: [Access control],
        pagetitle: "Understanding MIFARE Access Conditions and Sector Permissions",
        sub: (
          "rfid/access-bits-calculator": (
            content: include "rfid/access-bits-calculator.typ",
            title: [AccessBits Calc],
            pagetitle: "MIFARE Classic 1K Access Bits Calculator for ESP32",
          ),
        ),
      ),
      "rfid/write-data": (
        content: include "rfid/write-data.typ",
        title: [Write Data],
        pagetitle: "Write Data to MIFARE Classic RFID Cards on ESP32 in Rust",
        sub: (
          "rfid/change-auth-key": (
            content: include "rfid/change-auth-key.typ",
            title: [Change Auth Key],
            pagetitle: "Modify MIFARE RFID Authentication Key on ESP32 with Rust",
          ),
        ),
      ),
      "rfid/project-ideas": (
        content: include "rfid/project-ideas.typ",
        title: [Project Ideas],
        pagetitle: "Embedded Rust RFID Project Ideas for ESP32 and RC522",
      ),
    ),
  ),
  "joystick/index": (
    content: include "joystick/index.typ",
    title: [Joystick],
    pagetitle: "Joystick Module Basics and Working with ESP32 in Rust",
    sub: (
      "joystick/movement-and-12-bit-adc-value": (
        content: include "joystick/movement-and-12-bit-adc-value.typ",
        title: [Movement and ADC],
        pagetitle: "Understanding Joystick X and Y Axis ADC Values on ESP32",
      ),
      "joystick/pin-layout": (
        content: include "joystick/pin-layout.typ",
        title: [Pin layout],
        pagetitle: "ESP32 Joystick Module Pinout and Pin Functions Explained",
      ),
      "joystick/circuit": (
        content: include "joystick/circuit.typ",
        title: [Circuit],
        pagetitle: "Connect Joystick Module to ESP32 Using ADC Pins | impl Rust",
      ),
      "joystick/print-adc-values": (
        content: include "joystick/print-adc-values.typ",
        title: [Print ADC Values],
        pagetitle: "Read Joystick ADC Values on ESP32 in Embedded Rust",
      ),
    ),
  ),
  "bluetooth/index": (
    content: include "bluetooth/index.typ",
    title: [Bluetooth],
    pagetitle: "Bluetooth, BLE, and Bluetooth Classic on ESP32 Explained",
    sub: (
      "bluetooth/ble/index": (
        content: include "bluetooth/ble/index.typ",
        title: [BLE],
        pagetitle: "Understanding Bluetooth Low Energy (BLE) on ESP32 in Rust",
      ),
      "bluetooth/ble/gap": (
        content: include "bluetooth/ble/gap.typ",
        title: [GAP],
        pagetitle: "Bluetooth Low Energy GAP Communication Explained",
      ),
      "bluetooth/ble/gatt": (
        content: include "bluetooth/ble/gatt.typ",
        title: [GATT],
      ),
      "bluetooth/trouble/index": (
        content: include "bluetooth/trouble/index.typ",
        title: [Hello TrouBLE],
        pagetitle: "How to Write Rust Code for Using Bluetooth Low Energy (BLE) on ESP32",
        sub: (
          "bluetooth/trouble/ble-module": (
            content: include "bluetooth/trouble/ble-module.typ",
            title: [BLE Module],
            pagetitle: "Create a BLE GATT Server on ESP32 Using Rust and Trouble",
          ),
          "bluetooth/trouble/running-ble-stack": (
            content: include "bluetooth/trouble/running-ble-stack.typ",
            title: [Run BLE Stack],
            pagetitle: "Build a Bluetooth BLE Peripheral on ESP32 with Rust",
          ),
          "bluetooth/trouble/advertise": (
            content: include "bluetooth/trouble/advertise.typ",
            title: [Advertise],
            pagetitle: "ESP32 Bluetooth Advertising and Device Discovery in Rust",
          ),
          "bluetooth/trouble/gatt-events": (
            content: include "bluetooth/trouble/gatt-events.typ",
            title: [GATT Events],
            pagetitle: "ESP32 Bluetooth BLE GATT Event Handling in Rust",
          ),
          "bluetooth/trouble/notifier": (
            content: include "bluetooth/trouble/notifier.typ",
            title: [Notifier],
            pagetitle: "Send Bluetooth BLE Notifications on ESP32 with Rust",
          ),
          "bluetooth/trouble/connect": (
            content: include "bluetooth/trouble/connect.typ",
            title: [Mobile Client],
            pagetitle: "Connect to ESP32 Bluetooth BLE Server Using nRF Connect",
          ),
        ),
      ),
    ),
  ),
  "lcd/index": (
    content: include "lcd/index.typ",
    title: [LCD],
    pagetitle: "LCD1602 I2C Display with ESP32 in Embedded Rust",
    sub: (
      "lcd/how-it-works": (
        content: include "lcd/how-it-works.typ",
        title: [How it works?],
        pagetitle: "How LCD1602 Displays Work with ESP32 and Rust",
      ),
      "lcd/pin-layout": (
        content: include "lcd/pin-layout.typ",
        title: [Pin Layout],
        pagetitle: "LCD1602 I2C Pinout and Pin Functions for ESP32 | impl Rust",
      ),
      "lcd/circuit": (
        content: include "lcd/circuit.typ",
        title: [Circuit],
        pagetitle: "Connecting LCD Display to ESP32 | Embedded Rust Book",
      ),
      "lcd/hello-rust": (
        content: include "lcd/hello-rust.typ",
        title: [Hello, Rust!],
        pagetitle: "How to Display Text on an LCD1602 with ESP32 and Rust",
      ),
      "lcd/supported-characters": (
        content: include "lcd/supported-characters.typ",
        title: [Supported Characters],
        pagetitle: "HD44780 LCD Character Set and Supported Characters Explained",
      ),
      "lcd/custom-chars": (
        content: include "lcd/custom-chars.typ",
        title: [Custom Characters],
        sub: (
          "lcd/lcd-custom-char-generator": (
            content: include "lcd/lcd-custom-char-generator.typ",
            title: [Generator],
            pagetitle: "Generate Custom LCD Characters for HD44780 Displays",
          ),
          "lcd/display-custom-chars": (
            content: include "lcd/display-custom-chars.typ",
            title: [Display on LCD],
            pagetitle: "How to Draw Custom Symbols on an I2C LCD Display with Rust",
          ),
          "lcd/multi-custom-gen": (
            content: include "lcd/multi-custom-gen.typ",
            title: [Multi Generator],
            pagetitle: "Multi Custom Character Generator for LCD1602 Displays",
          ),
          "lcd/multi-custom-character": (
            content: include "lcd/multi-custom-character.typ",
            title: [Multi Custom],
            pagetitle: "How to Draw Large Custom LCD Characters on ESP32 with Rust",
          ),
          "lcd/custom-symbols-index": (
            content: include "lcd/custom-symbols-index.typ",
            title: [Symbols Index],
            pagetitle: "HD44780 LCD Custom Symbol Library for ESP32 and Rust",
          ),
        ),
      ),
    ),
  ),
  "e-ink/index": (
    content: include "e-ink/index.typ",
    title: [e-Ink (e-Paper)],
    pagetitle: "Getting Started with e-Ink Displays on ESP32 Using Rust",
    sub: (
      "e-ink/how-it-works": (
        content: include "e-ink/how-it-works.typ",
        title: [How it works?],
        pagetitle: "ESP32 e-Ink Display Working Principle and Partial Refresh Explained",
      ),
      "e-ink/circuit": (
        content: include "e-ink/circuit.typ",
        title: [Circuit],
        pagetitle: "Connect a Waveshare e-Ink Display to ESP32 Using SPI",
      ),
      "e-ink/draw-text": (
        content: include "e-ink/draw-text.typ",
        title: [Draw Text],
        pagetitle: "How to Write Text on an e-Ink Display with ESP32 and Rust",
      ),
      "e-ink/draw-image": (
        content: include "e-ink/draw-image.typ",
        title: [Draw Image],
        pagetitle: "ESP32 e-Ink Graphics Tutorial with embedded-graphics and Rust",
      ),
      "e-ink/weather-station/index": (
        content: include "e-ink/weather-station/index.typ",
        title: [Weather Station],
        pagetitle: "Rust Weather Dashboard Project with ESP32 and e-Paper Display",
        sub: (
          "e-ink/weather-station/icons": (
            content: include "e-ink/weather-station/icons.typ",
            title: [icons],
            pagetitle: "Rust ESP32 e-Ink Weather Icons Using tinybmp and build.rs",
          ),
          "e-ink/weather-station/wifi": (
            content: include "e-ink/weather-station/wifi.typ",
            title: [Wi-Fi],
            pagetitle: "Rust Async Wi-Fi Setup on ESP32 with Embassy and esp-radio",
          ),
          "e-ink/weather-station/weather-api": (
            content: include "e-ink/weather-station/weather-api.typ",
            title: [API],
            pagetitle: "Weather API Client for an ESP32 e-Ink Dashboard in Rust",
          ),
          "e-ink/weather-station/dashboard": (
            content: include "e-ink/weather-station/dashboard.typ",
            title: [Dashboard],
            pagetitle: "Rust ESP32 Weather Dashboard: Drawing Weather Data on e-Paper",
          ),
          "e-ink/weather-station/main": (
            content: include "e-ink/weather-station/main.typ",
            title: [Fun],
            pagetitle: "Rust ESP32 Weather Station with Wi-Fi and e-Ink Display",
          ),
        ),
      ),
    ),
  ),
  "tft-display/index": (
    content: include "tft-display/index.typ",
    title: [TFT Display],
    pagetitle: "Getting Started with TFT Displays on ESP32 Using Rust",
    sub: (
      "tft-display/circuit": (
        content: include "tft-display/circuit.typ",
        title: [Circuit],
        pagetitle: "Connect an ILI9341 TFT Display to ESP32 Using SPI",
      ),
      "tft-display/draw-text": (
        content: include "tft-display/draw-text.typ",
        title: [Write Text],
        pagetitle: "Write Text on TFT Display using ESP32 | Embedded Rust Book",
      ),
      "tft-display/draw-image": (
        content: include "tft-display/draw-image.typ",
        title: [Draw Image],
        pagetitle: "Draw image on TFT Display using ESP32 | Embedded Rust Book",
      ),
    ),
  ),
  "ratatui/index": (
    content: include "ratatui/index.typ",
    title: [Ratatui],
    pagetitle: "Using Ratatui on ESP32 Displays with Embedded Rust",
    sub: (
      "ratatui/hello-rust/mousefood": (
        content: include "ratatui/hello-rust/mousefood.typ",
        title: [Hello Rat],
        pagetitle: "Build Your First Ratatui App on ESP32 with Rust",
      ),
      "ratatui/hello-rust/using-mipidsi": (
        content: include "ratatui/hello-rust/using-mipidsi.typ",
        title: [Using `mipidsi`],
        pagetitle: "Create a Ratatui Dashboard on ESP32 Using Embedded Rust",
      ),
    ),
  ),
  "projects": (
    content: include "projects.typ",
    title: [Projects],
    pagetitle: "Curated List of Embedded Projects Written in Rust for ESP32",
  ),
)
