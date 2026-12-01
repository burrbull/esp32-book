{{\#title Embedded Rust RFID Project Ideas for ESP32 and RC522}}

= Project Ideas
<project-ideas>
== 1. Access Control with RFID and OLED
<access-control-with-rfid-and-oled>
Build an access control system that displays "Access Granted" or "Access
Denied" on an OLED display when RFID tags are scanned. Optionally, add a
buzzer to provide audio feedback based on the access status.

=== Components
<components>
- MFRC522 (RFID reader module) & RFID Tags/Cards
- 0.96-inch OLED Display (I2C interface)
- \[Optional\] Buzzer (for audio feedback)
- Power Supply (e.g., 5V adapter or battery)

=== Related resources to learn
<related-resources-to-learn>
- #link("../oled/index.md")[OLED Display]
- #link("../buzzer/index.md")[Buzzer]

== 2. Automatic Garage door using RFID
<automatic-garage-door-using-rfid>
I found an interesting video that demonstrates an automatic garage door
system using RFID with Arduino. You can replicate this project using an
ESP32 and Rust.
#link("https://www.youtube.com/watch?v=ICnYGbvkrpo")[Watch the video here].

=== Components
<components-1>
- MFRC522 (RFID reader module) & RFID Tags/Cards
- Servo motor
- \[Optional\] Buzzer (optional, for audio feedback)
- Power Supply (e.g., 5V adapter or battery)

=== Related resources to learn
<related-resources-to-learn-1>
- #link("../servo/index.md")[Servo motor]

== 3. Simple Smart Door Lock System with ESP32 and RFID
<simple-smart-door-lock-system-with-esp32-and-rfid>
A door model can be built using a cardboard box, where a servo motor
opens the door when the correct key is presented. If the wrong key is
used, the door remains closed, and optionally, a buzzer sounds for
feedback. You can replicate this project using an ESP32 and Rust.
#link("https://www.youtube.com/watch?v=3xb2PLFjJxk")[Watch the video here].

=== Components
<components-2>
- MFRC522 (RFID reader module) & RFID Tags/Cards
- Servo motor
- \[Optional\] Buzzer (optional, for audio feedback)
- Power Supply (e.g., 5V adapter or battery)

=== Related resources to learn
<related-resources-to-learn-2>
- #link("../servo/index.md")[Servo motor]

=== Showcase
<showcase>
If you create a project based on this idea, feel free to send a pull
request with your project link, and we'll feature it here!

- #link("https://github.com/implferris/esp32-rfid-access")[ESP32 RFID Access Control]:
  Smart Door Lock Simulation with Rust and ESP32, using RFID, optional
  servo motor, and OLED display to simulate and control door access.
