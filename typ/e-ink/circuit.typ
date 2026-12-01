{{\#title Connect a Waveshare e-Ink Display to ESP32 Using SPI}}

= Circuit
<circuit>
== e-Paper Display Pinout
<e-paper-display-pinout>

- #strong[VCC]: Power supply (3.3V or 5V) to power the display. \
- #strong[GND]: Ground \
- #strong[DIN (MOSI)]: SPI data line for sending information from the
  microcontroller to the display. \
- #strong[CLK (SCK)]: Synchronizes data transmission over SPI. \
- #strong[CS (Chip Select, Active Low)]: Enables or disables SPI
  communication. When LOW, the display is active. \
- #strong[DC (Data/Command Select)]: Determines whether the data being
  sent is pixel data (HIGH) or a command (LOW). \
- #strong[RST (Reset, Active Low)]: Resets the display when pulled LOW
  and then HIGH. Essential for initialization. \
- #strong[BUSY]: Indicates whether the display is currently processing
  (HIGH) or ready to receive new commands (LOW).

== Connecting e-Paper display with ESP32
<connecting-e-paper-display-with-esp32>
E-Paper Pin
Wire
ESP32 Pin
VCC
#block[
```
      <div class="male-left"></div>
      <div class="male-right"></div>
    </div>
  </td>
  <td>3.3V</td>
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
<tr>
  <td>DIN (MOSI)</td>
  <td style="text-align: center; vertical-align: middle; padding: 0;">
    <div class="wire blue" style="width: 200px; margin: 0 auto;">
      <div class="male-left"></div>
      <div class="male-right"></div>
    </div>
  </td>
  <td>GPIO23</td>
</tr>
<tr>
  <td>CLK (SCK)</td>
  <td style="text-align: center; vertical-align: middle; padding: 0;">
    <div class="wire yellow" style="width: 200px; margin: 0 auto;">
      <div class="male-left"></div>
      <div class="male-right"></div>
    </div>
  </td>
  <td>GPIO18</td>
</tr>
<tr>
  <td>CS</td>
  <td style="text-align: center; vertical-align: middle; padding: 0;">
    <div class="wire orange" style="width: 200px; margin: 0 auto;">
      <div class="male-left"></div>
      <div class="male-right"></div>
    </div>
  </td>
  <td>GPIO33</td>
</tr>
<tr>
  <td>DC</td>
  <td style="text-align: center; vertical-align: middle; padding: 0;">
    <div class="wire green" style="width: 200px; margin: 0 auto;">
      <div class="male-left"></div>
      <div class="male-right"></div>
    </div>
  </td>
  <td>GPIO17 (TX2 in Devkit)</td>
</tr>
<tr>
  <td>RST</td>
  <td style="text-align: center; vertical-align: middle; padding: 0;">
    <div class="wire white" style="width: 200px; margin: 0 auto;">
      <div class="male-left"></div>
      <div class="male-right"></div>
    </div>
  </td>
  <td>GPIO16 (Rx2 in Devkit)</td>
</tr>
<tr>
  <td>BUSY</td>
  <td style="text-align: center; vertical-align: middle; padding: 0;">
    <div class="wire purple" style="width: 200px; margin: 0 auto;">
      <div class="male-left"></div>
      <div class="male-right"></div>
    </div>
  </td>
  <td>GPIO22</td>
</tr>
```

]
