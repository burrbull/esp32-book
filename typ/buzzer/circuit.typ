{{\#title ESP32 Buzzer Wiring Tutorial for Beginners}}

= Connecting Buzzer with ESP32
<connecting-buzzer-with-esp32>
The buzzer has two pins: Positive(Signal), Ground; The positive side of
the buzzer is typically marked with a #strong[\+] symbol and is the
longer pin, while the negative side (ground) is the shorter pin, similar
to an LED. However, some passive buzzers may allow for either pin to be
connected to ground or signal, depending on the specific model.

By the way, I used an active buzzer in my experiment. A passive buzzer
is recommended if you plan to play different sounds, as it provides a
better tone.

ESP32 Pin
Wire
Buzzer Pin
Notes
GPIO 33
#block[
```
      <div class="male-left"></div>
      <div class="male-right"></div>
    </div>
  </td>
  <td>Positive Pin</td>
  <td>Receives PWM signals to produce sound.</td>
</tr>
<tr>
  <td>GND</td>
  <td style="text-align: center; vertical-align: middle; padding: 0;">
    <div class="wire black" style="width: 200px; margin: 0 auto;">
      <div class="male-left"></div>
      <div class="male-right"></div>
    </div>
  </td>
  <td>Ground Pin</td>
  <td>Connects to ground.</td>
</tr>
```

]
