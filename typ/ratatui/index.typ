{{\#title Using Ratatui on ESP32 Displays with Embedded Rust}}

= Ratatui
<ratatui>
You're probably familiar with Ratatui, the popular Rust library for
building cool terminal user interfaces (TUIs). Many developers create
impressive TUI applications using this crate. But you might wonder why
we're discussing a TUI library in an embedded Rust book.

The answer is #link("https://github.com/j-g00da/mousefood")[Mousefood].
It is an embedded-graphics backend that brings Ratatui to
microcontrollers. This means you can run Ratatui anywhere you can use
embedded-graphics (e.g.~TFT Dispaly, e-paper and other displays).

== Why Use Ratatui in Embedded Systems?
<why-use-ratatui-in-embedded-systems>
Ratatui makes building embedded interfaces much easier and faster than
writing from scratch. You get ready-made widgets like charts, tables,
and progress bars without the complex drawing code.

== Learn Ratatui Basics
<learn-ratatui-basics>
If you're new to Ratatui, take a quick look at the official website at
#link("https://ratatui.rs/"). It has clear documentation and
beginner-friendly tutorials that walk you through creating simple TUI
applications like a JSON editor. Understanding Ratatui's core concepts
will help you adapt them for embedded displays.

== Projects Using Ratatui in Embedded Systems
<projects-using-ratatui-in-embedded-systems>
Here are some interesting projects that use Ratatui in embedded systems:

=== #link("https://github.com/orhun/tuitar")[Tuitar]
<tuitar>
Tuitar is a guitar training tool created by
#link("https://github.com/orhun/")[Orhun Parmaksız] that runs standalone
on ESP32 hardware, offering real-time visualizations from audio input
for tuning guitars and other instruments.

Tuitar can track the notes you play on your guitar in real-time and
display them on a virtual fretboard.

=== #link("https://github.com/Julien-cpsn/Phone-OS")[A modern phone OS for ESP32 CYD]
<a-modern-phone-os-for-esp32-cyd>
#figure(image("phone-os-embedded-rust-ratatui-mousefood.png", alt: "Phone OS for ESP32 CYD"),
  caption: [
    Phone OS for ESP32 CYD
  ]
)

=== #link("https://github.com/thatdevsherry/suzui-rs")[Car Display: Suzuki Serial Data Line (SDL) viewer in rust]
<car-display-suzuki-serial-data-line-sdl-viewer-in-rust>
Note: This project doesn't use the mousefood crate and isn't truly
embedded Ratatui. The code runs on a Raspberry Pi in a standard Linux
environment.
