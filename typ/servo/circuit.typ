{{\#title Connecting an SG90 Servo Motor to ESP32 | Embedded Rust Book}}

= Connection Overview
<connection-overview>
+ #strong[Ground (GND)]: Connect the servo's GND pin (typically the
  #strong[brown] wire, though it may vary) to any ground pin on the
  ESP32.
+ #strong[Power (VCC)]: Connect the servo's VCC pin (usually the
  #strong[red] wire) to the ESP32's 5V (Vin) power pin.
+ #strong[Signal (PWM)]: Connect the servo's control (signal) pin to
  #strong[GPIO 33] on the ESP32, configured for PWM. This is commonly
  the #strong[orange] wire (may vary).

ESP32 Pin
Wire
Servo Motor
Notes
VIN
#block[
```
      <div class="male-left"></div>
      <div class="male-right"></div>
    </div>
  </td>
  <td>Power (Red Wire)</td>
  <td>Supplies 5V power to the servo.</td>
</tr>
<tr>
  <td>GND</td>
  <td style="text-align: center; vertical-align: middle; padding: 0;">
    <div class="wire brown" style="width: 200px; margin: 0 auto;">
      <div class="male-left"></div>
      <div class="male-right"></div>
    </div>
  </td>
  <td>Ground (Brown Wire)</td>
  <td>Connects to ground.</td>
</tr>
<tr>
  <td>GPIO 33</td>
  <td style="text-align: center; vertical-align: middle; padding: 0;">
    <div class="wire yellow" style="width: 200px; margin: 0 auto;">
      <div class="male-left"></div>
      <div class="male-right"></div>
    </div>
  </td>
  <td>Signal (Orange Wire)</td>
  <td>Receives PWM signal to control the servo's position.</td>
</tr>
```

]
