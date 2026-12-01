{{\#title Embedded Rust ESP32 FAQ: Toolchain, Boards, and Errors}}

= FAQ
<faq>
=== 1. Can I use other ESP32 dev boards?
<can-i-use-other-esp32-dev-boards>
Yes, you can use the code on most dev boards with an "ESP32" chip.
However, pinouts may differ, so you might need to make some adjustments.
Other than that, everything should work fine!

=== 2. Can I use other ESP32 family chips like ESP32-C3?
<can-i-use-other-esp32-family-chips-like-esp32-c3>
Yes, but the code may not work as is. ESP32 variants have different
configurations-some may lack Bluetooth or Wi-Fi, while others have
different specs. While some code may work across ESP32 variants,
differences in architecture, peripherals, and GPIO mapping might require
modifications.

You can still read the concepts and try applying them to your chip. For
adjustments, refer to the official ESP-HAL examples: \
#link("https://github.com/esp-rs/esp-hal/tree/main/examples")[ESP-HAL Examples]

That said, I highly recommend getting an #strong[ESP32 Devkit V1] board
for a smoother experience. It's cheap and works well with the examples
in this book. Later, you can experiment with other ESP32 variants!

=== 3. I cloned the project, but it's giving errors. What should I do?
<i-cloned-the-project-but-its-giving-errors.-what-should-i-do>
If you cloned the example projects from the book and encountered errors,
it's likely due to a Rust toolchain version mismatch. Since these
projects use a #strong[nightly] Rust version, breaking changes can occur
over time.

==== What can you do?
<what-can-you-do>
You have two options:

+ #strong[Generate a new project with `esp-generate`] as mentioned in
  the exercies
  - You can then refer to the book's code and tweak it if needed.
+ #strong[Downgrade your Rust toolchain to match the book]
  - You can check the nightly version used in this book's projects
    #link("./dev-env.md#toolchains-for-risc-v-and-xtensa-targets")[here].
    \
  - Install the matching version to ensure compatibility.

=== 4. I am getting import error while following the instructions?
<i-am-getting-import-error-while-following-the-instructions>
Your code editor should typically assist with imports. However, in some
cases, it might not work as expected. You can always cross-check your
code with the "full code" section or clone the project to compare and
add any missing imports.

=== 5. Where can I find the documentation for esp-hal?
<where-can-i-find-the-documentation-for-esp-hal>
You can find the official documentation for esp-hal at the following
link:

#link("https://docs.espressif.com/projects/rust/esp-hal/1.0.0/")[ESP-HAL Documentation]

=== 6. I get this error:
<i-get-this-error>
```sh
error: linker `xtensa-esp32-elf-gcc` not found
  = note: No such file or directory (os error 2)
```

This means the ESP32 cross-compiler is not installed or not in your
system PATH.

If you use the Fish shell, add the following line to your Fish config:

```sh
echo '. ~/export-esp.sh' >> ~/.config/fish/config.fish
```

If you use bash, add the following line to your \~/.bashrc file:

```sh
echo '. ~/export-esp.sh' >> ~/.bashrc
```

Verify the compiler path. Check if the toolchain is now visible:

```sh
which xtensa-esp32-elf-gcc
```

If it shows a valid path, you can build again with:

```sh
cargo build --release
```
