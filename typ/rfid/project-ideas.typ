

= Project Ideas

== 1. Access Control with RFID and OLED

Build an access control system that displays "Access Granted" or "Access
Denied" on an OLED display when RFID tags are scanned. Optionally, add a
buzzer to provide audio feedback based on the access status.

=== Components

- MFRC522 (RFID reader module) & RFID Tags/Cards
- 0.96-inch OLED Display (I2C interface)
- \[Optional\] Buzzer (for audio feedback)
- Power Supply (e.g., 5V adapter or battery)

=== Related resources to learn

- #link("../oled/index.md")[OLED Display]
- #link("../buzzer/index.md")[Buzzer]

== 2. Automatic Garage door using RFID

I found an interesting video that demonstrates an automatic garage door
system using RFID with Arduino. You can replicate this project using an
ESP32 and Rust.
#link("https://www.youtube.com/watch?v=ICnYGbvkrpo")[Watch the video here].

=== Components

- MFRC522 (RFID reader module) & RFID Tags/Cards
- Servo motor
- \[Optional\] Buzzer (optional, for audio feedback)
- Power Supply (e.g., 5V adapter or battery)

=== Related resources to learn

- #link("../servo/index.md")[Servo motor]

== 3. Simple Smart Door Lock System with ESP32 and RFID

A door model can be built using a cardboard box, where a servo motor
opens the door when the correct key is presented. If the wrong key is
used, the door remains closed, and optionally, a buzzer sounds for
feedback. You can replicate this project using an ESP32 and Rust.
#link("https://www.youtube.com/watch?v=3xb2PLFjJxk")[Watch the video here].

=== Components

- MFRC522 (RFID reader module) & RFID Tags/Cards
- Servo motor
- \[Optional\] Buzzer (optional, for audio feedback)
- Power Supply (e.g., 5V adapter or battery)

=== Related resources to learn

- #link("../servo/index.md")[Servo motor]

=== Showcase

If you create a project based on this idea, feel free to send a pull
request with your project link, and we'll feature it here!

- #link("https://github.com/implferris/esp32-rfid-access")[ESP32 RFID Access Control]:
  Smart Door Lock Simulation with Rust and ESP32, using RFID, optional
  servo motor, and OLED display to simulate and control door access.
