#import "config.typ": *
#import "typbook/lib.typ": book

#let sources = (
  "index": (
    part: "intro",
    content: include "typ/index.typ",
    title: [Introduction],
    sub: (
      "esp32-intro/esp32-family": (
        part: "intro",
        content: include "typ/esp32-intro/esp32-family.typ",
        title: [ESP32 Family],
      ),
      "esp32-intro/pinout": (
        part: "intro",
        content: include "typ/esp32-intro/pinout.typ",
        title: [Pinout Diagram],
      ),
      "dev-env": (
        part: "intro",
        content: include "typ/dev-env.typ",
        title: [Dev Environment],
      ),
      "quick-start": (
        part: "intro",
        content: include "typ/quick-start.typ",
        title: [Quick Start],
      ),
      "abstraction-layers": (
        part: "intro",
        content: include "typ/abstraction-layers.typ",
        title: [Abstraction Layers],
      ),
      "faq": (
        part: "intro",
        content: include "typ/faq.typ",
        title: [FAQ],
      ),
      "help": (
        part: "intro",
        content: include "typ/help.typ",
        title: [Help & Troubleshooting],
      ),
    ),
  ),
  "std-to-no-std/index": (
    content: include "typ/std-to-no-std/index.typ",
    title: [From std to no_std],
    sub: (
      "std-to-no-std/cross-compilation/index": (
        part: "intro",
        content: include "typ/std-to-no-std/cross-compilation/index.typ",
        title: [Cross Compilation],
      ),
    ),
  ),
)

/*#if tgt == "html" {
  let read = read.with(encoding: none)
  asset("assets/Atan2_60.svg", read("src/assets/Atan2_60.svg"))
  asset("assets/custom.css", read("src/assets/custom.css"))
  asset("assets/DB-25_male.jpg", read("src/assets/DB-25_male.jpg"))
  asset("assets/epub-link.js", read("src/assets/epub-link.js"))
  asset("assets/gdb-layout-asm.png", read("src/assets/gdb-layout-asm.png"))
  asset("assets/gdb-layout-src.png", read("src/assets/gdb-layout-src.png"))
  asset("assets/I2C_controller-target.svg", read("src/assets/I2C_controller-target.svg"))
  asset("assets/LED_circuit.svg", read("src/assets/LED_circuit.svg"))
  asset("assets/mb2-axes.svg", read("src/assets/mb2-axes.svg"))
  asset("assets/mb2-punch-axis.svg", read("src/assets/mb2-punch-axis.svg"))
  asset("assets/microbit-v2.jpg", read("src/assets/microbit-v2.jpg"))
  asset("assets/minicom.png", read("src/assets/minicom.png"))
  asset("assets/putty-console.png", read("src/assets/putty-console.png"))
  asset("assets/putty-settings.png", read("src/assets/putty-settings.png"))
  asset("assets/roulette_fast.mp4", read("src/assets/roulette_fast.mp4"))
  asset("assets/roulette_slow.mp4", read("src/assets/roulette_slow.mp4"))
  asset("assets/Serial_port.jpg", read("src/assets/Serial_port.jpg"))
  asset("assets/serial-proto.svg", read("src/assets/serial-proto.svg"))
  asset("assets/serial.svg", read("src/assets/serial.svg"))
  asset("assets/speaker.svg", read("src/assets/speaker.svg"))
  asset("assets/UART_to_USB_adapter.jpg", read("src/assets/UART_to_USB_adapter.jpg"))
  asset("assets/usb-cable.jpg", read("src/assets/usb-cable.jpg"))
  asset("assets/LICENSE-APACHE", read("src/appendix/4-licenses-and-attribution/LICENSE-APACHE"))
  asset("assets/LICENSE-CC-BY", read("src/appendix/4-licenses-and-attribution/LICENSE-CC-BY"))
  asset("assets/LICENSE-MIT", read("src/appendix/4-licenses-and-attribution/LICENSE-MIT"))
}*/

#let book_cfg = toml("book.toml")
#book(
  tgt,
  sources,
  lang,
  languages,
  book_title: book_cfg.book.title,
  git: book_cfg.output.html.git-repository-url,
)
