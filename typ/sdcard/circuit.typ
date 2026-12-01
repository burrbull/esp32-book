{{\#title Connect ESP32 to MicroSD Card Module Using SPI in Rust}}

= Circuit
<circuit>
=== microSD Card Pin Mapping for SPI Mode
<microsd-card-pin-mapping-for-spi-mode>
We'll focus only on the microSD card since that's what we're using. The
microSD has 8 pins, but we only need 6 for SPI mode. You may have
noticed that the SD card reader module we have also has only 6 pins,
with markings for the SPI functions. The table below shows the microSD
card pins and their corresponding SPI functions.

#block[
microSD Card Pin
SPI Function
1
\-
2
Chip Select (CS); also referred as Card Select
3
Data Input (DI) - corresponds to MOSI. To receive data from the
microcontroller.
4
VDD - Power supply (3.3V)
5
Serial Clock (SCK)
6
Ground (GND)
7
Data Output (DO) - corresponds to MISO. To send data from the microSD
card to the microcontroller.
8
\-
]
=== Connecting the ESP32 to the SD Card Reader
<connecting-the-esp32-to-the-sd-card-reader>
The microSD card operates at 3.3V, so using 5V to power it could damage
the card. However, the reader module comes with an onboard voltage
regulator and logic shifter, allowing it to safely be connected to the
5V power supply of the ESP32.

ESP32 Pin
Wire
SD Card Pin
GPIO 5
#block[
```
      <div class="male-left"></div>
      <div class="male-right"></div>
    </div>
  </td>
  <td>CS</td>
</tr>
<tr>
  <td>GPIO 18</td>
  <td style="text-align: center; vertical-align: middle; padding: 0;">
    <div class="wire blue" style="width: 200px; margin: 0 auto;">
      <div class="male-left"></div>
      <div class="male-right"></div>
    </div>
  </td>
  <td>SCK</td>
</tr>
<tr>
  <td>GPIO 23</td>
  <td style="text-align: center; vertical-align: middle; padding: 0;">
    <div class="wire orange" style="width: 200px; margin: 0 auto;">
      <div class="male-left"></div>
      <div class="male-right"></div>
    </div>
  </td>
  <td>MOSI</td>
</tr>
<tr>
  <td>GPIO 19</td>
  <td style="text-align: center; vertical-align: middle; padding: 0;">
    <div class="wire yellow" style="width: 200px; margin: 0 auto;">
      <div class="male-left"></div>
      <div class="male-right"></div>
    </div>
  </td>
  <td>MISO</td>
</tr>
    <tr>
  <td>Vin</td>
  <td style="text-align: center; vertical-align: middle; padding: 0;">
    <div class="wire red" style="width: 200px; margin: 0 auto;">
      <div class="male-left"></div>
      <div class="male-right"></div>
    </div>
  </td>
  <td>VCC</td>
</tr>
<tr>
  <td>GND</td>
  <td style="text-align: center; vertical-align: middle; padding: 0;">
    <div class="wire black" style="width: 200px; margin: 0 auto;">
      <div class="male-left"></div>
      <div class="male-right"></div>
    </div>
  </td>
  <td>GND</td>
</tr>
```

]
