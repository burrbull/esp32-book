{{\#title How to Set Up Development Environment for Embedded Rust with
ESP32}}

= Development Environment
<development-environment>
The
#link("https://docs.espressif.com/projects/rust/book/getting-started/index.html")[official docs]
provides more comprehensive setup instructions. However, I will quickly
cover the essential tools and setup needed for our exercises. If you
encounter any issues, refer to the official documentation for
troubleshooting.

== cargo-binstall
<cargo-binstall>
This is to install Rust binaries without building from source using
cargo install or manually downloading packages, you can use
cargo-binstall. We'll use this tool to install the espflash tool next.

```rust
cargo install cargo-binstall
```

== espflash
<espflash>
"espflash is a serial flasher utility, based on esptool.py, for
Espressif SoCs and modules." This will be the tool used (when we are not
using probe-rs) to put our code into the device and run it.

```sh
cargo binstall espflash
```

If you encounter any problems, you can try installing the exact version
used when this book was written.

```sh
cargo binstall espflash@4.2.0
```

After installation, type the espflash command to verify that it works.

```sh
espflash --version
```

== Template by ESP-RS
<template-by-esp-rs>
We will be using the templates provided by
#link("https://docs.espressif.com/projects/rust/book/getting-started/tooling/esp-generate.html")[ESP-RS],
which offer two sets:

- #strong[esp-generate]: A `no_std` template. This is the one we will
  focus on most of the time. \
- #strong[esp-idf-template]: A `std` template.

== esp-generate
<esp-generate>
The #strong[esp-generate] tool is used for creating `no_std`
applications. Currently, it supports the ESP32, ESP32-C2/C3/C6,
ESP32-H2, and ESP32-S2/S3.

```sh
cargo install esp-generate --locked
```

If you want to follow the code exactly as it is in this project, install
this esp-generate version used for generating the examples:

```sh
cargo install esp-generate@1.0.0 --locked
```

=== Creating project with `esp-generate`
<creating-project-with-esp-generate>
For this book, we will be using the ESP32. I highly recommend using the
same hardware to make it easier to follow along.

```sh
# Replace PROJECT_NAME and --chip with your specific chip and project name.
esp-generate --chip esp32 PROJECT_NAME
```

== Toolchains for RISC-V and Xtensa Targets
<toolchains-for-risc-v-and-xtensa-targets>
You will also need `espup` to install the necessary toolchains. You can
find details
#link("https://docs.espressif.com/projects/rust/book/getting-started/toolchain.html?highlight=espup#xtensa-devices")[here].

```sh
cargo binstall espup
```

or exact version used at the time of writing this book:

```sh
cargo binstall espup@0.16.0
```

Then install the toolchain

```sh
espup install
```

If you want to use the project I created as it is, you might need the
exact Rust toolchain version. You can use this command:

```sh
espup install --toolchain-version 1.90.0
```

#strong[NOTE:] Install this specific version #strong[only] if you plan
to clone and run the project examples exactly as they are. Using a
mismatched version may lead to weird errors (example error: asm! macro
is not allowed in naked functions)

== Using the Project example Without Modifications
<using-the-project-example-without-modifications>
When you create a project with the esp-generate, it automatically sets
"esp" as the toolchain channel. If you want to "clone" and use existing
projects instead of creating one from scratch, you need to specify the
toolchain name as "book-1.0.0" (as the project's rust-toolchain.toml
configured with toolchain name book-1.0.0). This applies only if you're
cloning a project from the esp32-projects repository and want to run it
without any modifications.

```sh
espup install --name book-1.0.0 --toolchain-version 1.90.0
```

== ESP Toolchain in Shell Environment
<esp-toolchain-in-shell-environment>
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

== USB Access
<usb-access>
To flash your ESP32, your computer needs permission to access the USB
serial port. Run this command to grant access:

```sh
sudo usermod -a -G dialout $USER
```

Log out and back in for the changes to take effect.
