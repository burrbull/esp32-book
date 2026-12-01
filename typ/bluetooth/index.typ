{{\#title Bluetooth, BLE, and Bluetooth Classic on ESP32 Explained}}

= Bluetooth
<bluetooth>
Bluetooth needs no introduction. You probably use it daily; connecting
your wireless headphones with your phone, wireless mouse, smartwatch,
and more. In smart homes, Bluetooth helps link different devices. For
example, you can control lights, appliances, and thermostats using
Bluetooth-enabled apps on your phone.

#quote(block: true)[
\[!Note\] Bluetooth was named after King Harald "Bluetooth" Gormsson.
During a meeting, Jim Kardach from Intel suggested it as a temporary
code name. Kardach later said, "King Harald Bluetooth…was famous for
uniting Scandinavia just as we intended to unite the PC and cellular
industries with a short-range wireless link"
]

== Categories
<categories>
Bluetooth technology is divided into two main types: Bluetooth Classic
and Bluetooth Low Energy (BLE).

=== #strong[Bluetooth Classic]
<bluetooth-classic>
Bluetooth Classic is the original version of Bluetooth, commonly used in
devices that require continuous data transfer, such as wireless
headsets, speakers, and mouse. Before BLE was introduced, it was simply
called "Bluetooth," but now it's referred to as Bluetooth Classic to
distinguish it from BLE. It offers higher data rates, making it ideal
for real-time applications like audio streaming.

=== #strong[Bluetooth Low Energy (BLE)]
<bluetooth-low-energy-ble>
BLE is designed for low power consumption, making it great for devices
that send small amounts of data from time to time. This is especially
useful for battery-powered IoT devices, such as fitness trackers and
environmental sensors. Compared to Classic, BLE has lower latency,
meaning it takes less time to start sending or receiving data after a
connection is made.

=== #strong[Dual Mode]
<dual-mode>
Many modern devices support both Bluetooth Classic and BLE, a feature
known as "Dual Mode." For example, a smartphone might use Classic for
streaming music and BLE to connect to a smartwatch.

In general, Bluetooth Classic is better suited for continuous data
transmission, such as real-time audio and video, while BLE is ideal for
low-power communication with health monitors, sensors, and other small
gadgets.

=== #strong[What About the ESP32?]
<what-about-the-esp32>
The ESP32 supports #strong[dual-mode Bluetooth], meaning it is
compatible with both Bluetooth Classic and BLE.
