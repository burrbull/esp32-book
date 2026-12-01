{{\#title ESP32 DevKit V1 Pinout Diagram Explained for Beginners}}

= ESP32 Pinout
<esp32-pinout>
#link("./images/ESP32-DevKit-V1-Pinout-Diagram.png")[#box(image("./images/ESP32-DevKit-V1-Pinout-Diagram.png", alt: "ESP32 DevKit V1 pinout diagram"))]

License:
#link("https://creativecommons.org/licenses/by-sa/4.0/deed.en")[CC-BY-SA 4.0]

The above pinout diagram is derivative from the original diagram created
by the CircuitState website. They also have provided detailed
explanations for each pin. You can check it out
#link("https://www.circuitstate.com/pinouts/doit-esp32-devkit-v1-wifi-development-board-pinout-diagram-and-reference/")[here].

Disclaimer: This book is not affiliated with nor associated with
CircuitState. I am including this diagram as i found it helpful during
my research.

== Keypoints
<keypoints>
- #strong[Input-Only GPIOs:] GPIO pins 34, 35, 36, and 39 are input-only
  and cannot be used as output pins. In the pinout diagram, these pins
  are labeled with a "GPIX" prefix and marked with an "X" to indicate
  output is not allowed. Whenever possible, prefer using the pins
  highlighted in purple on the diagram.

- #strong[Flashing and Debugging:] GPIO 1 (Tx) and GPIO 3 (Rx) are
  designated for flashing and debugging purposes.

- #strong[ADC Pins:] Pins labeled as `ADC1_[Number]` are associated with
  ADC1, while those labeled as `ADC2_[Number]` are associated with ADC2.
